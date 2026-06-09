{ 08/06/2018 08:10:36 (GMT+2:00) > [herve.escriou] checked in   }
{ 23/07/2016 09:45:44 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 14/08/2015 21:48:02 (GMT+2:00) > [escriou2 on B39GK4J_HE] checked in   }
{ 16/06/2014 22:20:36 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 13/02/2014 15:08:09 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.160)  }
{ 30/01/2014 20:39:10 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.160)  }
{ 29/01/2014 22:48:55 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 06/08/2013 21:50:21 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.100.11)  }
{ 25/07/2013 23:05:36 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.20)  }
{ 08/07/2012 22:55:04 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 23/02/2012 21:26:47 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 12/01/2011 23:33:41 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 15/08/2010 16:23:29 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 26/10/2004 13:35:17 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 12/05/2004 14:31:29 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 11-05-2004 17:14:37 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 28/04/2004 18:11:17 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 26/04/2004 16:21:25 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 23/04/2004 14:03:55 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 22/04/2004 17:26:57 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{.$include Directives.pas}
{   PROJET : Objets containers
    unité ControlTools.pas
    Mise à jour le 15/08/2010
    Copyright (c) 95,2010 Hervé Escriou,  Ver 6.0   }
unit ControlTools;

interface

uses
   SysUtils,Classes,
{$ifdef Android}
   FMX.Forms,
   FMX.controls,
   FMX.types,
   System.UITypes,
   FMX.Menus,
   FMX.TreeView,
   fmx.Graphics,
{$else}
   Windows,
   vcl.Graphics,
   vcl.Forms,
   vcl.Controls,
   vcl.Menus,
   vcl.ComCtrls,
   JvCombobox,
{$endif}
   CtnConsts;

procedure WriteToLogFile (s : string);
function IniFileName : string;
function ErrFileName : string;
function LogFileName : string;
function DocTmpFileName : string;
function PathExe : string;
function NameExe : string;
function GetUserDataPathName (ApplicationName : string =''): string;
function GetDataPathName (ApplicationName : string =''): string;

procedure VisibleControls (Controls : array of TControl; Value : boolean);
procedure CheckedControls (Controls : array of TControl; Value : boolean);
procedure VisibleTabControls (Controls : array of TControl; Value : boolean);
procedure EnableControls (Controls : array of TControl; Value : boolean);
procedure EnableButtons(Buttons : array of TControl; const value : boolean);
procedure ReadOnlyControls (Controls : array of TControl; Value : boolean);
procedure SetCursorControls (Controls : array of TControl; Value : TCursor);
procedure ColorControls (Controls : array of TControl; Value : TColor);
procedure FontColorControls (Controls : array of TControl; Value : TColor);
procedure VisibleColumns (columnsName  : array of string; aGrid : TControl; value : boolean);
procedure readOnlyColumns (columnsName  : array of string; aGrid : TControl;value : boolean);

procedure VisibleMenuItems (MenuItems : array of TMenuItem; Value : boolean);
procedure EnableMenuItems (MenuItems : array of TMenuItem; Value : boolean);

function ExistComponentByName (aowner : TComponent; const aName: string) : boolean;

procedure SetColorProperty(Source: TObject; AValue : TColor; APropName : string); overload;
procedure SetColorProperty(Source: TObject; AValue : TColor); overload;
procedure SetFontColorProperty(Source: TObject; AValue : TColor);
procedure SetReadOnlyProperty(Source: TObject; AValue : boolean; PropertyName : string = 'readonly');
procedure SetEnabledProperty(Source: TObject; AValue : boolean);
{$ifdef Android}
function LibelleToAbsoluteIndex (ListItems : TTreeViewItem; St :String):Integer;
function ObjectToAbsoluteIndex (ListItems : TTreeViewItem; obj :TObject):Integer;
{$else}
procedure SetBorderStyleProperty(Source: TObject; AValue : TBorderStyle);
function GetBorderStyleProperty(Source: TObject) : TBorderStyle;
function LibelleToAbsoluteIndex (ListItems : TTreeNodes; St :String):Integer; overload;
function LibelleToAbsoluteIndex (ListItems : TTreeNode; St :String):Integer; overload;
function ObjectToAbsoluteIndex (ListItems : TTreeNodes; obj :TObject):Integer;
procedure ExtractShell32Icons (IconesListe: TImageList);
{$endif}
procedure SetCtl3DProperty(Source: TObject; AValue : boolean);
procedure SetVisibleProperty(Source: TObject; AValue : boolean);

{$ifdef Android}
function GetActiveForm (AControl : TFmxObject) : TForm;
{$else}
function GetActiveForm (AControl : TControl) : TForm;
procedure setSelectedCB (aCB : TJvCheckedComboBox; aText : string);
{$endif}



implementation

uses
{$ifdef Android}
  fmx.stdCtrls,
{$else}
  shellApi,
  vcl.stdCtrls,
  JclSysInfo,
  unitComp_logtofile,
  debugtools,
{$endif}
  Math,TypInfo;

function ExistComponentByName (aowner : TComponent; const aName : string) : boolean;
var
  c : TComponent;
  i : integer;

begin
  result := false;
  for i := 0 to aOwner.componentCount-1 do
  begin
    c := aOwner.components [i];
   if sameText (aName, c.Name) then
      exit (true);
  end;
end;


{$ifdef Android}
{$else}
procedure setSelectedCB (aCB : TJvCheckedComboBox; aText : string);
var
  l : TStringList;
  s : string;

begin
  l := TStringList.Create;
  try
    l.Delimiter := aCB.Delimiter;
    l.StrictDelimiter := True;
    l.DelimitedText := aText;
    for s in l do
    begin
      aCB.checked[aCB.Items.IndexOf(s)] := True;
    end;
  finally
    l.Free;
  end;
end;
{$endif}


{$ifdef Android}
{$else}
procedure ExtractShell32Icons (IconesListe: TImageList);
var
//  IconesListe: TImageList;
  i, NbShell32Icones: Cardinal;
  IconeLarge, IconeSmall: HICON;
  UneIcone: TIcon;
  Node: TTreeNode;
begin
//  IconesListe := TImageList.Create(Self);
  IconesListe.BkColor :=clWindow;
  NbShell32Icones := ExtractIconEx(PChar('c:\windows\system32\shell32.dll'), -1, IconeLarge, IconeSmall, 0);
  for i := 0 to NbShell32Icones - 1 do
  begin
    UneIcone := TIcon.Create;
    ExtractIconEx(PChar('c:\windows\system32\shell32.dll'), i, IconeLarge, IconeSmall, 1);
    UneIcone.ReleaseHandle;
    UneIcone.Handle := IconeSmall;
    IconesListe.AddIcon(UneIcone);
  end;

(*
  TreeView1.Items.Clear;
  TreeView1.Images := IconesListe;
  for i := 0 to NbShell32Icones - 1 do
  begin
    Node := TreeView1.Items.Add(nil, 'node n°' + IntToStr(i));
    Node.ImageIndex := i;
  end;
*)
end;
{$endif}

{$ifdef Android}
function ObjectToAbsoluteIndex (ListItems : TTreeViewItem; obj :TObject):Integer;
var
  i : integer;
  o : TObject;

begin
  Result := 0;
(*
  if ListItems.Count > 0 then
     for i := 0 to ListItems.count-1 do
     begin
       o := ListItems[i].Data;
       if o =obj then
          begin
            Result := i;
            Break;
          end;
     end;
*)
end;

function LibelleToAbsoluteIndex (ListItems : TTreeViewItem; St :String):Integer;
var
  i,l : integer;
  Aux:string;

begin
  Result := 0;
  i:=0;
  l:=0;
  Aux:='';
(*
  if ListItems.Count>0 then
     for i := 0 to ListItems.count-1 do
     begin
       Aux := ListItems[i].text;
       L:=Pos(':',aux);
       if (l<>0) then
          aux:=Trim(Copy(Aux,0,l-1));

       if AnsiCompareText (Aux,St) = 0 then
          begin
            Result := i;
            Break;
          end;
     end;
*)
end;//LibelleToAbsoluteIndex
{$else}
function LibelleToAbsoluteIndex (ListItems : TTreeNode; St :String):Integer;
var
  i,l : integer;
  Aux:string;

begin
  Result := ListItems.Index;
  i:=0;
  l:=0;
  Aux:='';
  if ListItems.Count>0 then
     for i := 0 to ListItems.count-1 do
     begin
       Aux := ListItems[i].text;
       L:=Pos(':',aux);
       if (l<>0) then
          aux:=Trim(Copy(Aux,0,l-1));

       if AnsiCompareText (Aux,St) = 0 then
          begin
            Result := i;
            Break;
          end;
     end;

end;//LibelleToAbsoluteIndex

function LibelleToAbsoluteIndex (ListItems : TTreeNodes; St :String):Integer;
var
  i,l : integer;
  Aux:string;

begin
  Result := 0;
  i:=0;
  l:=0;
  Aux:='';

  if ListItems.Count>0 then
     for i := 0 to ListItems.count-1 do
     begin
       Aux := ListItems[i].text;
       L:=Pos(':',aux);
       if (l<>0) then
          aux:=Trim(Copy(Aux,0,l-1));

       if AnsiCompareText (Aux,St) = 0 then
          begin
            Result := i;
            Break;
          end;
     end;
end;//LibelleToAbsoluteIndex

function ObjectToAbsoluteIndex (ListItems : TTreeNodes; obj :TObject):Integer;
var
  i : integer;
  o : TObject;

begin
  Result := 0;
  if ListItems.Count > 0 then
     for i := 0 to ListItems.count-1 do
     begin
       o := ListItems[i].Data;
       if o =obj then
          begin
            Result := i;
            Break;
          end;
     end;
end;
{$endif}


procedure SetCtl3DProperty(Source: TObject; AValue : boolean);
var PropInfo : PPropInfo;
begin
  if not Assigned(Source) then Exit;

  PropInfo := GetPropInfo(Source.ClassInfo, 'Ctl3D');
  if Assigned(PropInfo) then
    SetOrdProp(Source, PropInfo, ord(AValue));
end;

function GetFontProperty(Source: TObject): TFont;
var
  PropInfo : PPropInfo;

begin
  Result := nil;
  if not Assigned(Source) then Exit;

  { Si l'objet a une propriété publiée de nom 'Font',
    on initialise sa valeur }
  PropInfo := GetPropInfo(Source.ClassInfo, 'Font');
  if Assigned(PropInfo) then
    Result :=TFont (GetOrdProp(Source, PropInfo));
end;

procedure SetColorProperty(Source: TObject; AValue : TColor);
var PropInfo : PPropInfo;
begin
  if not Assigned(Source) then Exit;

  { Si l'objet a une propriété publiée de nom 'Color',
    on initialise sa valeur }
(*
  PropInfo := GetPropInfo(Source.ClassInfo, 'Color');
  if Assigned(PropInfo) then
    SetOrdProp(Source, PropInfo, integer(AValue));
*)
  SetColorProperty(Source,AValue,'color');
end;

procedure SetColorProperty(Source: TObject; AValue : TColor; APropName : string);
var PropInfo : PPropInfo;
begin
  if not Assigned(Source) then Exit;

  PropInfo := GetPropInfo(Source.ClassInfo, APropName);
  if Assigned(PropInfo) then
    SetOrdProp(Source, PropInfo, integer(AValue));
end;

procedure SetFontColorProperty(Source: TObject; AValue : TColor);
var
  PropInfo : PPropInfo;
  aFont : TFont;
begin
  if not Assigned(Source) then Exit;

  { Recupération de obj font associé}
  aFont := GetFontProperty(Source);
  if not Assigned(aFont) then Exit;

  { Affectation valeur color }
  SetColorProperty(aFont, AValue);
end;

{$ifdef Android}
{$else}
function GetBorderStyleProperty(Source: TObject) : TBorderStyle;
var
  PropInfo : PPropInfo;

begin
  Result := bsNone;
  if not Assigned(Source) then Exit;

  PropInfo := GetPropInfo(Source.ClassInfo, 'BorderStyle');
  if Assigned(PropInfo) then
    Result := TBorderStyle (GetOrdProp(Source, PropInfo));
end;

procedure SetBorderStyleProperty(Source: TObject; AValue : TBorderStyle);
var PropInfo : PPropInfo;
begin
  if not Assigned(Source) then Exit;

  PropInfo := GetPropInfo(Source.ClassInfo, 'BorderStyle');
  if Assigned(PropInfo) then
    SetOrdProp(Source, PropInfo, LongInt(AValue));
end;
{$endif}


procedure SetReadOnlyProperty(Source: TObject; AValue : boolean; PropertyName : string = 'readonly');
var PropInfo : PPropInfo;
begin
  if not Assigned(Source) then Exit;

  { Si l'objet a une propriété publiée de nom 'DataSource',
    on initialise sa valeur }
  PropInfo := GetPropInfo(Source.ClassInfo, PropertyName);
  if Assigned(PropInfo) then
    SetOrdProp(Source, PropInfo, ord(AValue));
end;

procedure SetEnabledProperty(Source: TObject; AValue : boolean);
var PropInfo : PPropInfo;
begin
  if not Assigned(Source) then Exit;

  { Si l'objet a une propriété publiée de nom 'DataSource',
    on initialise sa valeur }
  PropInfo := GetPropInfo(Source.ClassInfo, 'Enabled');
  if Assigned(PropInfo) then
    SetOrdProp(Source, PropInfo, ord(AValue));
end;

procedure SetVisibleProperty(Source: TObject; AValue : boolean);
var PropInfo : PPropInfo;
begin
  if not Assigned(Source) then Exit;

  { Si l'objet a une propriété publiée de nom 'DataSource',
    on initialise sa valeur }
  PropInfo := GetPropInfo(Source.ClassInfo, 'Visible');
  if Assigned(PropInfo) then
    SetOrdProp(Source, PropInfo, ord(AValue));
end;

{$ifdef Android}
function GetActiveForm (AControl : TFmxObject) : TForm;
begin
  if AControl.Parent is TForm then
     Result := AControl.Parent as TForm
   else
     begin
       if AControl.Parent = nil then
          Result := nil
        else
          Result := GetActiveForm (AControl.Parent);
     end;
end;
{$else}
function GetActiveForm (AControl : TControl) : TForm;
begin
  if AControl.Parent is TForm then
     Result := AControl.Parent as TForm
   else
     begin
       if AControl.Parent = nil then
          Result := nil
        else
          Result := GetActiveForm (AControl.Parent);
     end;
end;
{$endif}

function ComponentToString(Component: TComponent): string;
var
  BinStream:TMemoryStream;
  StrStream: TStringStream;
  s: string;
begin
  BinStream := TMemoryStream.Create;
  try
    StrStream := TStringStream.Create(s);
    try
      BinStream.WriteComponent(Component);
      BinStream.Seek(0, soFromBeginning);
      ObjectBinaryToText(BinStream, StrStream);
      StrStream.Seek(0, soFromBeginning);
      Result:= StrStream.DataString;
    finally
      StrStream.Free;
    end;
  finally
    BinStream.Free
  end;
end;

function StringToComponent(Value: string): TComponent;
var
  StrStream:TStringStream;
  BinStream: TMemoryStream;
begin
  Result := nil;
  if Value = '' then exit;
  StrStream := TStringStream.Create(Value);
  try
    BinStream := TMemoryStream.Create;
    try
      ObjectTextToBinary(StrStream, BinStream);
      BinStream.Seek(0, soFromBeginning);
      Result := BinStream.ReadComponent(nil);

    finally
      BinStream.Free;
    end;
  finally
    StrStream.Free;
  end;
end;

procedure SetCursorControls (Controls : array of TControl; Value : TCursor);
var
  i : integer;

begin
  for i := 0 to High(Controls) do
    Controls[i].Cursor := value;
end;

procedure EnableControls (Controls : array of TControl; Value : boolean);
var
  i : integer;

begin
  for i := 0 to High(Controls) do
    Controls[i].Enabled := value;
end;

procedure EnableButtons(Buttons : array of TControl; const value : boolean);
begin
  EnableControls(Buttons,value);
  if (value) then
     setCursorControls(Buttons,crHandPoint)
   else
     setCursorControls(Buttons,crArrow);
end;

procedure ReadOnlyControls (Controls : array of TControl; Value : boolean);
var
  i : integer;

begin
  for i := 0 to High(Controls) do
    SetReadOnlyProperty(Controls[i], Value);
end;
procedure VisibleColumns (columnsName  : array of string; aGrid : TControl; value : boolean);
begin
end;
procedure readOnlyColumns (columnsName  : array of string; aGrid : TControl;value : boolean);
begin
end;

procedure EnableMenuItems (MenuItems : array of TMenuItem; Value : boolean);
var
  i : integer;

begin
  for i := 0 to High(MenuItems) do
    MenuItems[i].Enabled := value;
end;

procedure VisibleMenuItems (MenuItems : array of TMenuItem; Value : boolean);
var
  i : integer;

begin
  for i := low(MenuItems) to High(MenuItems) do
    MenuItems[i].Visible := value;
end;

procedure VisibleControls (Controls : array of TControl; Value : boolean);
var
  i : integer;

begin
  for i := low(Controls) to High(Controls) do
    Controls[i].Visible := value;
end;

procedure CheckedControls (Controls : array of TControl; Value : boolean);
var
  i : integer;

begin
  for i := low(Controls) to High(Controls) do
    if Controls[i] is TCheckBox then
{$ifdef Android}
    TCheckBox(Controls[i]).IsChecked := value;
{$else}
    TCheckBox(Controls[i]).Checked := value;
{$endif}
end;

procedure VisibleTabControls (Controls : array of TControl; Value : boolean);
var
  i : integer;

begin
{$ifdef Android}
{$else}
  for i := low(Controls) to High(Controls) do
    if Controls[i] is TTabSheet then
       TTabSheet(Controls[i]).TabVisible := value;
{$endif}
end;

procedure ColorControls (Controls : array of TControl; Value : TColor);
var
  i : integer;

begin
  for i := low(Controls) to High(Controls) do
    SetColorProperty(Controls[i], value);
end;

procedure FontColorControls (Controls : array of TControl; Value : TColor);
var
  i : integer;

begin
  for i := low(Controls) to High(Controls) do
    SetFontColorProperty(Controls[i], value);
end;


function StringToColorEX(const S: string): TColor;
begin
{$ifdef Android}
{$else}
  if AnsiComparetext(s,'clltGray') = 0 then
     Result := clltGray
   else
  if AnsiComparetext(s,'cldkGray') = 0 then
     Result := cldkGray
   else
  Result := StringtoColor (S);
{$endif}
end;


{=======================================}
{$ifdef Android}
{$else}
function GetHighlightColor(BaseColor: TColor): TColor;
begin
  Result := RGB(Min(GetRValue(ColorToRGB(BaseColor)) + 64, 255),
    Min(GetGValue(ColorToRGB(BaseColor)) + 64, 255),
    Min(GetBValue(ColorToRGB(BaseColor)) + 64, 255));
end;


function GetShadowColor(BaseColor: TColor): TColor;
begin
  Result := RGB(Max(GetRValue(ColorToRGB(BaseColor)) - 64, 0),
    Max(GetGValue(ColorToRGB(BaseColor)) - 64, 0),
    Max(GetBValue(ColorToRGB(BaseColor)) - 64, 0));
end;
{$endif}


function PathExe : string;
begin
{$ifdef Android}
  Result := '';
{$else}
  Result := ExtractFileDir (Application.EXEname);
{$endif}
end;

function NameExe : string;
begin
{$ifdef Android}
  Result := '';
{$else}
  Result := ExtractFileName (Application.EXEname);
{$endif}
end;
function InternalFileName (Extension : String): string;
begin
  Result := ChangeFileExt (GetDataPathName+'\'+NameExe,'.'+Extension);
end;

function GetDataPathName (ApplicationName : string =''): string;
var
  s : string;

begin
  if ApplicationName = '' then
     ApplicationName := NameEXE;

{$ifndef Android}
  if GetWindowsVersion in
  [wvWin95, wvWin95OSR2, wvWin98, wvWin98SE, wvWinME,
    wvWinNT31, wvWinNT35, wvWinNT351, wvWinNT4, wvWin2000, wvWinXP,
    wvWin2003, wvWinXP64, wvWin2003R2] then
    begin
      s := PathExe;
    end
  else
    begin
      s := NameExe;
      s := Copy(s,1,Pos('.',s)-1);
      if isService then
         s := GetCommonAppdataFolder+'\'+s    //c:\programdata
       else
         s := GetAppdataFolder+'\'+s;         //c:\utilisateur\xxx\appdata\roaming
    end;
  if not DirectoryExists(s) then
     ForceDirectories(s);
  Result := s;
{$else}
  Result := '';
{$endif}
end;

function GetUserDataPathName (ApplicationName : string =''): string;
var
  s : string;

begin
  if ApplicationName = '' then
     ApplicationName := NameEXE;

{$ifndef Android}
  if GetWindowsVersion in
  [wvWin95, wvWin95OSR2, wvWin98, wvWin98SE, wvWinME,
    wvWinNT31, wvWinNT35, wvWinNT351, wvWinNT4, wvWin2000, wvWinXP,
    wvWin2003, wvWinXP64, wvWin2003R2] then
    begin
      s := PathExe;
    end
  else
    begin
      s := NameExe;
      s := Copy(s,1,Pos('.',s)-1);
      s := GetAppdataFolder+'\'+s;
//      s := ChangeFileExt(ChangeFilePath(Application.EXEname,GetLocalCommonAppdata),'.ini');
//      s := GetCommonAppdataFolder+'\'+S;
    end;
  if not DirectoryExists(s) then
     ForceDirectories(s);
  Result := s;
{$else}
  Result := '';
{$endif}
end;

function IniFileName : string;
begin
  Result := InternalFileName('ini');
end;
function LogFileName : string;
begin
  Result := InternalFileName('log');
end;
function ErrFileName : string;
begin
  Result := InternalFileName('err');
end;

function DocTmpFileName : string;
begin
//  Result := ChangeFileExt (Application.EXEname,'.htm');
//  Result := ChangeFileExt (GetDataPathName+'\'+ExtractFileName(Application.EXEname),'.htm');
  Result := InternalFileName('htm');
end;

procedure WriteToLogFile (s : string);
var
  c : integer;
  dest : string;

begin
{$ifndef Android}
  with TLogToFile.Create (nil) do
  try
//    LogFileName := ChangeFileExt(Application.ExeName,'.log');
    LogFileName := ChangeFileExt (GetDataPathName+'\'+NameExe,'.log');
    WriteToLogFile('['+DateTimeToStr(Now)+'] '+s,0,0);
  finally
    Free;
  end;
{$endif}
end;

initialization
(*
  try
    RegisterClass (TCtnFont);
  except
  end;
*)
end.


