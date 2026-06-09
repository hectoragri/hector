{ 26/03/2018 19:26:33 (GMT+2:00) > [sysdba] checked in   }
{   PROJET : Objets containers
    unité IniManager.pas
    Mise à jour le 15/08/2018
    Copyright (c) 95,2018 Hervé Escriou,  Ver 7.0   }
unit IniManager;

interface

uses
  Windows, Messages, SysUtils, Classes,HeCtn,Constantes,
  Graphics, IniFiles,Controls, Forms, Dialogs;

type                
  TIniManager = class;
  TFormControl = class(TCollectionItem)
  private
    FControl : TControl;
    FSavePosition : boolean;
    FSaveVisible : boolean;
    FAutoVisible : boolean;
    FAutoReadOnly : boolean;
    FAutoEnabled : boolean;
    FAutoColor : boolean;
    FSaveColumns : boolean;
    FNegativeState : boolean;
    fActiveHistoryList : boolean;
    FSaveValue : boolean;
    fSaveValuePropNames : AnsiString;
    procedure SetControl (value : TControl);
  protected
    function GetDisplayName: String; override;
  public
    constructor Create(Collection: TCollection); override;
    destructor destroy; override;
    procedure Assign(Source: TPersistent); override;
  published
    property Control : TControl read FControl write SetControl;
    property SavePosition : boolean read FSavePosition write FSavePosition;
    property SaveVisible : boolean read FSaveVisible write FSaveVisible;
    property SaveColumns : boolean read FSaveColumns write FSaveColumns;
    property AutoReadOnly : boolean read FAutoReadOnly write FAutoReadOnly;
    property AutoEnabled : boolean read FAutoEnabled write FAutoEnabled;
    property AutoColor : boolean read FAutoColor write FAutoColor;
    property AutoVisible : boolean read FAutoVisible write FAutoVisible;
    property NegativeState : boolean read FNegativeState write FNegativeState;
    property ActiveHistoryList : boolean read FActiveHistoryList write FActiveHistoryList;
    property SaveValue : boolean read FSaveValue write FSaveValue;
    property SaveValuePropNames : AnsiString read fSaveValuePropNames write fSaveValuePropNames;
  end;

  TListControls = class (TCollection)
  private
    FIniManager: TIniManager;
    function GetItem(Index: Integer): TFormControl;
    procedure SetItem(Index: Integer; Value: TFormControl);
    function GetControl(Index: Integer): TControl;
  protected
    function GetOwner: TPersistent; override;
  public
    constructor Create(IniManager: TIniManager);
    function Add: TFormControl;
    property Items[Index: Integer]: TFormControl read GetItem write SetItem; default;
    property IniManager: TIniManager read FIniManager write FIniManager;
  end;


  TIniManager = class(TComponent)
  private
    { Déclarations privées }
    FNomSection : AnsiString;
    FListControls : TlistControls;
    fColor : TColor;
    procedure setListControls(const Value: TListControls);//ctrls dont on veut garder position
    function InternalReadValue (const SectionName,ValueName : AnsiString; DefaultValue :AnsiString) : AnsiString; overload;
    function GetFormatFiche (aName : AnsiString) : TFormatFiche;
    procedure setFormatFiche (aName : AnsiString; value: TFormatFiche);
  protected
    { Déclarations protégées }
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;
  public
    { Déclarations publiques }
    Constructor create(AOwner:TComponent);Override;
    Destructor destroy;Override;
    Procedure Lit;
    Procedure Ecrit;
    Procedure Open;
    Procedure Close;
    procedure Load;
    procedure Save;
    Procedure SetReadonly (value : boolean);
    Procedure SetVisible (value : boolean);
    Procedure SetActiveHistoryList (value : boolean);
    procedure ApplyAutocolor (aControl : TControl);
    Procedure InitActiveHistoryList;
    procedure InitMainForm;
    procedure SaveMainForm;
    procedure InitOwnerForm;
    procedure SaveOwnerForm;
    procedure ScreenAdjust;
    procedure SaveCtnObject (aCtnObject : TCustomctnObject; withKeyfield : boolean);
    procedure LoadCtnObject (aCtnObject : TCustomctnObject; withKeyfield : boolean);
    procedure WriteValue (const ValueName : AnsiString; value : AnsiString); overload;
    procedure WriteValueAsInteger (const ValueName : AnsiString; value : integer); overload;
    procedure WriteValueAsBoolean (const ValueName : AnsiString; value : boolean); overload;
//    function ReadValueDefault (const ValueName : AnsiString; DefaultValue :AnsiString ='') : AnsiString;
    function ReadValueAsInteger (const ValueName : AnsiString; DefaultValue :integer =0) : integer; overload;
    function ReadValueAsBoolean (const ValueName : AnsiString; DefaultValue :boolean =false) : boolean; overload;
    procedure WriteValue (const SectionName,ValueName : AnsiString; value : AnsiString); overload;
    procedure WriteValueAsInteger (const SectionName,ValueName : AnsiString; value : integer); overload;
    procedure WriteValueAsBoolean (const SectionName,ValueName : AnsiString; value : boolean); overload;
    function ReadValue (const SectionName,ValueName : AnsiString; DefaultValue :AnsiString) : AnsiString; overload;
    function ReadValue (const ValueName : AnsiString; DefaultValue :AnsiString) : AnsiString; overload;
    function ReadValueAsInteger (const SectionName,ValueName : AnsiString; DefaultValue :integer =0) : integer; overload;
    function ReadValueAsBoolean (const SectionName,ValueName : AnsiString; DefaultValue :boolean =false) : boolean; overload;
    function FindItem (aControl : TControl) : TFormControl;
    procedure ReplaceSection (aSectionName : AnsiString; aNewSection : TStrings);
    procedure ReadSection (aSectionName : AnsiString; aSection : TStrings);
    procedure EraseSection (aSectionName : AnsiString);
    procedure DeleteKey (const valueName :ansistring);
    property FormatFiche [aName : AnsiString] : TFormatFiche read GetFormatFiche write setFormatFiche;
  published
    { Déclarations publiées }
    property NomSection : AnsiString read FNomSection write FNomSection;
    Property Panels : TListControls Read FListControls Write setListControls;
    property Color : TColor read fColor write fColor;
//    property ActiveHistoryList : boolean read fActiveHistoryList write setActiveHistoryList;
  end;



implementation

uses
   CtnConsts,ControlTools,CtnPropTools,
   CtnSysTools,comctrls,HistoryCombo,
   DblListBox,DblDicListBox,
   CtnListView,TypInfo,CtnGrids,dbgrids,
   dfsSplitter,JvNetscapeSplitter,
   vcl.extCtrls,
   DbGridVertPlus,dbGridPlus;

Const
   CnotFound=-1;
   StTop='Top'; //particules à ajouter
   stLeft='Lft';
   stwidth='Wdt';
   Stheight='Hgt';
   stRestorePos='RestorePos';
   stMaximized='Maximized';
   stMinimized='Minimized';



{ TIniManager }

constructor TIniManager.create(Aowner:TComponent);
Begin
  Inherited Create(Aowner);
  if Owner <> nil then
     FNomSection := Name + Owner.Name;
  FListControls := TListControls.Create (self);
  fColor := colorGrid;
End;

destructor TIniManager.destroy;
begin
//  FmasterForm:=Nil;
{$ifndef LibCtnHEDesign}
  FListControls.Free;   // bug en mode design
{$endif}
  Inherited destroy;
end;

procedure TIniManager.Notification(AComponent: TComponent; Operation: TOperation);
var
  i : integer;
  f : TformControl;

begin
  inherited Notification (AComponent,Operation);
  if Operation = opRemove then
     begin
       for i := 0 to FListControls.Count-1 do
        if FListControls.Items [i].Control = AComponent then
           begin
             FListControls.Items [i].Control := nil;
             Break;
           end;
     end
   else
  if Operation = opInsert then
     begin
       if (csDesigning in componentState) and
          ((aComponent is TDBControlGridVert) or (aComponent is TDBControlGrid)) then
          begin
            f := Panels.add;
            f.Control := aComponent as TControl;
            f.AutoColor := true;
          end;
     end;
end;

procedure TIniManager.WriteValue (const ValueName : AnsiString; value : AnsiString);
begin
  WriteValue(FNomSection,ValueName,value);
end;

procedure TIniManager.DeleteKey(const valueName: ansistring);
var
  FIniSettings:TInifile;

begin
  FIniSettings := TIniFile.Create(IniFileName);
  try
    FIniSettings.DeleteKey(FnomSection,ValueName);
  finally
    FIniSettings.Free;
  end;
end;

procedure TIniManager.WriteValueAsInteger (const ValueName : AnsiString; value : integer);
begin
  WriteValueAsInteger(FNomSection,ValueName,value);
end;

procedure TIniManager.WriteValueAsBoolean (const ValueName : AnsiString; value : boolean);
begin
  WriteValueAsBoolean(FNomSection,ValueName,value);
end;

procedure TIniManager.ReadSection(aSectionName : AnsiString;aSection: TStrings);
var
  FIniSettings:TInifile;
  i : integer;
  s1,s2 :ansistring;
  l : TStringList;

begin
  FIniSettings := TIniFile.Create(IniFileName);
//  l := TStringList.Create;
  aSection.Clear;
  try
    FIniSettings.ReadSectionValues(aSectionName,aSection);

(*
    FIniSettings.ReadSection(FnomSection,aSection);

    for I := 0 to aSection.count-1 do
    begin
      s1 := aSection[i];
      s2 := FIniSettings.ReadString(FnomSection,s1,'');
      l.Values[s1] := s2;
    end;
      aSection.Text := l.text;
*)
  finally
//    l.free;
    FIniSettings.Free;
  end;
end;

procedure TIniManager.EraseSection(aSectionName: AnsiString);
var
  FIniSettings:TInifile;

begin
  FIniSettings := TIniFile.Create(IniFileName);
  try
    if aSectionName = '' then
       FIniSettings.EraseSection(fNomSection)
     else
       FIniSettings.EraseSection(aSectionName);
  finally
    FIniSettings.Free;
  end;
end;

function TIniManager.InternalReadValue(const SectionName, ValueName: AnsiString; DefaultValue: AnsiString): AnsiString;
var
  FIniSettings:TInifile;

begin
  Result := '';
  FIniSettings := TIniFile.Create(IniFileName);
  try
    try
      Result := FIniSettings.ReadString(SectionName,ValueName,DefaultValue);
    except
    end;
  finally
    FIniSettings.Free;
  end;
end;

function TIniManager.ReadValueAsBoolean(const SectionName, ValueName: AnsiString; DefaultValue: boolean): boolean;
var
  FIniSettings:TInifile;

begin
  Result := false;
  FIniSettings := TIniFile.Create(IniFileName);
  try
    try
      Result := FIniSettings.ReadBool(SectionName,ValueName,DefaultValue);
    except
    end;
  finally
    FIniSettings.Free;
  end;
end;

function TIniManager.ReadValueAsInteger(const SectionName, ValueName: AnsiString; DefaultValue: integer): integer;
var
  FIniSettings:TInifile;

begin
  Result := 0;
  FIniSettings := TIniFile.Create(IniFileName);
  try
    try
      Result := FIniSettings.ReadInteger(SectionName,ValueName,DefaultValue);
    except
    end;
  finally
    FIniSettings.Free;
  end;
end;

procedure TIniManager.WriteValue(const SectionName, ValueName: AnsiString; value: AnsiString);
var
  FIniSettings:TInifile;

begin
  FIniSettings := TIniFile.Create(IniFileName);
  try
    FIniSettings.WriteString(SectionName,ValueName,value);
  finally
    FIniSettings.Free;
  end;
end;

procedure TIniManager.WriteValueAsBoolean(const SectionName, ValueName: AnsiString; value: boolean);
var
  FIniSettings:TInifile;

begin
  FIniSettings := TIniFile.Create(IniFileName);
  try
    FIniSettings.WriteBool(SectionName,ValueName,value);
  finally
    FIniSettings.Free;
  end;
end;

procedure TIniManager.WriteValueAsInteger(const SectionName, ValueName: AnsiString; value: integer);
var
  FIniSettings:TInifile;

begin
  FIniSettings := TIniFile.Create(IniFileName);
  try
    FIniSettings.WriteInteger(SectionName,ValueName,value);
  finally
    FIniSettings.Free;
  end;
end;

function TIniManager.ReadValue (const sectionName,ValueName : AnsiString; DefaultValue :AnsiString) : AnsiString;
begin
  Result := InternalReadValue (SectionName,ValueName,DefaultValue);
end;

function TIniManager.ReadValue (const ValueName : AnsiString; DefaultValue :AnsiString) : AnsiString;
begin
  Result := InternalReadValue (fNomSection,ValueName,DefaultValue);
end;

function TIniManager.ReadValueAsInteger (const ValueName : AnsiString; DefaultValue :integer =0) : integer;
begin
  Result := ReadValueAsInteger (FNomSection,ValueName,DefaultValue);
end;

procedure TIniManager.ReplaceSection(aSectionName : AnsiString; aNewSection: TStrings);
var
  FIniSettings:TInifile;
  i : integer;

begin
  FIniSettings := TIniFile.Create(IniFileName);
  try
    FIniSettings.EraseSection(aSectionName);
    for I := 0 to aNewSection.count-1 do
    begin
      FiniSettings.WriteString (aSectionName, aNewSection.Names[i],aNewSection.ValueFromIndex[i])
    end;
  finally
    FIniSettings.Free;
  end;

end;

function TIniManager.ReadValueAsBoolean (const ValueName : AnsiString; DefaultValue :boolean =false) : boolean;
begin
  Result := ReadValueAsBoolean (FNomSection,ValueName,DefaultValue);
end;

procedure TIniManager.Ecrit;
var
  i,k : integer;
  C : TFormControl;
  FIniSettings:TInifile;
  s,s2 : String;
  f : double;
  b : boolean;
  g : integer;
  v : variant;
  l : TStringList;

    //"panel" désigne glt un Tpanel mais ce peut être tout contrôle
  procedure WriteCoordToIniFile (const Panel:TWinControl);
  var
    st:AnsiString;

  begin
    if not Assigned(Panel) then exit;

    if Trim(panel.name)='' then
       begin //aide au déboguage (à enlever après)
//         ShowMessage('Inimanager DEBUG MSG : il y a des composants sans nom');
         exit;
       end;

    with FIniSettings do
    begin
      st:=Panel.name+stleft;
      WriteInteger(FnomSection,St,Panel.Left);
      st:=Panel.name+stTop;
      WriteInteger(FnomSection,st,Panel.Top);
      st:=Panel.name+stWidth;
      writeInteger(FnomSection,st,Panel.width);
      st:=Panel.name+stHeight;
      WriteInteger(FNomSection,St,Panel.Height);
    end;
  End;

  procedure WriteRestorePosToIniFile (const Panel:TdfsSplitter);
  var
    st:AnsiString;

  begin
    if not Assigned(Panel) then exit;

    if Trim(panel.name)='' then
       begin //aide au déboguage (à enlever après)
//         ShowMessage('Inimanager DEBUG MSG : il y a des composants sans nom');
         exit;
       end;

    with FIniSettings do
    begin
      st:=Panel.name+stRestorePos;
      WriteInteger(FnomSection,St,Panel.RestorePos);
      st:=Panel.name+stMaximized;
      writeInteger(FnomSection,st,longint(Panel.Maximized));
      st:=Panel.name+stMinimized;
      writeInteger(FnomSection,st,longint(Panel.Minimized));
    end;
  end;

  procedure WriteDBGridColumnsWidthToIniFile(const Panel : TDBGrid); far;
  var
    st : AnsiString;
    i : integer;

  begin
    if not Assigned(Panel) then Exit;

    if Trim(panel.name)='' then
       begin //aide au déboguage (à enlever après)
//         ShowMessage('Inimanager DEBUG MSG : il y a des composants sans nom');
         exit;
       end;

    with FIniSettings do
    for i := 0 to Panel.Columns.Count -1 do
    begin
      st := Panel.Name+Panel.Columns[i].DisplayName+stwidth;
      WriteInteger(FnomSection,St,Panel.Columns[i].width);
    end;
  end;

  procedure WriteListViewColumnsWidthToIniFile(const Panel : TCtnListView); far;
  var
    st : AnsiString;
    i : integer;

  begin
    if not Assigned(Panel) then Exit;

    if Trim(panel.name)='' then
       begin //aide au déboguage (à enlever après)
//         ShowMessage('Inimanager DEBUG MSG : il y a des composants sans nom');
         exit;
       end;

    with FIniSettings do
    for i := 0 to Panel.Columns.Count -1 do
    begin
      st := Panel.Name+Panel.Columns[i].Caption+IntToStr(i)+stwidth;
      WriteInteger(FnomSection,St,Panel.Columns[i].width);
    end;
  end;

  procedure WriteStringGridColumnsWidthToIniFile(const Panel : TCtnStringGrid);
  var
    st : AnsiString;
    i : integer;

  begin
    if not Assigned(Panel) then Exit;

    if Trim(panel.name)='' then
       begin //aide au déboguage (à enlever après)
//         ShowMessage('Inimanager DEBUG MSG : il y a des composants sans nom');
         exit;
       end;

    with FIniSettings do
    for i := 0 to Panel.ColCount -1 do
    begin
      st := Panel.Name+IntToStr (i)+stwidth;
      WriteInteger(FnomSection,St,Panel.ColWidths[i]);
    end;
  end;

begin
  FIniSettings := TIniFile.Create(IniFileName);
  try
    for i := 0 to Panels.Count-1 do
    begin
      C := Panels.Items[i] as TFormControl;
      if not Assigned (C) then continue
        else
      if c.control = nil then continue;

//      if Assigned (C) then
         if C.SavePosition then
            begin
              if C.Control is TWinControl then
                 WriteCoordToIniFile(C.Control as TWinControl)
               else
              if C.Control is TdfsSplitter then
                 WriteRestorePosToIniFile(C.Control as TdfsSplitter);
            end;

         if C.SaveVisible then
            begin
              if C.Control is TControl then
                 begin
                   CtnGetBoolProp(c.control,'visible', b);
                   FIniSettings.WriteBool(FnomSection,c.control.name+'visible',b);
                 end;
            end;

         if C.SaveColumns then
            begin
              if C.Control is TDBGrid then
                 WriteDBGridColumnsWidthToIniFile(C.Control as TDBGrid)
               else
              if C.Control is TCtnStringGrid then
                 WriteStringGridColumnsWidthToIniFile(C.Control as TCtnStringGrid)
               else
              if C.Control is TCtnListView then
                 WriteListViewColumnsWidthToIniFile(C.Control as TCtnListView);
            end;
         if C.SaveValue then
            begin
              if c.SaveValuePropNames <> '' then
                 begin
                   l := TStringList.Create;
                   try
                     GetDelimitedText (l, c.SaveValuePropNames);
                     for k := 0 to L.Count - 1 do
                     begin
                       s2 := l[k];
                       if ExistProperty(C.Control,s2) then
                          begin
                            CtnGetStrProp(c.control,s2, s);
                            FIniSettings.WriteString(FnomSection,c.control.name+s2,s);
                          end;
                     end;
                   finally
                     l.free;
                   end;
                 end
               else
                 begin
              if ExistProperty(C.Control,'value') then
                 begin
                   CtnGetRealProp(c.control,'value', f);
                   FIniSettings.WriteFloat(FnomSection,c.control.name+'Value',f);
                 end;
              if ExistProperty(C.Control,'text') then
                 begin
                   CtnGetStrProp(c.control,'text', s);
                   FIniSettings.WriteString(FnomSection,c.control.name+'text',s);
                 end;
              if ExistProperty(C.Control,'checked') then
                 begin
                   CtnGetBoolProp(c.control,'checked', b);
                   FIniSettings.WriteBool(FnomSection,c.control.name+'checked',b);
                 end;
(*
              if ExistProperty(C.Control,'visible') then
                 begin
                   CtnGetBoolProp(c.control,'visible', b);
                   FIniSettings.WriteBool(FnomSection,c.control.name+'visible',b);
                 end
              else
*)
              if ExistProperty(C.Control,'down') then
                 begin
                   CtnGetBoolProp(c.control,'down', b);
                   FIniSettings.WriteBool(FnomSection,c.control.name+'down',b);
                 end;
              if ExistProperty(C.Control,'selcolor') then
                 begin
                   CtnGetIntProp(c.control,'selcolor', g);
                   FIniSettings.WriteInteger(FnomSection,c.control.name+'selcolor',g);
                 end;
              if ExistProperty(C.Control,'papercolor') then
                 begin
                   CtnGetIntProp(c.control,'papercolor', g);
                   FIniSettings.WriteInteger(FnomSection,c.control.name+'papercolor',g);
                 end;
              if ExistProperty(C.Control,'itemindex') then
                 begin
                   CtnGetIntProp(c.control,'itemindex', g);
                   FIniSettings.WriteInteger(FnomSection,c.control.name+'itemindex',g);
                 end;
              if ExistProperty(C.Control,'absoluteindex') then
                 begin
                   CtnGetIntProp(c.control,'absoluteindex', g);
                   FIniSettings.WriteInteger(FnomSection,c.control.name+'absoluteindex',g);
                 end;
              if ExistProperty(C.Control,'tabindex') then
                 begin
                   CtnGetIntProp(c.control,'tabindex', g);
                   FIniSettings.WriteInteger(FnomSection,c.control.name+'tabindex',g);
                 end;
(*
              if ExistProperty(C.Control,'activepage') then
                 begin
                   if (c.control is TpageControl) then
                      begin
                        g := TPageControl(c.control).ActivePageIndex;
                        FIniSettings.WriteInteger(FnomSection,c.control.name+'activepageindex',g);
                      end
                    else
                      begin
                        CtnGetIntProp(c.control,'activepageindex', g);
                        FIniSettings.WriteInteger(FnomSection,c.control.name+'activepageindex',g);
                      end;
                 end;
*)
              if ExistProperty(C.Control,'position') then
                 begin
                   CtnGetIntProp(c.control,'position', g);
                   FIniSettings.WriteInteger(FnomSection,c.control.name+'position',g);
                 end;
              if (c.control is TTreeView) then
                 begin
                   if TTreeView(c.Control).selected <> nil then
                      begin
                        g := TTreeView(c.Control).selected.absoluteindex;
                        FIniSettings.WriteInteger(FnomSection,c.control.name+'absoluteindex',g);
                      end;
                 end;
              end;
            end;
    end;
  finally
    FIniSettings.Free;
  end;
end;

function TIniManager.FindItem(aControl: TControl): TFormControl;
var
  c : TFormControl;
  i : integer;

begin
  result := nil;
  for i := 0 to Panels.Count-1 do
  begin
    C := Panels.Items[i] as TFormControl;
    if not Assigned (C) then continue
      else
    if c.control = nil then continue;
    if c.Control=aControl then
       begin
         result := c;
         break;
       end;

  end;
end;

function TIniManager.GetFormatFiche(aName: AnsiString): TFormatFiche;
var
  FIniSettings : TInifile;
  i : Integer;

begin
  FIniSettings := TIniFile.Create(IniFileName);
  try
    with FIniSettings do
    begin
      i := ReadInteger('formatfiche',aName,1);
      Result := TFormatFiche(i);
    end;
  finally
    FIniSettings.Free;
  end;
end;

procedure TIniManager.Save;
begin
  Ecrit;
end;

procedure TIniManager.SaveMainForm;
var
  FIniSettings : TInifile;

begin
  FIniSettings := TIniFile.Create(IniFileName);
  try
    with FIniSettings do
    begin
      WriteInteger(stPosition,stMainLeft,Application.MainForm.Left);
      WriteInteger(stPosition,stMainTop,Application.MainForm.Top);
      WriteInteger(stPosition,stMainWidth,Application.MainForm.Width);
      WriteInteger(stPosition,stMainHeight,Application.MainForm.Height);
    end;
  finally
    FIniSettings.Free;
  end;
end;

procedure TIniManager.InitMainForm;
var
  FIniSettings:TInifile;

begin
  FIniSettings := TIniFile.Create(IniFileName);
  try //Name=Nom du composant
    with FIniSettings do
    begin
      Application.MainForm.Left := ReadInteger(stPosition,stMainLeft,Application.MainForm.Left);
      Application.MainForm.Top := ReadInteger(stPosition,stMainTop,Application.MainForm.Top);
      Application.MainForm.Width := ReadInteger(stPosition,stMainWidth,Application.MainForm.Width);
      Application.MainForm.Height := ReadInteger(stPosition,stMainHeight,Application.MainForm.Height);
    end;
  finally
    FIniSettings.Free;
  end;
end;

procedure TIniManager.SaveOwnerForm;
var
  FIniSettings : TInifile;
  FForm : TForm;

begin
  if Owner is TForm then
     FForm := Owner as TForm
   else
     exit;

  FIniSettings := TIniFile.Create(IniFileName);
  try
    with FIniSettings do
    begin
      WriteInteger(stPosition,FForm.Name+stLeft,FForm.Left);
      WriteInteger(stPosition,FForm.Name+stTop,FForm.Top);
      WriteInteger(stPosition,FForm.Name+stWidth,FForm.Width);
      WriteInteger(stPosition,FForm.Name+stHeight,FForm.Height);
    end;
  finally
    FIniSettings.Free;
  end;
end;

procedure TIniManager.ScreenAdjust;
var
  FForm : TForm;

begin
  if Owner is TForm then
     FForm := Owner as TForm
   else
     exit;

  fform.Position := poDesigned;
  FForm.top := Screen.DesktopTop;
  FForm.left := Screen.DesktopLeft;
  FForm.Width := Screen.DesktopWidth;
  FForm.Height := Screen.DesktopHeight;

end;

procedure TIniManager.InitOwnerForm;
var
  FIniSettings:TInifile;
  FForm : TForm;
  oldVisible : boolean;
  l : Integer;

begin
  if Owner is TForm then
     FForm := Owner as TForm
   else
     exit;

  FIniSettings := TIniFile.Create(IniFileName);
  try //Name=Nom du composant
    with FIniSettings do
    begin
      if not (FForm.Position = poDesigned) then
         begin
           try
             oldVisible := fform.Visible;
             fform.Visible := false;
             FForm.Position := poDesigned;
             fform.Visible := oldVisible;
           except
           end;
         end;
      l := ReadInteger(stPosition,FForm.Name+stLeft,FForm.Left);
      if l = 0 then
         l := 40;
      FForm.Left := l;
      l := ReadInteger(stPosition,FForm.Name+stTop,FForm.Top);
      if l = 0 then
         l := 40;
      FForm.Top := l;
      if FForm.BorderStyle = bsSizeAble then
         begin
           FForm.Width := ReadInteger(stPosition,FForm.Name+stWidth,FForm.Width);
           FForm.Height := ReadInteger(stPosition,FForm.Name+stHeight,FForm.Height);
         end;
    end;
  finally
    FIniSettings.Free;
  end;
end;

procedure TIniManager.Lit;
var
  i,k : integer;
  C : TFormControl;
  FIniSettings:TInifile;
  PropInfo : PPropInfo;
  s,s2 : String;
  f : double;
  b : boolean;
  g : integer;
  l : TStringList;
  
  //"panel" désigne glt un Tpanel mais ce peut être tout contrôle
  Procedure ReadCoordFromIniFile(const Panel:TWinControl);
  var
    st : AnsiString;

  begin
    if not Assigned(Panel) then Exit;

    If Trim(panel.name)='' then
    Begin //aide au déboguage (à enlever après)
      ShowMessage('Inimanager DEBUG MSG : il y a des composants sans nom');
      exit;
    End;

    with FIniSettings do
      begin
          st:=Panel.name+stleft;
          Panel.Left:=ReadInteger(FnomSection,St,Panel.Left);
          st:=Panel.name+stTop;
          Panel.Top:=ReadInteger(FnomSection,st,Panel.Top);
          st:=Panel.name+stWidth;
          Panel.Width:=ReadInteger(FNomSection,st,Panel.width);
          st:=Panel.name+stHeight;
          Panel.Height:=ReadInteger(FnomSection,St,Panel.Height);
       end;
  End;

  Procedure ReadRestorePosFromIniFile(const Panel:TdfsSplitter);
  var
    st : AnsiString;

  begin
    if not Assigned(Panel) then Exit;

    If Trim(panel.name)='' then
    Begin //aide au déboguage (à enlever après)
      ShowMessage('Inimanager DEBUG MSG : il y a des composants sans nom');
      exit;
    End;

    with FIniSettings do
      begin
        st:=Panel.name+stMaximized;
        Panel.Maximized:= boolean(ReadInteger(FnomSection,St,longint(Panel.Maximized)));
        st:=Panel.name+stMinimized;
        Panel.Minimized:= boolean(ReadInteger(FnomSection,St,longint(Panel.Minimized)));
        st:=Panel.name+stRestorePos;
        Panel.RestorePos:=ReadInteger(FnomSection,St,Panel.restorePos);
      end;
  end;

  Procedure ReadDBGridColumnsWidthFromIniFile(const Panel:TDBGrid); far;
  var
    st : AnsiString;
    i : integer;

  begin
    If not assigned(Panel) then Exit;

    If Trim(panel.name)='' then
    Begin //aide au déboguage (à enlever après)
      ShowMessage('Inimanager DEBUG MSG : il y a des composants sans nom');
      exit;
    End;

    with FIniSettings do
    for i := 0 to Panel.Columns.Count -1 do
    begin
      st:= Panel.Name+Panel.Columns[i].DisplayName+stwidth;
      Panel.Columns[i].width := ReadInteger(FnomSection,St,Panel.Columns[i].width);
    end;
  end;

  Procedure ReadListViewColumnsWidthFromIniFile(const Panel:TCtnListView); far;
  var
    st : AnsiString;
    i : integer;

  begin
    If not assigned(Panel) then Exit;

    If Trim(panel.name)='' then
    Begin //aide au déboguage (à enlever après)
      ShowMessage('Inimanager DEBUG MSG : il y a des composants sans nom');
      exit;
    End;

    with FIniSettings do
    for i := 0 to Panel.Columns.Count -1 do
    begin
      st:= Panel.Name+Panel.Columns[i].Caption+IntToStr(i)+stwidth;
      Panel.Columns[i].width := ReadInteger(FnomSection,St,Panel.Columns[i].width);
    end;
  end;

  Procedure ReadStringGridColumnsWidthFromIniFile(const Panel:TCtnStringGrid); far;
  var
    st : AnsiString;
    i : integer;

  begin
    If not assigned(Panel) then Exit;

    If Trim(panel.name)='' then
    Begin //aide au déboguage (à enlever après)
//      ShowMessage('Inimanager DEBUG MSG : il y a des composants sans nom');
      exit;
    End;

    with FIniSettings do
    for i := 0 to Panel.ColCount -1 do
    begin
      st:= Panel.Name+IntToStr(i)+stwidth;
      Panel.ColWidths[i] := ReadInteger(FnomSection,St,Panel.ColWidths[i]);
    end;
  end;

begin
  FIniSettings := TIniFile.Create(IniFileName);
  try //Name=Nom du composant
    for i := 0 to Panels.Count-1 do
    begin
      C := Panels.Items[i] as TFormControl;
      if not Assigned (C) then continue
        else
      if c.control = nil then continue;

//      if Assigned (C) then
         begin
           if C.SavePosition then
              begin
                if C.Control is TWinControl then
                   readCoordFromIniFile(C.Control as TWinControl)
                 else
                if C.Control is TdfsSplitter then
                   readRestorePosFromIniFile(C.Control as TdfsSplitter);
              end;
           if C.SaveVisible then
              begin
                if C.Control is TControl then
                   begin
                     CtnGetBoolProp(c.control,'visible', b);
                     b := FIniSettings.ReadBool(FnomSection,c.control.name+'visible',b);
                     CtnSetBoolProp(c.control,'visible', b);
                   end;
              end;
           if C.SaveColumns then
              begin
                if C.Control is TDBGrid then
                   readDbGridColumnsWidthFromIniFile(C.Control as TDBGrid)
                 else
                if C.Control is TCtnStringGrid then
                   readStringGridColumnsWidthFromIniFile(C.Control as TCtnStringGrid)
                 else
                if C.Control is TCtnListView then
                   readListViewColumnsWidthFromIniFile(C.Control as TCtnListView)
              end;

           if C.AutoColor then
              begin
                if C.Control is TJvNetscapeSplitter then
                    begin
                      SetColorProperty(C.Control, ColorGrid,'color');
                      if TJvNetscapeSplitter (c.control).parentColor then
                         SetColorProperty(C.Control.Parent, ColorGrid,'color');
                    end
                  else
                if C.Control is TDoubleListBox then
                    SetColorProperty(C.Control, ColorGrid,'listcolor')
                  else
                if C.Control is TDoubleDicListBox then
                    SetColorProperty(C.Control, ColorGrid,'listcolor')
(*
                  else
                if ExistProperty(C.Control,'colordesktop') then
                    SetColorProperty(C.Control, ColorGrid,'colordesktop')
*)
                  else
                if ExistProperty(C.Control,'papercolor') then
                    SetColorProperty(C.Control, ColorGrid,'papercolor')
                  else
                    begin
                      SetColorProperty(C.Control, ColorGrid);
                      if c.control is TDbControlGridVert then
                         begin
                           TDbControlGridVert (c.control).RefreshColumns;
                         end;
                      if C.Control is TPanel then
                         if TPanel (c.control).parentColor then
                            SetColorProperty(C.Control.Parent, ColorGrid,'color');
//                      SetColorProperty(C.Control.Parent, ColorGrid);
                    end;
              end;
              
//           if C.ActiveHistoryList then
           if (c.control is TDBControlGridVert) or (c.control is TDBControlGrid) then
              begin
                PropInfo := GetPropInfo(c.Control.ClassInfo, 'UseHistoryCombobox');
                if Assigned(PropInfo) then
                   SetOrdProp(c.control, PropInfo, ord(c.ActiveHistoryList));
              end;

         if C.SaveValue then
            begin
              if c.SaveValuePropNames <> '' then
                 begin
                   l := TStringList.Create;
                   try
                     GetDelimitedText (l, c.SaveValuePropNames);
                     for k := 0 to L.Count - 1 do
                     begin
                       s2 := l[k];
                       if ExistProperty(C.Control,s2) then
                          begin
                            CtnGetStrProp(c.control,s2, s);
                            S := FIniSettings.ReadString(FnomSection,c.control.name+s2,s);
                            CtnSetStrProp(c.control,s2, s);
                          end;
                     end;
                   finally
                     l.free;
                   end;

                 end
               else
                 begin
              if ExistProperty(C.Control,'value') then
                 begin
                   case PropType (c.control,'value') of
                     tkFloat :
                       begin
                         CtnGetRealProp(c.control,'value', f);
                         f := FIniSettings.ReadFloat(FnomSection,c.control.name+'Value',f);
                         CtnSetRealProp(c.control,'value', f);
                       end;
                     tkInteger :
                       begin
                         CtnGetIntProp(c.control,'value', g);
                         g := FIniSettings.ReadInteger(FnomSection,c.control.name+'Value',g);
                         CtnSetIntProp(c.control,'value', g);
                       end;
                   end;
                 end;
              if ExistProperty(C.Control,'text') then
                 begin
                   CtnGetStrProp(c.control,'text', s);
                   S := FIniSettings.ReadString(FnomSection,c.control.name+'text',s);
                   CtnSetStrProp(c.control,'text', s);
                 end;
              if ExistProperty(C.Control,'checked') then
                 begin
                   CtnGetBoolProp(c.control,'checked', b);
                   b := FIniSettings.ReadBool(FnomSection,c.control.name+'checked',b);
                   CtnSetBoolProp(c.control,'checked', b);
                 end;
(*
              if ExistProperty(C.Control,'visible') then
                 begin
                   CtnGetBoolProp(c.control,'visible', b);
                   b := FIniSettings.ReadBool(FnomSection,c.control.name+'visible',b);
                   CtnSetBoolProp(c.control,'visible', b);
                 end
*)
              if ExistProperty(C.Control,'selcolor') then
                 begin
                   CtnGetIntProp(c.control,'selcolor', g);
                   g := FIniSettings.ReadInteger(FnomSection,c.control.name+'selcolor',g);
                   CtnSetIntProp(c.control,'selcolor', g);
                 end;
              if ExistProperty(C.Control,'papercolor') then
                 begin
                   CtnGetIntProp(c.control,'papercolor', g);
                   g := FIniSettings.ReadInteger(FnomSection,c.control.name+'papercolor',g);
                   CtnSetIntProp(c.control,'papercolor', g);
                 end;
              if ExistProperty(C.Control,'itemindex') then
                 begin
                   CtnGetIntProp(c.control,'itemindex', g);
                   g := FIniSettings.ReadInteger(FnomSection,c.control.name+'itemindex',g);
                   CtnSetIntProp(c.control,'itemindex', g);
                 end;
              if ExistProperty(C.Control,'absoluteindex') then
                 begin
                   CtnGetIntProp(c.control,'absoluteindex', g);
                   g := FIniSettings.ReadInteger(FnomSection,c.control.name+'absoluteindex',g);
                   CtnSetIntProp(c.control,'absoluteindex', g);
                 end;
              if ExistProperty(C.Control,'tabindex') then
                 begin
                   CtnGetIntProp(c.control,'tabindex', g);
                   g := FIniSettings.ReadInteger(FnomSection,c.control.name+'tabindex',g);
                   CtnSetIntProp(c.control,'tabindex', g);
                 end;
(*
              if ExistProperty(C.Control,'Activepage') then
                 begin
                   if (c.control is TpageControl) then
                      begin
                        g := TPageControl(c.control).ActivePageIndex;
                        g := FIniSettings.ReadInteger(FnomSection,c.control.name+'activepageindex',g);
                        TPageControl(c.control).ActivePageIndex := g;
                      end
                    else
                      begin
                        CtnGetIntProp(c.control,'activepageindex', g);
                        g := FIniSettings.ReadInteger(FnomSection,c.control.name+'activepageindex',g);
                        CtnSetIntProp(c.control,'activepageindex', g);
                      end;
                 end;
*)
              if ExistProperty(C.Control,'position') then
                 begin
                   CtnGetIntProp(c.control,'position', g);
                   g := FIniSettings.ReadInteger(FnomSection,c.control.name+'position',g);
                   CtnSetIntProp(c.control,'position', g);
                 end;
              if ExistProperty(C.Control,'down') then
                 begin
                   CtnGetBoolProp(c.control,'down', b);
                   b := FIniSettings.ReadBool(FnomSection,c.control.name+'down',b);
                   CtnSetBoolProp(c.control,'down', b);
                 end;
              if (c.control is TTreeView) then
                 begin
//                   CtnGetIntProp(c.control,'selectedindex', g);
                   g := FIniSettings.ReadInteger(FnomSection,c.control.name+'absoluteindex',g);

                   with TTreeView(c.Control) do
                   begin
                     if items.Count <> 0 then
                        selected := items[g];
                   end;
                 end;
              end;
            end;

         end;
    end;
  finally
    FInisettings.Free;
  end;
end;

procedure TIniManager.Load;
begin
  Lit;
end;

procedure TIniManager.SaveCtnObject(aCtnObject: TCustomctnObject; withKeyfield: boolean);
var
  i : integer;
  Obj : TCustomCtnObject;
  Nb : integer;

begin
   if aCtnObject = nil then exit;

   NB := ReadValueAsInteger('NOMBRE_'+aCtnObject.Name+'_'+IntToStr(aCtnObject.IdRecordValue),0);
   for i := 1 to NB do
   begin
     DeleteKey ('VALEURS_'+aCtnObject.Name+'_'+IntToStr(aCtnObject.IdRecordValue)+'_'+intToStr(i));
   end;

  for i := 1 to aCtnObject.CountDetail do
  begin
    Obj := aCtnObject.ObjectDetails [i-1];
    if withKeyField then
       WriteValue('VALEURS_'+aCtnObject.Name+'_'+IntToStr(aCtnObject.IdRecordValue)+'_'+intToStr(i),obj.AsCSV)
     else
       WriteValue('VALEURS_'+aCtnObject.Name+'_'+IntToStr(aCtnObject.IdRecordValue)+'_'+intToStr(i),obj.AsCSV2);
  end;
  WriteValueAsinteger('NOMBRE_'+aCtnObject.Name+'_'+IntToStr(aCtnObject.IdRecordValue),aCtnObject.CountDetail);
end;

procedure TIniManager.LoadCtnObject(aCtnObject: TCustomctnObject; withKeyfield: boolean);
var
  NB : integer;
  i : integer;
  obj : TCustomCtnObject;

begin
   if aCtnObject = nil then exit;
    NB := ReadValueAsInteger('NOMBRE_'+aCtnObject.Name+'_'+IntToStr(aCtnObject.IdRecordValue),0);
    for i := 1 to NB do
    begin
      Obj := aCtnObject.ObjectDetails [i-1];
      if obj = nil then
         obj := aCtnObject.CtnParentList.CreateAndAddCtnObject;
      obj.Ascsv2 := ReadValue(FNomSection, 'VALEURS_'+aCtnObject.Name+'_'+IntToStr(aCtnObject.IdRecordValue)+'_'+IntToStr(i),'');
    end;
end;

Procedure TIniManager.SetActiveHistoryList (value : boolean);
var
  i : integer;
  C : TFormControl;
  PropInfo : PPropInfo;

begin
  for i := 0 to Panels.Count-1 do
  begin
    C := Panels.Items [i] as TFormControl;
    if not Assigned (C) then continue
      else
    if c.control = nil then continue;
//    if Assigned (C) then
       begin
         if (c.control is TDBControlGridVert) or (c.control is TDBControlGrid) then
            begin
              PropInfo := GetPropInfo(c.Control.ClassInfo, 'UseHistoryCombobox');
              if Assigned(PropInfo) then
                 SetOrdProp(c.control, PropInfo, ord(Value));
            end
          else
         if (c.control is THistoryCombobox) then
            begin
              if not value then
                 begin
                   THistoryCombobox(c.control).Persist.Key := '';
                   THistoryCombobox(c.control).Persist.Enable := false;
                   THistoryCombobox(c.control).Items.Clear;
                 end
               else
                 begin
                   THistoryCombobox(c.control).HistoryId  := THistoryCombobox(c.control).HistoryId;
                 end;
            end;
       end;
  end;
end;

procedure TIniManager.setFormatFiche(aName: AnsiString; value: TFormatFiche);
var
  FIniSettings : TInifile;
  i : Integer;

begin
  FIniSettings := TIniFile.Create(IniFileName);
  try
    with FIniSettings do
    begin
      WriteInteger('formatfiche',aName,Ord(value));
    end;
  finally
    FIniSettings.Free;
  end;
end;

procedure TIniManager.setListControls(const Value: TListControls);
begin
//  FListControls := Value;
end;

Procedure TIniManager.InitActiveHistoryList;
var
  i : integer;
  C : TFormControl;
  PropInfo : PPropInfo;

begin
  for i := 0 to Panels.Count-1 do
  begin
    C := Panels.Items [i] as TFormControl;
    if not Assigned (C) then continue
      else
    if c.control = nil then continue;

    PropInfo := GetPropInfo(c.Control.ClassInfo, 'UseHistoryCombobox');
    if Assigned(PropInfo) then
       SetOrdProp(c.control, PropInfo, ord(c.ActiveHistoryList));
  end;
end;

Procedure TIniManager.SetReadOnly (value : boolean);
var
  i : integer;
  C : TFormControl;

begin
  for i := 0 to Panels.Count-1 do
  begin
    C := Panels.Items [i] as TFormControl;
    if not Assigned (C) then continue
      else
    if c.control = nil then continue;
//    if Assigned (C) then
       begin
         if C.AutoReadOnly then
            if C.Control is TCtnListView then
               begin
                 if not C.NegativeState then
                    SetReadOnlyProperty(C.Control, Value,'readonlyex')
                  else
                    SetReadOnlyProperty(C.Control, not Value,'readonlyex');
               end
             else
            if C.Control is TCustomListView then
               begin
                 if not C.NegativeState then
                    SetEnabledProperty(C.Control.Parent, not Value)
                  else
                    SetEnabledProperty(C.Control.Parent, Value);
               end
             else
               begin
                 if not C.NegativeState then
                    SetReadOnlyProperty(C.Control, Value)
                  else
                    SetReadOnlyProperty(C.Control, not Value);
               end;
               
         if C.AutoEnabled then
            begin
              if not C.NegativeState then
                 SetEnabledProperty(C.Control, not Value)
               else
                 SetEnabledProperty(C.Control,Value);
            end;
       end;
  end;
end;
Procedure TIniManager.SetVisible (value : boolean);
var
  i : integer;
  C : TFormControl;

begin
  for i := 0 to Panels.Count-1 do
  begin
    C := Panels.Items [i] as TFormControl;
    if not Assigned (C) then continue
      else
    if c.control = nil then continue;
   if C.AutoVisible then
      begin
        if not C.NegativeState then
           SetVisibleProperty(C.Control, Value)
         else
           SetVisibleProperty(C.Control,not Value);
      end;
  end;
end;

procedure TIniManager.Open;
begin
  Lit;
end;

procedure TIniManager.ApplyAutocolor(aControl: TControl);
var
  c : TFormControl;

begin
  c := findItem(aControl);
  if c <> nil then
           if C.AutoColor then
              begin
                if C.Control is TDoubleListBox then
                    SetColorProperty(C.Control, ColorGrid,'listcolor')
                  else
                if C.Control is TDoubleDicListBox then
                    SetColorProperty(C.Control, ColorGrid,'listcolor')
                  else
                if ExistProperty(C.Control,'colordesktop') then
                    SetColorProperty(C.Control, ColorGrid,'colordesktop')
                  else
                if ExistProperty(C.Control,'papercolor') then
                    SetColorProperty(C.Control, ColorGrid,'papercolor')
                  else
                    begin
                      SetColorProperty(C.Control, ColorGrid);
//                      SetColorProperty(C.Control.Parent, ColorGrid);
                    end;
              end;

end;

procedure TIniManager.Close;
begin
  Ecrit;
end;

constructor TListControls.Create(iniManager: TIniManager);
begin
  inherited Create(TFormControl);
  FIniManager := IniManager;
end;

function TListControls.GetOwner: TPersistent;
begin
  Result := FIniManager;
end;

procedure TListControls.SetItem (index : integer; value : TFormControl);
begin
  inherited SetItem(Index, Value);
end;

function TListControls.GetItem (index : integer) : TFormControl;
var
  o : TCollectionItem;

begin
  o := inherited GetItem(Index);
  if o <> nil then
     Result := TFormControl(o)
   else
     Result := nil;
end;

function TListControls.GetControl (index : integer) : TControl;
var
  o : TCollectionItem;

begin
  o := inherited GetItem(Index);
  if o <> nil then
     Result := TFormControl(o).Control
   else
     Result := nil;

//  Result := TControl(inherited GetItem(Index));
end;

function TListControls.Add: TFormControl;
begin
  Result := TFormControl(inherited Add);
end;


constructor TFormControl.Create(Collection: TCollection);
begin
(*
  FWidth := 50;
  FBevel := pbLowered;
  FParentBiDiMode := True;
*)
  inherited Create(Collection);
  fActiveHistoryList := true;
end;

destructor TFormControl.destroy;
begin
  fControl := nil;
  inherited Destroy;
end;

procedure TFormControl.Assign(Source: TPersistent);
begin
  if Source is TFormControl then
  begin
(*
    Text := TStatusPanel(Source).Text;
    Width := TStatusPanel(Source).Width;
    Alignment := TStatusPanel(Source).Alignment;
    Bevel := TStatusPanel(Source).Bevel;
    Style := TStatusPanel(Source).Style;
*)
  end
  else inherited Assign(Source);
end;

procedure TFormControl.SetControl (Value :TControl);
begin
  FControl := Value;
  if Value is TDbGrid then
     begin
       SaveColumns := true;
     end;
  if (Value is TDBControlGridVert) or (value is TDBControlGrid) then
     begin
//       ActiveHistoryList := true;
     end;
end;

function TFormControl.GetDisplayName: String;
begin
  if Assigned (Control) then
     Result := Control.Name;
  if Result = '' then Result := inherited GetDisplayName;
end;


end.
