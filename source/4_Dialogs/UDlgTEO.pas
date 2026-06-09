{ 01/06/2016 00:08:45 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 22/04/2016 23:59:19 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 22/04/2016 00:07:22 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 15/04/2016 08:33:40 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 15/04/2016 08:09:38 (GMT+2:00) > [escriou3] checked in   }
unit UDlgTEO;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UADLGFORM, IniManager, Vcl.ImgList,
  Vcl.ComCtrls, Vcl.ToolWin, Vcl.StdCtrls, Wizard, Vcl.ExtCtrls, Vcl.Grids,
  dbgridsVert, dbGridVertPlus, Data.DB, HeCtn, CtnHecEte50Lib, CtnHecTeo50Lib;

type
  TdlgTEO = class(TADlgForm)
    TEO: TCtnHECTEO50;
    CtnHECDATATEO501: TCtnHECDATATEO50;
    setTEO: TCtnDataSet;
    sTEO: TDataSource;
    grTEO: TDBControlGridVert;
    btnInterpolation: TToolButton;
    btnAjouterDonnee: TToolButton;
    procedure btnInterpolationClick(Sender: TObject);
    procedure btnAjouterDonneeClick(Sender: TObject);
    procedure grTEOCloseUp(Sender: TObject; FieldName: string);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;

var
  dlgTEO: TdlgTEO;

implementation

{$R *.dfm}
uses
  uMadTEO;

procedure TdlgTEO.btnAjouterDonneeClick(Sender: TObject);
var
  idStation : integer;

begin
  inherited;
  IdStation := Teo.IdStation;
  TEO.ClearContent;
  TEO.IdStation := IdStation;
  TEO.DateDonnee := Now;
  GRTeo.ColumnReadOnly ['DateDonnee'] := false;

end;

procedure TdlgTEO.btnInterpolationClick(Sender: TObject);
var
  t1,T2 : TCtnHecTeo50;

begin
  inherited;
  if (Teo.Etp = donManqInt) or (teo.tx=DonManqInt) or (teo.tn=DonManqInt) or (teo.hmn=DonManqInt) or (teo.hmx=DonManqInt) then
     begin
       t1 := TCtnHecTeo50.CreateWithDataset(self);
       t2 := TCtnHecTeo50.CreateWithDataset(self);
       try
         t1.IdStation := teo.IdStation;
         t1.DateDonnee := teo.DateDonnee-1;
         t2.IdStation := teo.IdStation;
         t2.DateDonnee := teo.DateDonnee+1;
         t1.Load;
         t2.Load;
         if (Teo.Etp = donManqInt) then
            begin
              if (t1.ETP <> donManqInt) and (t2.Etp <> donManqInt) then
                 begin
                   teo.Etp := Round((t1.Etp+t2.Etp)/2);
                   Teo.ETP_Status := Teo.ETP_Status+1;
                 end;
            end;
         if (Teo.tx = donManqInt) then
            begin
              if (t1.tx <> donManqInt) and (t2.tx <> donManqInt) then
                 begin
                   teo.tx := Round((t1.tx+t2.tx)/2);
                   Teo.tx_Status := Teo.tx_Status+1;
                 end;
            end;
         if (Teo.tn = donManqInt) then
            begin
              if (t1.tn <> donManqInt) and (t2.tn <> donManqInt) then
                 begin
                   teo.tn := Round((t1.tn+t2.tn)/2);
                   Teo.tn_Status := Teo.tn_Status+1;
                 end;
            end;
         if (Teo.hmn = donManqInt) then
            begin
              if (t1.hmn <> donManqInt) and (t2.hmn <> donManqInt) then
                 begin
                   teo.hmn := Round((t1.hmn+t2.hmn)/2);
                   Teo.hmn_Status := Teo.hmn_Status+1;
                 end;
            end;
         if (Teo.hmx = donManqInt) then
            begin
              if (t1.hmx <> donManqInt) and (t2.hmx <> donManqInt) then
                 begin
                   teo.hmx := Round((t1.hmx+t2.hmx)/2);
                   Teo.hmx_Status := Teo.hmx_Status+1;
                 end;
            end;

       finally
         t1.Free;
         t2.Free;
       end;
     end;
end;

procedure TdlgTEO.grTEOCloseUp(Sender: TObject; FieldName: string);
var
  idStation : integer;
  d : TdateTime;

begin
  inherited;
  if sametext (FieldName,'datedonnee') then
     begin
       IdStation := teo.IdStation;
       d := Teo.DateDonnee;
       TEO.Load;
       if not Teo.LoadResult then
          begin
            teo.IdStation := IdStation;
            Teo.DateDonnee := d;
          end;
     end;
end;

end.
