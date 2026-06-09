{ 03/05/2018 18:01:33 (GMT+2:00) > [herve.escriou] checked in   }
{ 26/03/2018 19:10:50 (GMT+2:00) > [sysdba] checked in   }
{ 05/04/2016 20:39:53 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 03/04/2016 22:48:15 (GMT+2:00) > [escriou3 on JWST162_HE] checked in \\(Checked out to 192.168.1.117)  }
{ 03/04/2016 22:23:36 (GMT+2:00) > [escriou3 on JWST162_HE] checked in \\(Checked out to 192.168.1.117)  }
{ 29/03/2016 21:49:14 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 27/03/2016 22:09:15 (GMT+2:00) > [escriou3] checked in   }
{ 18/12/2015 00:39:08 (GMT+1:00) > [escriou3] checked in \\(Checked out to 10.62.64.114)  }
{ 15/05/2013 21:48:52 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.198.141)  }
{ 02/10/2012 21:18:11 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 01/12/2011 19:47:58 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 05/01/2004 17:51:07 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit UdlgChoixSynonymeDictio;

interface

uses
{$ifdef UseGnuGetText}
  JvGnuGetText,
{$endif}
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UADLGFORM, IniManager, ImgList, ComCtrls, ToolWin, StdCtrls, Wizard,
  ExtCtrls, Buttons, DragDropListBox, DictiosCtrls, JPSplitr,IdDictios,
  AdvCombo, Lucombo, HistoryCombo, JvExExtCtrls, JvNetscapeSplitter, Data.DB,
  MemoryDataset, Vcl.DBCtrls, HeCtn, Dictios, CtnHecDic50Lib,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, System.ImageList;

type
  TdlgChoixSynonymeDictio = class(TADlgForm)
    Panel1: TPanel;
    dicSource: TDicListBox;
    btnImporter: TToolButton;
    btnParent: TToolButton;
    btnAjouter: TToolButton;
    btnSupprimer: TToolButton;
    btnResetFiltre: TToolButton;
    JvNetscapeSplitter1: TJvNetscapeSplitter;
    Panel2: TPanel;
    cbCherche: THistoryComboBox;
    Timer: TTimer;
    bdic: TMemoryDataset;
    memoSynonyme: TDBMemo;
    dicMemo: TCtnHecdicmemodetail;
    setDicMemo: TCtnDataSet;
    sDicMemo: TDataSource;
    DIC: TCtnHECDIC501;
    diclkp: TMemoryDataset;
    lbDictio: TListBox;
    procedure cbChercheKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure TimerTimer(Sender: TObject);
    procedure TimerTimer2(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure JvNetscapeSplitter1Moved(Sender: TObject);
    procedure dicSourceDblClick(Sender: TObject);
    procedure dicSourceKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure dicSourceClick(Sender: TObject);
    procedure OKClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Déclarations privées }
    fLastSearch : string;
    fAndSearch : boolean;
    fOrSearch : boolean;
    fDefautAndSearch : boolean;
    FQueryChanged : boolean;
    fMultiDictio : boolean;
    procedure setQueryChanged(const Value: Boolean);
    function getLasQuery: string;
    procedure setLastQuery(const Value: string);
    property LastQuery : string read getLasQuery write setLastQuery ;
    function LocalChercheText : string;
    procedure ExecuteChercheLocal;
    function PrepareSQLCherche (const ATableName,AliasTable : string): string;
    function InternalPrepareSQLCherche : string;
    procedure RestaureSql;
    procedure ChargeListeDictios;
  public
    { Déclarations publiques }
    IdDictionnaireParent : longint;
    IdDictionnaire : longint;
    IdItemDicParent : longint;
    AliasDatabase : string;
    property QueryChanged : Boolean read fQueryChanged write setQueryChanged;
  end;

implementation

{$R *.DFM}

uses
  CtnSysTools,
  CtnConsts,Constantes,
  JclAnsiStrings;


procedure TdlgChoixSynonymeDictio.FormCreate(Sender: TObject);
begin
  inherited;
{$ifdef UseSoapOnly}
  bdic.DatasetType := mdtSoap;
  bdic.DatabaseAliasName := stAliasHector_Base;
  dicLkp.DatasetType := mdtSoap;
  dicLkp.DatabaseAliasName := stAliasHector_Base;
{$else}
  bdic.DatasetType := mdtFirebird;
  bdic.DatabaseAliasName := stAliasHector_Base;
  dicLkp.DatasetType := mdtFirebird;
  dicLkp.DatabaseAliasName := stAliasHector_Base;
{$endif}

end;

procedure TdlgChoixSynonymeDictio.FormShow(Sender: TObject);
begin
  inherited;
  with IniDlg do
  begin
    cbCherche.Text := ReadValue(classname,'localcherchetext-'+IntToStr(IdDictionnaire),cbCherche.Text);
  end;
  cbCherche.Width := Panel1.Width;
  fmultiDictio := (IdDictionnaireParent > 0) and (IdItemDicParent = 0);
  if fMultiDictio then
     begin
       dicSource.Items.Clear;
       dicSource.Items.AddStrings(dictionnaires.DictionnaireSubItem(IdDictionnaireParent,cLangage,0,''));
       dicSource.IDDictionary := IdDictionnaire; // Chargement d'un dictionnaire de tous les items
     end
   else
     dicSource.IDDictionary := IdDictionnaire;
end;

procedure TdlgChoixSynonymeDictio.ChargeListeDictios;
begin
  inherited;
  if fMultiDictio then
     begin
       dicLkp.Active := false;
       dicLkp.Selectsql.Text :=
' select dic.* from hecdic50 dic '+
'  inner join hecdic50 d2 on d2.Libelle='''+dicSource.Items[dicSource.ItemIndex]+''' and d2.iddictionnaire=dic.idsousdictionnaire'+
'  and d2.iddictionnaire '+
'  in (select d.idsousdictionnaire from hecdic50 d where d.IdDictionnaire='+IntToStr(IdDictionnaireParent)+')'+
'  where dic.iddictionnaire='+IntToStr(IdDictionnaireParent)+' and dic.visible=''T'''+
' order by dic.Libelle';
       dicLkp.Active := true;
       if not dicLkp.Eof then
          IdItemDicParent := dicLkp.FieldByName('idelement').AsInteger;
       lbDictio.Items.Clear;
       while not dicLkp.eof do
       begin
         lbDictio.Items.Add(dicLkp.FieldByName('Libelle').AsString);
         dicLkp.Next;
       end;
       dicLkp.Active := false;

     end;
end;

procedure TdlgChoixSynonymeDictio.OKClick(Sender: TObject);
begin
  inherited;
  ChargeListeDictios;
end;

procedure TdlgChoixSynonymeDictio.TimerTimer2(Sender: TObject);
var
  SaveCursor : TCursor;

begin
  inherited;
  Timer.Enabled := false;
  SaveCursor := Screen.Cursor;
  Screen.Cursor := crSQLWait;
  try
    cbCherche.Color := clAppWorkSpace;
    with IniDlg do
    begin
      WriteValue(classname,'localcherchetext-'+IntToStr(Iddictionnaire),cbCherche.Text);
    end;
    RestaureSQL;
  finally
    Screen.Cursor := SaveCursor;
  end;
end;

procedure TdlgChoixSynonymeDictio.TimerTimer(Sender: TObject);
var
  SaveCursor : TCursor;

begin
  inherited;
  Timer.Enabled := false;
  if AnsiCompareText(fLastSearch, cbCherche.Text) = 0 then
     exit;
  fLastSearch := cbCherche.Text;

  SaveCursor := Screen.Cursor;
  Screen.Cursor := crSQLWait;
  try
    with IniDlg do
    begin
      WriteValue(classname,'localcherchetext-'+IntToStr(Iddictionnaire),cbCherche.Text);
    end;
 //   QueryChanged := True;
    ExecuteChercheLocal;
  finally
    Screen.Cursor := SaveCursor;
  end;
end;

function TdlgChoixSynonymeDictio.PrepareSQLCherche(const ATableName, AliasTable: string): string;
var
  SaveCursor: TCursor;
  qsch : Ansistring;
  sch : Ansistring;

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

procedure TdlgChoixSynonymeDictio.RestaureSql;
begin
  if fMultiDictio then
     begin
       dicSource.Items.Clear;
       dicSource.Items.AddStrings(dictionnaires.DictionnaireSubItem(IdDictionnaireParent,cLangage,0,''));
       dicSource.IDDictionary := IdDictionnaire; // Chargement d'un dictionnaire de tous les items
     end
   else
    dicSource.ForceRefreshItems;
end;

procedure TdlgChoixSynonymeDictio.dicSourceClick(Sender: TObject);
var
  s : string;
  idDic,Id : integer;

begin
  inherited;
  ChargeListeDictios;
  // Affiche contenu memo synonyme
  s := dicSource.Items[dicSource.ItemIndex];
  if FMultiDictio then
     begin
       id := Dictionnaires.LibelleToID (IdItemDicParent,cLangage,0,s,'')
     end
   else
     begin
       id := Dictionnaires.LibelleToID (IdDictionnaire,cLangage,0,s,'')
     end;

  dicMemo.IdDictionnaire := idDic;
  dicMemo.IdElement := id;
  dicMemo.Load;
end;

procedure TdlgChoixSynonymeDictio.dicSourceDblClick(Sender: TObject);
begin
  inherited;
  OKClick (sender);
end;

procedure TdlgChoixSynonymeDictio.dicSourceKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if Key = vk_escape then
    noClick(Sender)
  else
  if Key = vk_return then
    okClick(Sender)
  else
    begin
      dicSourceClick (sender);
    end;
end;

procedure TdlgChoixSynonymeDictio.ExecuteChercheLocal;
var
  i : integer;
  s : string;

begin
  BDic.Selectsql.Text := 'select dic.idelement,dic.libelle from hecdic50 dic ';
  BDic.Selectsql.Add (PrepareSQLCherche('hecdid50','dic'));

  if (IdDictionnaireParent > 0) and (IdItemDicParent = 0) then
     BDic.Selectsql.Add (' where dic.iddictionnaire in(select d.idsousdictionnaire from hecdic50 d where d.IdDictionnaire='+IntToStr(IdDictionnaireParent)+' and d.visible=''T'')')
   else
     BDic.Selectsql.Add (' and dic.iddictionnaire='+IntToStr(dicSource.IdDictionary)+' and dic.visible=''T''');

  BDic.Selectsql.Add (' order by dic.Libelle ');
  DicSource.Items.Clear;
  BDic.Active := true;
  while not bDic.Eof do
  begin
    DicSource.Items.Add(bDic.FieldByName('libelle').AsString);
//    DicSource.Items.Delete(dicSource.Items.IndexOf(bDic.FieldByName('libelle').AsString));

    BDic.Next;
  end;
  BDic.Active := false;
end;

function TdlgChoixSynonymeDictio.getLasQuery: string;
begin
  with IniDlg do
  TRY
    Result := readValue(classname,'lastquery-'+IntToStr(dicSource.IDDictionary),'');
  except
  end;
end;

procedure TdlgChoixSynonymeDictio.setLastQuery(const Value: string);
begin
  with IniDlg do
  TRY
    writeValue(classname,'lastquery-'+IntToStr(dicSource.IDDictionary),value);
  except
  end;
end;

procedure TdlgChoixSynonymeDictio.setQueryChanged(const Value: Boolean);
begin
  fQueryChanged := Value;
  with IniDlg do
  TRY
    writeValueAsBoolean(classname,'Changed',FQueryChanged);
  except
  end;
end;

function TdlgChoixSynonymeDictio.InternalPrepareSQLCherche : string;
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
     end;
  if pos(' OU ',UpperCase(sch))<>0 then
     begin
       StrReplace (sch,' OU ' ,' ',[rfReplaceAll, rfIgnoreCase]);
       FDefautAndSearch := false;
       fAndSearch := false;
       forSearch := true;
     end;
  Result := sch;
end;

procedure TdlgChoixSynonymeDictio.JvNetscapeSplitter1Moved(Sender: TObject);
begin
  inherited;
  cbCherche.Width := Panel1.width;
end;

function TdlgChoixSynonymeDictio.LocalChercheText: string;
begin
  if Length (cbCherche.Text)>3 then
     Result := cbCherche.Text
   else
     Result := '';
end;

procedure TdlgChoixSynonymeDictio.cbChercheKeyUp(Sender: TObject;  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if Key = vk_escape then
    noClick(Sender);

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


end.
