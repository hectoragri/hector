unit Udet_Niv_fac;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UADETFORM, ComCtrls, ToolWin, DBCtrls, StdCtrls, Wizard, ExtCtrls,
  CheckLst, Db, HeCtn, ObjetsBlocDefEssai, Grids, DBGrids, dbGridPlus,
  DBTables, CtnCheckListBox;

type
  Tchoix_Niv_Fac = class(TADetSimple)
    ess: TCtnDefEssai;
    SFac: TDataSource;
    setFAC: TCtnDataSet;
    DataSource2: TDataSource;
    setNiv: TCtnDataSet;
    SNiv: TDataSource;
    setCAR: TCtnDataSet;
    SCar: TDataSource;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    DBControlGrid1: TDBControlGrid;
    CtnCheckListBox1: TCtnCheckListBox;
    tc: TTabControl;
    procedure FormShow(Sender: TObject);
    procedure DataSource2DataChange(Sender: TObject; Field: TField);
  private
    { Déclarations privées}
  public
    { Déclarations publiques}
  end;


implementation

{$R *.DFM}
uses umad,datamodule;

procedure Tchoix_Niv_Fac.FormShow(Sender: TObject);
var
  st:STRING;
  i:Integer;
begin
  inherited;
  st:=mad.ide.IdObjEssai;
  if st='' THEN
             Begin
                ShowMessage('Pas de protocole défini.');
                exit;
             end;
  ESS.IdentObj:=St;
  Ess.loadAll;
  IF Ess.NombreFacteursReels=0 THEN
  begin
     ShowMessage('Pas de facteurs');
     exit;
  end;
   SetNIV.CtnObject:=Ess.description.Facteurs[1].ListeNiveaux;
   SetNiv.Active:=TRUE;
   For i:=1 TO Ess.NombreFacteursControles DO
   Tc.Tabs.Add(Ess.description.NomFacteur[i]);
end;

procedure Tchoix_Niv_Fac.DataSource2DataChange(Sender: TObject;
  Field: TField);
var
  st:STRING;
  i:Integer;
begin
  inherited;
  st:=mad.ide.IdObjEssai;
  if st='' THEN
             Begin
                ShowMessage('Pas de protocole défini.');
                exit;
             end;
  ESS.IdentObj:=St;
  Ess.loadAll;
  IF Ess.NombreFacteursReels=0 THEN
  begin
     ShowMessage('Pas de facteurs');
     exit;
  end;
   SetNIV.CtnObject:=Ess.description.Facteurs[1].ListeNiveaux;
   SetNiv.Active:=TRUE;
   For i:=1 TO Ess.NombreFacteursControles DO
   Tc.Tabs.Add(Ess.description.NomFacteur[i]);
end;


end.
