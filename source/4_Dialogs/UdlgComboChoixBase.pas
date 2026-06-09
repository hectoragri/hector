{ 09/09/2013 21:39:51 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 25/06/2013 00:05:02 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 27/03/2012 22:57:55 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 19/06/2010 16:49:42 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 13/06/2010 20:43:36 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 13/06/2010 00:43:52 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 10/05/2010 22:01:28 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 08/05/2010 17:00:21 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 10/03/2010 23:03:42 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 09/03/2010 22:45:20 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
unit UdlgComboChoixBase;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, UADLGFORM, IniManager, ImgList, ComCtrls, ToolWin, StdCtrls, Wizard,
  ExtCtrls, AdvCombo, Lucombo, HistoryCombo, DB, Grids, DBGrids, JvExDBGrids,
  JvDBGrid, dbGridPlus, FIBDataSet, pFIBDataSet,uMessages;

type
  TdlgComboChoixBase = class(TADlgForm)
    cbCherche: THistoryComboBox;
    btnCherche: TToolButton;
    Timer: TTimer;
    DS: TDataSource;
    GR: TDBControlGrid;
    btnAdd: TToolButton;
    procedure cbChercheChange(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure GRDblClick(Sender: TObject);
    procedure TimerTimer(Sender: TObject);
    procedure GRKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure cbChercheKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormDestroy(Sender: TObject);
    procedure GRKeyPress(Sender: TObject; var Key: Char);
    procedure btnAddClick(Sender: TObject);
  private
    { Déclarations privées }
    fsql : string;
    fLastSearch : string;
    fLastQuery : string;
    fAndSearch : boolean;
    fOrSearch : boolean;
    fDefautAndSearch : boolean;
    procedure RestaureSql;
    function PrepareSQLCherche (const ATableName,AliasTable : string): string;
    function GetEnableAddButton: boolean;
    procedure setEnableAddButton(const Value: boolean);
    function GetEnableSearchButton: boolean;
    procedure setEnableSearchButton(const Value: boolean);
  protected
    procedure WmToDetForm (var msg:TMessage); message WM_TODETFORM;
  public
    { Déclarations publiques }
  published
    property EnableAddbutton :boolean read GetEnableAddButton write setEnableAddButton;
    property EnableSearchbutton :boolean read GetEnableSearchButton write setEnableSearchButton;
  end;


implementation

{$R *.dfm}

uses
  JclAnsiStrings,SqlTxtRtns,ctnDbCtrls;

//JvJCLUtils
//  procedure SQLAddWhere(SQL: TStrings; const Where: string);


function TdlgComboChoixBase.PrepareSQLCherche (const ATableName,AliasTable : string): string;
begin
  (self.owner as TDBTableLookup).AndSearch := fDefautAndSearch;
  if fAndSearch then
     (self.owner as TDBTableLookup).AndSearch := true;
  if fOrSearch then
     (self.owner as TDBTableLookup).AndSearch := false;

  Result := (self.owner as TDBTableLookup).SQLSearch (ATableName,AliasTable);
end;

procedure TdlgComboChoixBase.btnAddClick(Sender: TObject);
begin
  inherited;
// Ajout d'un item puis selection de l'item
  IniDlg.Close;
  (self.owner as TDBTableLookup).AddItem;
  IniDlg.Open;
  cbCherche.Text := '';
end;

procedure TdlgComboChoixBase.cbChercheChange(Sender: TObject);
begin
  inherited;
(*
  if length (cbCherche.Text)> 2 then
     Timer.Enabled := true
   else
     RestaureSQL;
*)
end;

procedure TdlgComboChoixBase.cbChercheKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if length (cbCherche.Text)>= 2 then
     begin
       Timer.Enabled := false;
       Timer.Enabled := true;
     end
   else
     RestaureSQL;
end;

procedure TdlgComboChoixBase.FormDestroy(Sender: TObject);
begin
  inherited;
  RestaureSQL;
end;

procedure TdlgComboChoixBase.FormShow(Sender: TObject);
var
  p : TWinControl;

begin
  inherited;
(*
  p := TWinControl(self.Owner);
  self.left := p.Left+p.width;
  self.width := p.width;
  self.Top := p.Top+p.height;
*)
  cbCherche.left := indic.left;
  cbCherche.width := indic.width;
  fDefautAndSearch := (self.owner as TDBTableLookup).AndSearch;
end;

function TdlgComboChoixBase.GetEnableAddButton: boolean;
begin
  Result := btnAdd.Enabled;
end;

function TdlgComboChoixBase.GetEnableSearchButton: boolean;
begin
  Result := btnCherche.Enabled;
end;

procedure TdlgComboChoixBase.GRDblClick(Sender: TObject);
begin
  inherited;
  OKClick(Sender);
end;

procedure TdlgComboChoixBase.GRKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
(*
  if Key = 27 then
     NOClick(sender)
   else
  if Key = 13 then
     OKClick (sender)
   else
  if ((key>=64)and (key<=90))  then
     begin
       cbCherche.Text := cbCherche.Text +chr(key);
       cbChercheKeyUp(cbCherche,key, Shift);
     end;
*)
end;

procedure TdlgComboChoixBase.GRKeyPress(Sender: TObject; var Key: Char);
var
  aKey : word;

begin
  if Key = #27 then
     NOClick(sender)
   else
  if Key = #13 then
     OKClick (sender)
   else
  if (Key = #8) or ((ord(Key)>=32) and (ord(key)<=128)) then
     begin
       cbCherche.KeyPress(key);
       aKey := ord(key);
       cbChercheKeyUp(cbCherche,akey, []);
     end;
  inherited;
end;

procedure TdlgComboChoixBase.RestaureSql;
var
  dset : TFibDataset;
  SaveCursor: TCursor;

begin
  if ds.DataSet is TFibDataset then
     begin
       dset := ds.DataSet as tFibDataset;
       if pos (Uppercase('TS$Select'),UpperCase(dset.SelectSQL.Text))<> 0 then
          begin
            SaveCursor := Screen.Cursor;
            try
              Screen.Cursor := crSQLWait;
              dset.Active := false;
              dset.SelectSQL.Text := fsql;
              dset.Prepare;
              dset.Active := true;
              (self.owner as TDBTableLookup).ShowFields;
            finally
              Screen.Cursor := SaveCursor;
            end;
          end;
     end;
end;

procedure TdlgComboChoixBase.setEnableAddButton(const Value: boolean);
begin
  btnAdd.Enabled := value;
end;

procedure TdlgComboChoixBase.setEnableSearchButton(const Value: boolean);
begin
  btnCherche.Enabled:= value;
  cbCherche.Enabled := value;
end;

procedure TdlgComboChoixBase.TimerTimer(Sender: TObject);
var
  dset : TFibDataset;
  s,s2,s3 : Ansistring;
  l : TStringList;
  ATableName,ALiasTable : Ansistring;
  SaveCursor: TCursor;
  AndSearch : boolean;
  orSearch : boolean;
  qsch:Ansistring;
  sch :Ansistring;
  QueryChanged : boolean;

begin
  inherited;
  Timer.Enabled := false;
  if AnsiCompareText(fLastSearch, cbCherche.Text) = 0 then
     exit;
  fLastSearch := cbCherche.Text;

  // cherche dans la base
  // ajoute une clause de selection dans le where
  SaveCursor := Screen.Cursor;
  try
    Screen.Cursor := crSQLWait;

    sch := cbCherche.Text;
    fAndSearch := false;
    forSearch := false;
    if pos(' ET ',upperCase(sch))<>0 then
       begin
         StrReplace (sch,' et ' ,' ',[rfReplaceAll, rfIgnoreCase]);
         AndSearch := true;
       end;
    if pos(' OU ',UpperCase(sch))<>0 then
       begin
         StrReplace (sch,' OU ' ,' ',[rfReplaceAll, rfIgnoreCase]);
         OrSearch := true;
       end;

    if FDefautAndSearch then
       qsch := 'TS$Select_and'
     else
       qsch := 'TS$Select_or';

    if andSearch then
       begin
         qsch := 'TS$Select_AND';
         fAndSearch := true;
         forSearch := false;
       end;
    if orSearch then
       begin
         qsch := 'TS$Select_OR';
         fAndSearch := false;
         forSearch := true;
       end;
    QueryChanged := fLastQuery <> qsch;
    fLastQuery := qsch;
    if ds.DataSet is TFibDataset then
       begin
         dset := ds.DataSet as tFibDataset;
         s2 := dset.SelectSQL.Text;
         s := MainFrom(s2);
         dset.Active := false;

         if (pos (UpperCase (qsch),UpperCase(s))= 0) or (QueryChanged) then
            begin
              if pos (UpperCase ('TS$Select'),UpperCase(s))= 0 then
                 fsql := dset.SelectSQL.Text;

              l := TStringList.Create;
              try
                AllSQLTables(s2,l);
                aTableName := l[0];
                AliasTable := AliasForTable(s2,aTableName);
                s3 := PrepareSQLCherche (ATableName,AliasTable);
                if pos ('from',s3)<> 0 then
                   dset.SelectSQL.Text := s3
                 else
                   begin
                     s3 := dset.SelectSQL.Text;
                     StrReplace (s3,s,s+' '+s3,[rfReplaceAll, rfIgnoreCase]);
                     dset.SelectSQL.Text := s3;
                   end;
                dset.Prepare;

              finally
                l.free;
              end;
            end;

         dset.Params.ParamByName('cherche').AsString := sch;
         dset.Active := true;
         (self.owner as TDBTableLookup).ShowFields;
       end;
  finally
    Screen.Cursor := SaveCursor;
  end;
end;

procedure TdlgComboChoixBase.WmToDetForm(var msg: TMessage);
begin
  if msg.LParam<>0 then
     begin
       cbCherche.Text := AnsiString(msg.lparam);
       Timer.Enabled := true;
     end;
end;

Initialization
  RegisterClasses([TdlgComboChoixBase]);
end.
