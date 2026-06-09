{ 11/07/2011 22:04:30 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.118)  }
{ 28/01/2005 10:40:33 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 16/03/2004 18:35:28 (GMT+1:00) > [escriou2 on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 16/03/2004 17:54:02 (GMT+1:00) > [escriou2 on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 16/03/2004 16:24:56 (GMT+1:00) > [escriou2 on DELL_PRECISION_] checked in   }
unit udlgChoixDocument;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, UADLGFORM, IniManager, ImgList, ComCtrls, ToolWin, StdCtrls,
  Wizard, ExtCtrls, HistoryCombo, DB, HeCtn, Grids, DBGrids,
  JvDBControls,
  MemoryDataset,dbGridPlus, AdvCombo, Lucombo, JvExDBGrids, JvDBGrid;

type
  TdlgChoixDocument = class(TADlgForm)
    ToolBar4: TToolBar;
    edtSearch: THistoryComboBox;
    chkOR: TCheckBox;
    GrPagesHTML: TDBControlGrid;
    DSHtmlDoc: TDataSource;
    setHTMLDoc: TCtnDataSet;
    procedure edtSearchKeyPress(Sender: TObject; var Key: Char);
    procedure chkORClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Déclarations privées }
    fLkDataset : TMemoryDataset;
    FOwner : TComponent;
    function RechercheHtmlDoc (ADataset : TMemoryDataset; TypeRecherche : integer; value:string) : boolean;
  public
    { Déclarations publiques }
    DocumentEnCours : string;
  end;

function ChoixDocument (AOwner : TComponent; AParent : TWinControl; DocEnCours : string) : string;

implementation

uses
  Ctnsystools,CtnConsts,CtnDbCtrls;

{$R *.dfm}

function ChoixDocument (AOwner : TComponent; AParent : TWinControl; DocEnCours : string) : string;
var
  dlg : TdlgChoixDocument;

begin
  Result := DocEnCours;
  dlg := TdlgChoixDocument.Create (AParent);
  with dlg do
  try
    fLkDataset := GetCtnPropertyLookupDataset (AOwner.Classname) as TMemoryDataset;
    DSHtmlDoc.Dataset := fLkDataset;
    FOwner := AOwner;
    DocumentEnCours := DocEnCours;
    if ShowModal = mrOk then
       begin
         Result := flkDataset.FieldByName(stIdentObj).AsString;
       end;
  finally
    free;
  end;
end;

procedure TdlgChoixDocument.edtSearchKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  if Key = #13 then
     RechercheHtmlDoc (fLkDataset,integer(chkOR.Checked),edtSearch.Text)
end;

procedure TdlgChoixDocument.chkORClick(Sender: TObject);
begin
  inherited;
  RechercheHtmlDoc (fLkDataset,integer(chkOR.Checked),edtSearch.Text)
end;

procedure TdlgChoixDocument.FormShow(Sender: TObject);
begin
  inherited;
  if not flkDataset.Active then
     flkDataset.Open;
  flkDataset.Locate(stIdentObj,VarArrayOf([DocumentEnCours]),[]);
  if FOwner is TDBLookup then
     TDBLookup(FOWner).SetLookupPos (self);
end;

function TdlgChoixDocument.RechercheHtmlDoc (ADataset : TMemoryDataset; TypeRecherche : integer; value:string) : boolean;
begin
  Result := true;
  with ADataset do
  begin
    Close;
    SelectSQL.Clear;
                                          
    if value = '' then
       SelectSQL.Add('select * from hechtmldoc order by Description')
     else
      case TypeRecherche of
        0 : SelectSQL.Add('select c.IDENTOBJ ,c.Description '+
                    'from TS$select_and("hechtmldoc","'+ReplaceAccentStr(value)+'",0) TS '+
                    'left join hechtmldoc c on (c.fts_id = ts.obj_id) '+
                    'order by description');
        1 : SelectSQL.Add('select c.IDENTOBJ ,c.Description '+
                    'from TS$select_or("hechtmldoc","'+ReplaceAccentStr(value)+'",0) TS '+
                    'left join hechtmldoc c on (c.fts_id = ts.obj_id) '+
                    'order by description');
      end;
    Open;
  end;
end;

end.
