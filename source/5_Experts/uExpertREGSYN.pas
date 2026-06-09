{ 20/11/2011 16:35:22 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 13/08/2010 22:14:45 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 28/01/2005 10:41:32 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 27/10/2004 18:07:08 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 26/10/2004 18:23:38 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 04/10/2004 18:13:10 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 23/09/2004 19:01:24 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 20/09/2004 19:06:49 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 15/09/2004 18:32:36 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 15/09/2004 16:00:37 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in   }
unit uExpertREGSYN;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, UAEXPERT, IniManager, ComCtrls, Buttons, ToolWin, Wizard,
  ExtCtrls, StdCtrls, DblListBox, Grids, DBGrids,
  JvDBControls,
  dbGridPlus,
  DragDropListBox, DB, HeCtn, CtnHecReg50Lib, JvExDBGrids, JvDBGrid;

type
  TexpertREGSYN = class(TAexpert)
    grREG: TDBControlGrid;
    Panel12: TPanel;
    btnAdd: TSpeedButton;
    btnDelete: TSpeedButton;
    ListeReg: TDragDropListBox;
    SBREG: TDataSource;
    REGSYN: TCtnHECREGSYN;
    LSYN: TCtnObjectList;
    REGSYNDET: TCtnHECREGSYNDET;
    setREGSYN: TCtnDataSet;
    setREGSYNDET: TCtnDataSet;
    REGSYNDETINFO: TCtnHECREG50;
    procedure FormShow(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure btnAddClick(Sender: TObject);
    procedure btnDeleteClick(Sender: TObject);
    procedure btn_okClick(Sender: TObject);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;


implementation

uses
  Constantes,CtnSysTools,UMADREG,CtnMathTools;

{$R *.dfm}

procedure TexpertREGSYN.FormShow(Sender: TObject);
var
  i : integer;
  oDet : TCustCtnHECREGSYNDET;
  s: string;

begin
  inherited;
  grREG.DataSource.DataSet.Active := true;
  MadReg.LoadReg := false;
  if RegSyn.IdentObj = '' then
     begin
       REGSYN.IdentObj := ctnMathtools.RandomStr(8);
       RegSyn.DateRealisation := today;
       RegSyn.Annee := YearToString(today);
       RegSyn.CleAnnee := -(Strtoint(RegSyn.Annee));
     end;
     
  for i := 0 to RegSyn.CountElement -1 do
  begin
    oDet := RegSyn.Objectitems [i] as TCustCtnHecRegSynDet;
    RegSynDetInfo.IdentObj := ODet.IdentObjReg;
    RegSynDetInfo.Load;
    with RegSynDetinfo do
     S := IdentObj+','+Annee+','+ TypeRegroup+','+ReplaceStrStr (Commentaire.AsString,crlf, ' ');
    ListeReg.Items.Add(s);
  end;
end;

procedure TexpertREGSYN.FormDestroy(Sender: TObject);
begin
  inherited;
  grREG.DataSource.DataSet.Active := false;
  MadReg.LoadReg := true;
end;

procedure TexpertREGSYN.btnAddClick(Sender: TObject);
var
  i : integer;

  procedure AjouteRegroupement;
  var
    j : integer;
    s: string;
    oDet : TCustCtnHECREGSYNDET;

  begin
    with grREG.DataSource.DataSet do
    begin
      for j := 0 to grReg.Columns.Count-1 do
      begin
        if (j > 0) then s:=s+', ';
           s:=s+ReplaceStrStr (grReg.Columns[j].Field.AsString,crlf, ' ');
      end;
      oDet := RegSYN.CtnList.Locate ('identobjreg', FieldbyName('Identobj').AsString) as TCustCtnHecRegSynDet;
      if odet = nil then
         begin
           oDet := REGSYN.LCreateAndAddCtnObject as TCustCtnHECREGSYNDET;
           oDet.IdentObjReg := FieldbyName('Identobj').AsString;
           ListeReg.Items.Add(s);
           s := '';
         end;
    end;
  end;

begin
  inherited;
  with grREG.DataSource.DataSet do
  begin
    if grReg.SelCount = 0 then
       begin
         AjouteRegroupement;
       end
     else
    for i := 0 to grReg.SelCount-1 do
    begin
// ne fonctionne pas avec xe2      Recno := StrToInt(GRReg.SelectedRows.Items[i]);
      AjouteRegroupement;
    end;
  end;
  Btn_OK.Enabled := true;
end;

procedure TexpertREGSYN.btnDeleteClick(Sender: TObject);
var
  i : integer;
  IdentObj : string;

  procedure SupprimeRegroupement (IdentObj : string);
  var
    j : integer;
    oDet : TCustCtnHECREGSYNDET;

  begin
    for j := 0 to RegSyn.CountElement -1 do
    begin
      oDet := RegSyn.Objectitems [j] as TCustCtnHecRegSynDet;
      if oDet.IdentObjReg = IdentObj then
         begin
           RegSyn.CtnList.Suppress(oDet);
           exit;
         end;
    end;
  end;
  
begin
  inherited;
  i := 0;
  if (ListeReg.SelCount = 0) and (ListeReg.ItemIndex<> -1) then
     begin
       IdentObj := copy (ListeReg.Items[ListeReg.ItemIndex],1,8);
       SupprimeRegroupement (IdentObj);
       ListeReg.DeleteSelected;
       Btn_OK.Enabled := true;
     end
   else
     while i < ListeReg.Count do
     begin
       if ListeReg.Selected[i] then
          begin
            IdentObj := copy (ListeReg.Items[i],1,8);
            SupprimeRegroupement (IdentObj);
            ListeReg.Items.Delete(i);
            Btn_OK.Enabled := true;
          end;
       inc(i);   
     end
end;

procedure TexpertREGSYN.btn_okClick(Sender: TObject);
begin
  inherited;
  REGSYN.Store;
end;

end.
