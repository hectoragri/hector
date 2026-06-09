{ 29/03/2018 15:59:11 (GMT+2:00) > [herve.escriou] checked in   }
{ 29/03/2018 15:58:23 (GMT+2:00) > [herve.escriou] checked in   }
{ 27/03/2018 22:47:42 (GMT+2:00) > [herve.escriou] checked in   }
unit UAbrForm;

interface

uses
  Windows, Messages, SysUtils, Classes,
  Graphics, Controls, Forms, Dialogs,
  ComCtrls, ToolWin, StdCtrls,inifiles,UMessagesDialogs,
  Wizard, ExtCtrls,Umessages,UMAP,DB,PageControlEx,
  Grids, DBGrids,
  JvDBControls,
  dbGridPlus, IniManager,
  UAForm, JvExDBGrids, JvDBGrid, Menus,
  AdvCombo, Lucombo, HistoryCombo, Vcl.DBCtrls;

type
  TAbrForm = class(TAForm)
    PageControl1: TPageControlEx;
    TabSheet1: TTabSheet;
    Bord: TPanel;
    Commandes: TToolBar;
    Plus: TToolButton;
    Moins: TToolButton;
    Query: TToolButton;
    IniManager: TIniManager;
    BrGrid: TDBControlGrid;
    Print: TToolButton;
    BtnRefresh: TToolButton;
    PrintMenu: TPopupMenu;
    mnPrint: TMenuItem;
    cbCherche: THistoryComboBox;
    Indic: TLabel;
    Timer: TTimer;
    pmPopup: TPopupMenu;
    btnMenu: TToolButton;
    mntest1: TMenuItem;
    brNavigator: TDBNavigator;
    procedure PlusClick(Sender: TObject);
    procedure QueryClick(Sender: TObject);
    procedure FindClick(Sender: TObject);
    procedure BrGridKeyPress(Sender: TObject; var Key: Char);
    procedure FormShow(Sender: TObject);
    procedure BrGridKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure PrintClick(Sender: TObject);
    procedure FindNextClick(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure BtnRefreshClick(Sender: TObject);
    procedure BrGridResize(Sender: TObject);
    procedure cbChercheKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure TimerTimer(Sender: TObject);
    procedure TimerTimer2(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure BrGridMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure PrepareMenuBrGrid;
    procedure btnMenuClick(Sender: TObject);
    procedure pmPopupPopup(Sender: TObject);
    procedure brNavigatorClick(Sender: TObject; Button: TNavigateBtn);
  protected
    { Déclarations privées}
    StrFilter:String;
    InitialisationFaite: boolean;
    FindStr : string;
    FindKeyFields : string;
    procedure InterpreteMessage (WParam,Lparam:Longint); virtual;
    procedure CapteMessage (var msg:TMessage); message  WM_TOBRFORM;
    procedure WmDemarre (var msg:TMessage); message WM_DEMARRE;
    procedure WmDisableToolBar(Var Msg : TMessage); message WM_DISABLETOOLBAR;
    procedure WmOpenDataset(Var Msg : TMessage); message WM_OpenDataset;
    //Lparam=0=>DISABLE Lparam:=1:ENABLE
    procedure Acces(Value:Boolean); virtual;
    function Question(st: string):Boolean; virtual;
    procedure EnableBtns; virtual;
    procedure DisableBtns; virtual;
    function FindBrowseRecord: boolean; virtual;
    procedure OpenDataset; virtual;
  private
    fAndSearch : boolean;
    fOrSearch : boolean;
    fDefautAndSearch : boolean;
    FQueryChanged : boolean;
    procedure setQueryChanged(const Value: Boolean);
    function getLasQuery: string;
    procedure setLastQuery(const Value: string);
    property LastQuery : string read getLasQuery write setLastQuery ;
  public
    { Déclarations publiques}
    procedure InitToolBar;
  protected
    FQueryActive : boolean;  //Synchronization
    FSQLWhereClause : TStringList;
    FTypeQuery : Integer;
    FRechercheLibre : string;
    FRechercheLibreActive : boolean;
    fTypeRechercheLibre : integer;
    FFiltreActive : boolean;

    fLastSearch : string;
    IniSection : string;
    procedure DoQueryClick; virtual;
    function LocalChercheText : string;
    procedure RestaureSql;
    function InternalPrepareSQLCherche : string;
    function PrepareSQLCherche (const ATableName,AliasTable : string): string; virtual;
    procedure PrepareQuery; virtual;
    procedure ExecuteChercheLocal; virtual;
    property QueryChanged : Boolean read fQueryChanged write setQueryChanged;
    procedure SuppressCurrent;
  end;

  TOpenQueryThread = class(TThread)
  private
    FDataset: TDataset;
  protected
    procedure DoOpenQuery;
    procedure Execute; override;
  public
    constructor Create(ADataset : TDataset);
  end;

implementation

{$R *.DFM}

uses
  MemoryDataset,
  ctnconsts,
  ObjetsStatutLib,JclAnsiStrings;

constructor TOpenQueryThread.Create(ADataset: TDataset);
begin
  FDataset := ADataset;
  FreeOnTerminate := True;
  inherited Create(False);
end;

procedure TOpenQueryThread.DoOpenQuery;
begin
  try
    FDataSet.Open;
  except
  end;
end;

procedure TOpenQueryThread.Execute;
begin
  Synchronize(DoOpenQuery);
end;

procedure TAbrForm.InitToolBar;
begin
  with Query do
  if FQueryActive then
     begin
			 //ImageIndex := 25;
			 ImageIndex := 32;
       Hint := (sRechercheOn);
     end
   else
     begin
			 //ImageIndex := 24;
			 ImageIndex := 33;
       Hint := (sRechercheOff);
     end;
end;

procedure TAbrFORM.InterpreteMessage(Wparam,LParam:Longint);
begin
  {ici trt différent personnalisé selon fenêtre}
end;

function TAbrForm.LocalChercheText: string;
begin
  if Length (cbCherche.Text)>3 then
     Result := cbCherche.Text
   else
     Result := '';
end;

procedure TABrForm.SuppressCurrent;
begin
  if Assigned (brGrid.Datasource.Dataset) then
     begin
       brGrid.Datasource.Dataset.delete;
       brGrid.refresh;
     end;
(*
//     if ADataset is TpFIBDataset then
        with brGrid.Datasource.ADataset as TpFIBDataset do
        begin
//          Transaction.Active;

          Delete; //On est en cache
          try
            try
//              ApplyUpdates; //Envoie sur serveur
            except
            end;
          except
          end;
        end
      else
     if ADataset is TMemoryDataset then
        with ADataset as TMemoryDataset do
        begin
          Delete;
        end;
*)
end;

function TAbrForm.FindBrowseRecord: boolean;
var
  s :string;

begin
  Result := false;
  if FindKeyFields = '' then exit;
  with BrGrid.Datasource.Dataset do
  while not EOF do
  begin
    try
      S := AnsiUpperCase(FieldByName(FindKeyFields).AsString);
    except
      S := '';
      exit;
    end;
    if Pos (Trim (FindStr),Trim (S)) <> 0 Then
       begin
         EnableControls;
         AfterScroll(BrGrid.Datasource.Dataset);
         Result := true;
         exit;
       end;
    Next;
  end;
  MessageTravail ('Enregistrement non trouvé.');
end;


procedure TAbrForm.CapteMessage(Var msg:TMessage);
begin
  InterpreteMessage(Msg.Wparam,msg.LParam);
end;

procedure TAbrForm.cbChercheKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if length (cbCherche.Text)> 3 then
     begin
       Timer.Enabled := false;
       Timer.OnTimer := TimerTimer;
       Timer.Enabled := true;
     end
   else
     begin
       if fLastSearch<> LocalChercheText then
          begin
             Timer.Enabled := false;
             Timer.OnTimer := TimerTimer2;
             Timer.Enabled := true;
          end;

     end;
end;

procedure TAbrForm.PlusClick(Sender: TObject);
begin
  SendMessage(Application.MainForm.Handle,WM_SHOWEXPERT,1,longint(sender));
end;

procedure TAbrForm.brNavigatorClick(Sender: TObject; Button: TNavigateBtn);
begin
  inherited;
  if Button =  nbInsert then
     PlusClick (sender)
   else
  if Button =  nbDelete then
     Moins.Click
   else
  if Button =  nbRefresh then
     BtnRefreshClick(sender);
end;


procedure TAbrForm.pmPopupPopup(Sender: TObject);
begin
  inherited;
  PrepareMenuBrGrid;
end;

procedure TAbrForm.QueryClick(Sender: TObject);
begin
  SendMessage(Application.MainForm.Handle,WM_SHOWQUERYDLG,0,0);
  DoQueryClick;
end;

procedure TAbrForm.FindClick(Sender: TObject);
begin
  SendMessage(Application.MainForm.Handle,WM_SHOWSEEKDLG,0,0);
end;

{Accessoires}
function TAbrForm.Question (St : string): boolean;
begin
  St := SSuppressRecord+St+' ?';
  if MessageDlg(St, mtConfirmation, [mbYes, mbNo], 0) = mrYes then
     Result := true
   else
     Result := false;
end;

procedure TAbrForm.RestaureSql;
begin
  fLastSearch := '';
  with IniManager do
  begin
    WriteValue(IniSection,'localcherchetext',fLastSearch);
  end;
  ExecuteChercheLocal;
end;

procedure TAbrForm.setLastQuery(const Value: string);
begin
  with IniManager do
  TRY
    writeValue(IniSection,'lastquery',value);
  except
  end;
end;

procedure TAbrForm.setQueryChanged(const Value: Boolean);
begin
  fQueryChanged := Value;
  with IniManager do
  TRY
    writeValueAsBoolean(IniSection,'Changed',FQueryChanged);
  except
  end;
end;

procedure TAbrForm.TimerTimer2(Sender: TObject);
var
  SaveCursor: TCursor;

begin
  inherited;
  Timer.Enabled := false;
  SaveCursor := Screen.Cursor;
  Screen.Cursor := crSQLWait;
  try
    QueryChanged := True;
    RestaureSql;
    cbCherche.Color := clAppWorkSpace;
  finally
    Screen.Cursor := SaveCursor;
  end;
end;

procedure TAbrForm.TimerTimer(Sender: TObject);
var
  SaveCursor: TCursor;

begin
  inherited;
  Timer.Enabled := false;
  if AnsiCompareText(fLastSearch, cbCherche.Text) = 0 then
     exit;
  fLastSearch := cbCherche.Text;

  SaveCursor := Screen.Cursor;
  Screen.Cursor := crSQLWait;
  try
    with IniManager do
    begin
      WriteValue(IniSection,'localcherchetext',cbCherche.Text);
    end;
 //   QueryChanged := True;
    ExecuteChercheLocal;
  finally
    Screen.Cursor := SaveCursor;
  end;
end;

function TAbrForm.PrepareSQLCherche(const ATableName, AliasTable: string): string;
var
  SaveCursor: TCursor;
  qsch:Ansistring;
  sch :Ansistring;

begin
  Result := '';
  sch := InternalPrepareSQLCherche;
  if sch = '' then Exit;

    if FDefautAndSearch then
       qsch := 'TS$Select_and'
     else
       qsch := 'TS$Select_or';

    if fandSearch then
       begin
         qsch := 'TS$Select_AND';
       end;
    if forSearch then
       begin
         qsch := 'TS$Select_OR';
       end;

    qsch := ' inner join '+ qsch + ' ('''+aTablename+''','''+sch +''',0) fts_'+aliasTable+' on fts_'+aliasTable+'.obj_id='+aliasTable+'.fts_id';
		if not QueryChanged then
			QueryChanged := not AnsiSameText(Trim(LastQuery) ,Trim(qsch));
    LastQuery := qsch;
   Result := qsch+' ';
end;

function TAbrForm.InternalPrepareSQLCherche : string;
var
  sch :Ansistring;

begin
  Result := '';
  sch := localChercheText;
  if sch = '' then Exit;

  fAndSearch := false;
  forSearch := false;
  if pos(' ET ',upperCase(sch))<>0 then
     begin
       StrReplace (sch,' et ' ,' ',[rfReplaceAll, rfIgnoreCase]);
       FDefautAndSearch := true;
       fAndSearch := true;
       forSearch := false;
       fTypeRechercheLibre := 0;
     end;
  if pos(' OU ',UpperCase(sch))<>0 then
     begin
       StrReplace (sch,' OU ' ,' ',[rfReplaceAll, rfIgnoreCase]);
       FDefautAndSearch := false;
       fAndSearch := false;
       forSearch := true;
       fTypeRechercheLibre := 1;
     end;
  Result := sch;
end;

procedure TAbrForm.BrGridKeyPress(Sender: TObject; var Key: Char);
var
  aKey : word;

begin
(*
  key:=UpCase(Key);
  if Ord(Key) <> 13 then
     StrFilter := StrFilter+Key
   else
     StrFilter:='';
*)
  if (Key = #8) or ((ord(Key)>=32) and (ord(key)<=128)) then
     begin
       cbCherche.KeyPress(key);
       aKey := ord(key);
       cbChercheKeyUp(cbCherche,akey, []);
     end;
  inherited;
end;

procedure TAbrForm.PrepareMenuBrGrid;
var
 i : Integer;
 mi : TMenuItem;
 tb : TToolButton;

begin
  // Affichage d'un menu popup avec les commandes de la toolbar
  pmPopup.Items.Clear;
  for i := 1 to Commandes.ButtonCount-1 do
  begin
    tb := Commandes.Buttons[i];
    if tb.Visible then
       begin
         mi := pmPopup.CreateMenuItem;
         pmPopup.Items.Add(mi);
         mi.Caption := tb.Caption;
         mi.OnClick := tb.OnClick;
         mi.ImageIndex := tb.ImageIndex;
         mi.Enabled := tb.Enabled;
         mi.Hint := tb.Hint;
       end;
  end;
end;


procedure TAbrForm.BrGridMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  inherited;
  if Button= mbRight then
     begin
       PrepareMenuBrGrid;
       pmPopup.Popup(BrGrid.ClientOrigin.x+x ,brgrid.ClientOrigin.y +y);
     end;
end;

procedure TAbrForm.BrGridResize(Sender: TObject);
begin
  inherited;
  cbCherche.Left := Commandes.Width;
  brNavigator.Left := cbCherche.Left+cbCherche.Width;
  Indic.Left := BrNavigator.Left+brNavigator.Width;
end;

procedure TAbrForm.btnMenuClick(Sender: TObject);
begin
  inherited;
  PrepareMenuBrGrid;
end;

procedure TAbrForm.WmDemarre(var msg: TMessage);
begin
  if BRGrid.DataSource = nil then Exit;
  if BRGrid.DataSource.DataSet = nil then exit;
  try
    if not BRGrid.DataSource.DataSet.Active then
       BRGrid.DataSource.DataSet.Open;
    BRGrid.DataSource.Dataset.AfterScroll (BRGrid.DataSource.Dataset);
  except
  end;
  Msg.result:=0;
end;

procedure TAbrForm.FormShow(Sender: TObject);
begin
  Align := alNone;
  Width := Width + 1;
  Align := alClient;
  IniManager.Open;
  Indic.Caption := ' ' + Caption;
  StrFilter := '';
  InitialisationFaite := false;
  Align := alNone;
  Width := Width + 1;
  Align := alClient;

//  Update;
//  if Assigned (BRGrid.DataSource) then
//     if not BRGrid.DataSource.DataSet.Active then
//        with TOpenQueryThread.Create(BRGrid.DataSource.DataSet) do ;
//     if not BRGrid.DataSource.DataSet.Active then
//        BRGrid.DataSource.DataSet.Open;
end;

function TAbrForm.getLasQuery: string;
begin
  with IniManager do
  TRY
    Result := readValue(IniSection,'lastquery','');
  except
  end;
end;

procedure TAbrForm.WmOpenDataset(Var Msg : TMessage);
begin
  if Assigned (BRGrid.DataSource) then
     if not BRGrid.DataSource.DataSet.Active then
        with TOpenQueryThread.Create(BRGrid.DataSource.DataSet) do ;
  brNavigator.DataSource := BrGrid.DataSource;
  ExecuteChercheLocal;
  OpenDataset;
end;

procedure TABrForm.OpenDataset;
begin
end;

procedure TAbrForm.FormCreate(Sender: TObject);
begin
  inherited;
  FSQLWhereClause := TStringList.Create;
  with IniManager do
  begin
    cbCherche.Text := ReadValue(IniSection,'localcherchetext',cbCherche.Text);
  end;
  fLastSearch := cbCherche.Text;
  PrepareQuery;
  InitToolBar;
end;

procedure TAbrForm.FormDestroy(Sender: TObject);
begin
  inherited;
  FSQLWhereClause.Free;
  IniManager.Close;
end;

procedure TAbrForm.FormResize(Sender: TObject);
begin
  inherited;
  cbCherche.Left := Commandes.Width;
  Indic.Left := cbCherche.left+cbCherche.Width;
end;

//*************
procedure TAbrForm.DisableBtns;
var
 i:Integer;

begin
  for i:=0 To Commandes.Buttoncount-1 Do
    Commandes.Buttons[i].Enabled := false;
end;

procedure TAbrForm.DoQueryClick;
begin

end;

procedure TAbrForm.EnableBtns;
var
  i:integer;

begin
  for i:=0 To Commandes.Buttoncount-1 Do
    Commandes.Buttons[i].Enabled:=True;
end;

procedure TAbrForm.ExecuteChercheLocal;
begin
  cbCherche.Color := clYellow;

end;

procedure TAbrForm.WmDisableToolBar(var Msg: TMessage);
begin
  case Msg.Lparam of
   0 : EnableBtns;
   1 : DisableBtns;
  end;
  Msg.result:=0;
end;

procedure TAbrForm.Acces(Value:Boolean);
begin
  if not Value then
     begin
       Plus.visible := false;
       Moins.visible := false;
     end;
end;

procedure TAbrForm.BrGridKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
   //Passe en mode Modifications...
  if key = VK_F9 then
     SendMessage(Application.MainForm.Handle,WM_DECOLLE,WpReadWrite,0);
end;

procedure TAbrForm.PrepareQuery;
begin
  InitToolbar;
end;


procedure TAbrForm.PrintClick(Sender: TObject);
var
  Mark:TbookMark;

begin
  inherited;
  with BrGrid.DataSource.DataSet do
  begin
    Mark := GetBookMark;
    DisableControls;
    try
      Last;
      First;
      SendMessage (Application.mainForm.Handle,WM_SHOWQUICKREPORT,0,0);
      GotoBookmark (Mark);
      FreeBookmark (Mark);
    finally
      EnableControls;
    end;
  end;
end;

procedure TAbrForm.FindNextClick(Sender: TObject);
var
  Mark : TbookMark;

begin
  inherited;
  if Assigned (BRGrid.DataSource) then
     if not Assigned (BRGrid.DataSource.DataSet) then
        exit;

  with BrGrid.Datasource.Dataset do
  begin
    DisableControls;
    Mark := GetBookMark;
    Next;
    if not FindBrowseRecord then
       begin
         GotoBookmark (Mark);
         FreeBookmark (Mark);
         EnableControls;
       end;
  end;
end;


procedure TAbrForm.BtnRefreshClick(Sender: TObject);
var
  Mark : TbookMark;
  oldRecno : integer;

begin
  inherited;
  if Assigned (BRGrid.DataSource) then
     begin
       if not Assigned (BRGrid.DataSource.DataSet) then
          exit;
     end
   else
     exit;

  with BrGrid.Datasource.Dataset do
  begin
    if Active then
       begin
         DisableControls;
         Mark := GetBookMark;
         oldRecno := Recno;
         if BrGrid.Datasource.Dataset is TMemoryDataset then
            begin
              TMemoryDataset(BrGrid.Datasource.Dataset).LoadOnlyData;
            end
          else
            begin
              Close;
              Open;
            end;
         GotoBookmark (Mark);
         FreeBookmark (Mark);
         Recno := oldRecno;
         EnableControls;
       end;
  end;
end;

end.
