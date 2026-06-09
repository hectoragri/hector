{ 24/10/2013 00:07:28 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 15/10/2013 23:41:46 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.150.15.204)  }
{ 09/07/2007 15:43:08 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 19/04/2005 17:59:00 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 07/04/2003 15:39:48 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
unit UCreeEchantillons;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UADETFORM, IniManager, ComCtrls, ToolWin, DBCtrls, StdCtrls, Wizard,
  ExtCtrls, Grids, Ctngrids,ObjetsBlocDefEssai,CtnHecLot50Lib,CtnHecSem50Lib;

type
  TCreeEchantillons = class(TADetSimple)
    GrEchant: TCtnStringGrid;
    procedure FormShow(Sender: TObject);
    procedure OKClick(Sender: TObject);
    procedure NOClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  protected
    procedure Loaded; override;
  private
    { Déclarations privées }
    LotTmp : TCtnHecLot50;
    SemTmp : TCtnHecSem50;
  public
    { Déclarations publiques }
    EssaiTmp : TCtnDefEssai;
  end;


implementation

{$R *.DFM}

uses
  CtnHecTob50Lib, CtnHecNiv50Lib,UMADLookup;

procedure TCreeEchantillons.FormShow(Sender: TObject);
var
  NbNiv : integer;
  i : integer;
  NivTmp :TCustCtnHecNIV50;
  s : string;
//  IdTicket : longint;

begin
//  inherited;
//  IniManager.Open;
//  OK.enabled:=True;
  No.enabled:=True;

  GrEchant.cells[0,0]:= 'Objets';
  GrEchant.cells[1,0]:= 'Lots';
  if not Assigned (LotTmp) then
     begin
       LotTmp := TCtnHecLOT50.CreateWithDataset (self);
       LotTmp.CreateCtnLink := true;
     end;

  NbNiv := EssaiTmp.NombreNiveauxFacteur(EssaiTmp.FactEnCours);
  GrEchant.RowCount := NbNiv+1;
  for i := 1 to NbNiv do
  begin
    NivTmp := EssaiTmp.Description.Facteurs[EssaiTmp.FactEnCours].Niveaux[i];
    GrEchant.Cells[0,i] := NivTmp.Nom;
    if NivTmp.IdEchantillon <> 0 then
       begin
         LotTmp.Locate ('idobj',NivTmp.IdEchantillon);
         S := LotTmp.GetSemence.numeroLot;
       end
     else
       begin
         S := '';
       end;
    GrEchant.Cells[1,i] := S;
  end;

end;

procedure TCreeEchantillons.OKClick(Sender: TObject);
var
  NbNiv : integer;
  i : integer;
  NivTmp :TCustCtnHecNIV50;
  s : AnsiString;

begin
  NbNiv := EssaiTmp.NombreNiveauxFacteur(EssaiTmp.FactEnCours);

  for i := 1 to NbNiv do
  begin
    NivTmp := EssaiTmp.Description.Facteurs[EssaiTmp.FactEnCours].Niveaux[i];

    if GrEchant.Cells[2,i] <> '' then
       begin
         NivTmp.IdEchantillon := MADLookup.getLotFromNomLot (NivTmp.CodeObjet, GrEchant.Cells[2,i]);

         semTmp.Locate ('numerolot',GrEchant.Cells[2,i]);
         if semTmp.LoadResult then
            begin
              NivTmp.IdEchantillon := semTmp.IdEchantillon;
              NivTmp.CodeObjet := semTmp.CodeVariete;
              if Trim(NivTmp.Nom) = '' then
                 begin
                   LitNomObjet (NivTmp.CodeObjet, s);
                   NivTmp.Nom := s;
                 end;
            end
          else
            NivTmp.IdEchantillon := 0;
       end
     else
       NivTmp.IdEchantillon := 0;
  end;


  ModalResult := MrOK;
end;

procedure TCreeEchantillons.NOClick(Sender: TObject);
begin
  ModalResult := MrCancel;
end;

procedure TCreeEchantillons.Loaded;
begin
  inherited;
  Align:=AlNone;
  BorderStyle:=BsNone;
  BorderIcons:=[];
  Parent := nil;
  Position := Podesigned;
end;

procedure TCreeEchantillons.FormCreate(Sender: TObject);
begin
  inherited;
  IniManager.Open;

end;

end.
