{ 20/09/2016 00:34:25 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 24/07/2016 15:39:13 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 06/06/2015 22:26:04 (GMT+2:00) > [escriou2] checked in   }
{ 19/07/2005 11:28:20 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 08/07/2003 14:31:14 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.134)  }
{ 27/06/2003 17:38:44 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.134)  }
{ 27/06/2003 17:35:20 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in   }
unit RssViewer;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  IdBaseComponent, IdComponent, IdTCPConnection, IdTCPClient,idhttp,
  ComCtrls, ExtCtrls, Buttons, ShellAPI, ImgList, System.ImageList;//, System.ImageList;

const
  WM_URLSelected = wm_User + 1;
// définies dans uMessages.pas
  WM_TOBRFORM=WM_USER+300;
  WM_TODETFORM=WM_USER+310;
  WpShowBrowseInfo = 700;

type
// TRssViewer ------------------------------------------------------------------
  TRssViewerDialog = class(TForm)
    Panel1: TPanel;
    tvDirect: TTreeView;
    btnUpdate: TSpeedButton;
    StatusBar: TStatusBar;
    ImageList1: TImageList;
    procedure FormShow(Sender: TObject);
    procedure btnUpdateClick(Sender: TObject);
    procedure tvDirectClick(Sender: TObject);
  private
    slURLs,
    slItems    : TStringList;
    function GetImageIndex(URL : String) : Integer;
//    function GetURL(Source, Dest: string): Boolean;
    function GetURL(const Source : string;var Dest: string): Boolean;
    procedure DoUpdate;
  public
    CompHandle : HWnd;
    aURL : String;
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function GetInfFileName : String;
    function GetSelectedURL : String;
  end;

  TRssViewerPanel = class(TCustomTreeView)
  private
    Fhttp: TIdHTTP;
    slURLs : TStringList;
    slItems : TStringList;
    fFeeds : TStrings;
    function GetImageIndex(URL : String) : Integer;
    function GetURL(const Source : string;var Dest: string): Boolean;
    procedure DoUpdate;
    procedure SetProxyPort (value : integer);
    function GetProxyPassword: string;
    function GetProxyPort: integer;
    function GetProxyServer: string;
    function GetProxyUsername: string;
    procedure setProxyPassword(const Value: string);
    procedure setProxyServer(const Value: string);
    procedure setProxyUsername(const Value: string);
    function GetFeeds: TStrings;
    procedure Setfeeds(const Value: TStrings);
  protected
    procedure DoClick(Sender: TObject);
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function GetSelectedURL : String;
    procedure Execute;
  published
    property ProxyPort : integer read GetProxyPort write setProxyPort;
    property ProxyServer : string read GetProxyServer write setProxyServer;
    property ProxyUsername : string read GetProxyUsername write setProxyUsername;
    property ProxyPassword : string read GetProxyPassword write setProxyPassword;
    property Feeds : TStrings read GetFeeds write Setfeeds;

    property Align;
    property Anchors;
    property AutoExpand;
    property BevelEdges;
    property BevelInner;
    property BevelOuter;
    property BevelKind default bkNone;
    property BevelWidth;
    property BiDiMode;
    property BorderStyle;
    property BorderWidth;
    property ChangeDelay;
    property Color;
    property Ctl3D;
    property Constraints;
    property DragKind;
    property DragCursor;
    property DragMode;
    property Enabled;
    property Font;
    property HideSelection;
    property HotTrack;
    property Images;
    property Indent;
    property MultiSelect;
    property MultiSelectStyle;
    property ParentBiDiMode;
    property ParentColor default False;
    property ParentCtl3D;
    property ParentFont;
    property ParentShowHint;
    property PopupMenu;
//    property ReadOnly;
    property RightClickSelect;
    property RowSelect;
    property ShowButtons;
    property ShowHint;
    property ShowLines;
    property ShowRoot;
    property SortType;
    property StateImages;
    property TabOrder;
    property TabStop default True;
    property ToolTips;
    property Visible;
    property OnAddition;
    property OnAdvancedCustomDraw;
    property OnAdvancedCustomDrawItem;
    property OnChange;
    property OnChanging;
    property OnCollapsed;
    property OnCollapsing;
    property OnCompare;
    property OnContextPopup;
    property OnCreateNodeClass;
    property OnCustomDraw;
    property OnCustomDrawItem;
    property OnDeletion;
    property OnEndDock;
    property OnEndDrag;
    property OnEnter;
    property OnExit;
    property OnExpanding;
    property OnExpanded;
    property OnGetImageIndex;
    property OnGetSelectedIndex;
    property OnKeyDown;
    property OnKeyPress;
    property OnKeyUp;
    property OnMouseDown;
    property OnMouseMove;
    property OnMouseUp;
    property OnStartDock;
    property OnStartDrag;
    { Items must be published after OnGetImageIndex and OnGetSelectedIndex }
    property Items;
  end;

// TNetDirect ------------------------------------------------------------------

  TURLSelectedEvent = procedure (Sender : TObject; aURL : String) of object;

  TRssViewer = class(TComponent)
  private
    fHWnd : HWnd;
    Fhttp: TIdHTTP;
    fURL : String;
    fOnURLSelected : TURLSelectedEvent;
    NetDialog : TRssViewerDialog;
    function GetTitle : String;
    procedure SetTitle(S : String);
  protected
    procedure CompWndProc(var Message: TMessage);
    procedure WMURLSelected(var Message: TMessage); message WM_URLSelected;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Execute;
  published
    property Title : String read GetTitle write SetTitle;
    property URL : String read fURL write fURL;
    property OnURLSelected: TURLSelectedEvent read fOnURLSelected write fOnURLSelected;
  end;

procedure Register;

implementation

{$R *.DFM}

uses
   SimpleRss,SimpleRssTypes;
//   InternetTools;


// TRssViewerDialog ------------------------------------------------------------------

const
  MaxItems    = 99;
  MaxSubItems = 99;
  sItem       = 'item';
  sSubItem    = 'subitem';

  conError    = 'Connection error, ';
  httpError   = 'Remote server "Not Found" error, ';
  puMsg       = 'using previous update';
  abMsg       = 'request aborted';

constructor TRssViewerDialog.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  slURLs := TStringList.Create;
  slItems := TStringList.Create;
end;

destructor TRssViewerDialog.Destroy;

begin
  slURLs.Free;
  slItems.Free;
  Inherited Destroy;
end;

procedure TRssViewerDialog.FormShow(Sender: TObject);

begin
  StatusBar.SimpleText := '';
end;

function TRssViewerDialog.GetURL(const Source : string; var Dest: string): Boolean;
begin
  try
    Result := false;//(UrlDownloadToFile(nil, PChar(source), PChar(Dest), 0, nil) = 0);
  except
    Result := False;
  end;
end;

function TRssViewerDialog.GetInfFileName : String;

var
  I : Integer;
  S : String;

begin
  I := Length(aURL);
  S := '';
  while (I > 1) And (aURL[I] <> '/') do
  begin
    S := aURL[I] + S;
    Dec(I)
  end;
  Result := S;
end;

function TRssViewerDialog.GetSelectedURL : String;

var I : Integer;

begin
  Result := '';
  with tvDirect do
    if selected <> nil then
      if Selected.Level > 0 then
      begin
        I := Integer(Selected.Data);
        Result := slURLs[I];
      end;
end;

function TRssViewerDialog.GetImageIndex(URL : String) : Integer;

var
  I : Integer;
  S : String;

begin
  S := '';
  Result := 1;
  I := Length(URL);
  while (I > 1) and (URL[I] <> '.') do
  begin
    S := URL[I] + S;
    Dec(I);
  end;
  if S = 'zip' then
    Result := 2
  else
    if S = 'exe' then
      Result := 3;
end;

procedure TRssViewerDialog.DoUpdate;
var
  Error : Boolean;
  I, J, X      : Integer;
  S1,S2, S3   : String;
  rItem, cItem : TTreeNode;
  r : TSimpleRSS;
  RssItem : TRssItem;
  
begin
  slItems.Clear;
  slURLs.Clear;
  tvDirect.Items.Clear;
  StatusBar.SimpleText := 'Connecting to: ' + aURL;
  Screen.Cursor := crHourGlass;
  try
//    Error := GetInetToStream (aURL,AStream);
    Error := Not GetURL(aURL, S1);
    StatusBar.SimpleText := '';
    if Error then                    // Connection error
         begin
           StatusBar.SimpleText := conError + abMsg;
           Exit;
         end
       else
         begin
           r := TSimpleRSS.Create (self);
//           with TSimpleRSS.Create (self) do
           with r do
           try
             r.LoadFromString(s1);
             for i := 0 to r.Items.Count-1 do
             begin
               RssItem := r.Items[i];
               slItems.Add(rssItem.Title);
               slUrls.Add(rssItem.Link);
             end;
           finally
             r.Free;
           end;
         end;
  finally
    Screen.Cursor := crDefault;
  end;

  S2 := slItems[0];
  if Pos('404', S2) > 0 Then       // Connect OK, HTTP 404 - object not found
      begin
        StatusBar.SimpleText := httpError + abMsg;
        Exit;
      end;

  with tvDirect.Items do
  begin
    for I := 0 to MaxItems do
    begin
      S1 := slItems.Values[sItem + IntToStr(I)];
      if S1 <> '' then
      begin
        rItem := Add(Nil, S1);
        rItem.ImageIndex := 0;
        for J := 0 to MaxSubItems do
        begin
          S2 := slItems.Values[sSubItem + IntToStr(I) + '-' + IntToStr(J)];
          if S2 <> '' then
          begin
            X := Pos('|', S2);
            if X = 0 then
              Continue;
            S3 := Trim(Copy(S2, X + 1, 128));
            S2 := Trim(Copy(S2, 1, X - 1));
            cItem := AddChild(rItem, S2);
            cItem.ImageIndex := GetImageIndex(S3);
            cItem.Data := Pointer(slURLs.Add(S3));
          end;
        end;
      end;
    end;
  end;
end;

procedure TRssViewerDialog.btnUpdateClick(Sender: TObject);
begin
  DoUpdate;
end;

procedure TRssViewerDialog.tvDirectClick(Sender: TObject);
var S : String;

begin
  S := GetSelectedURL;
  if S <> '' then
  begin
    SendMessage(CompHandle, WM_URLSelected, 0, 0);
    ShellExecute(Handle, 'open', PChar(S), nil, nil, SW_SHOW);
    tvDirect.Selected.Selected := False;
  end;
end;

constructor TRssViewerPanel.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  slURLs := TStringList.Create;
  slItems := TStringList.Create;
  ffeeds := TStringList.Create;
  Fhttp := TIdHTTp.Create(self);
  ReadOnly := true;
  OnClick := DoClick;
end;

destructor TRssViewerPanel.Destroy;
begin
  slURLs.Free;
  slItems.Free;
  ffeeds.Free;
  Fhttp.Free;
  Inherited Destroy;
end;

function TRssViewerPanel.GetURL(const Source : string;var Dest: string): Boolean;
var
  Resp: string;

begin
  try
    Dest := FHTTP.Get(Source);
    Result := true;//(UrlDownloadToFile(nil, PChar(source), PChar(Dest), 0, nil) = 0);
  except
    Result := False;
  end;
end;

function TRssViewerPanel.GetSelectedURL : String;
var
  I : Integer;

begin
  Result := '';
  if selected <> nil then
     if Selected.Level > 0 then
      begin
        I := Integer(Selected.Data);
        Result := slURLs[I];
      end;
end;

function TRssViewerPanel.GetImageIndex(URL : String) : Integer;
var
  I : Integer;
  S : String;

begin
  S := '';
  Result := 1;
  I := Length(URL);
  while (I > 1) and (URL[I] <> '.') do
  begin
    S := URL[I] + S;
    Dec(I);
  end;
  if S = 'zip' then
    Result := 2
  else
    if S = 'exe' then
      Result := 3;
end;

procedure TRssViewerPanel.DoUpdate;
var
  Error : Boolean;
  I, J, X      : Integer;
  S1,S2, S3   : String;
  rItem, cItem : TTreeNode;
  r : TSimpleRSS;
  RssItem : TRssItem;
  aUrl : string;

begin
  slItems.Clear;
  slURLs.Clear;
  Items.Clear;
  Screen.Cursor := crHourGlass;
  try
    for j := 0 to ffeeds.Count-1 do
    begin
      aUrl := ffeeds[j];
      Error := Not GetURL(aURL, S1);
      if Error then                    // Connection error
         begin
           Exit;
         end
       else
         begin
           r := TSimpleRSS.Create (self);
//           with TSimpleRSS.Create (self) do
           with r do
           try
             r.ClearXML;
             r.LoadFromString(s1);
             r.XMLFile.Active := true;
             r.GenerateComponent;
             slItems.Add(sItem+inttostr(j)+'='+r.Channel.Required.Desc);
             for i := 0 to r.Items.Count-1 do
             begin
               RssItem := r.Items[i];
               slItems.Add(sSubitem+inttostr(j)+'-'+IntToStr(i)+'='+DateToStr(rssitem.PubDate.DateTime)+' : '+ rssItem.Title+'|'+rssItem.Link);
               slUrls.Add(rssItem.Link);
             end;
           finally
             r.Free;
           end;
         end;
    end;
  finally
    Screen.Cursor := crDefault;
  end;

  S2 := slItems[0];
  if Pos('404', S2) > 0 Then       // Connect OK, HTTP 404 - object not found
      begin
        Exit;
      end;

  with Items do
  begin
    for I := 0 to MaxItems do
    begin
      S1 := slItems.Values[sItem + IntToStr(I)];
      if S1 <> '' then
      begin
        rItem := Add(Nil, S1);
        rItem.ImageIndex := 0;
        for J := 0 to MaxSubItems do
        begin
          S2 := slItems.Values[sSubItem + IntToStr(I) + '-' + IntToStr(J)];
          if S2 <> '' then
          begin
            X := Pos('|', S2);
            if X = 0 then
              Continue;
            S3 := Trim(Copy(S2, X + 1, 128));
            S2 := Trim(Copy(S2, 1, X - 1));
            cItem := AddChild(rItem, S2);
            cItem.ImageIndex := GetImageIndex(S3);
            cItem.Data := Pointer(slURLs.Add(S3));
          end;
        end;
      end;
    end;
  end;
end;


procedure TRssViewerPanel.Execute;
begin
  DoUpdate;
end;

procedure TRssViewerPanel.DoClick(sender : TObject);
var
  S : String;

begin
  S := GetSelectedURL;
  if S <> '' then
     begin
//       SendMessage(CompHandle, WM_URLSelected, 0, 0);
       SendMessage(Application.MainForm.Handle, WM_TODETFORM, WpShowBrowseInfo, longint(s));
//       ShellExecute(Handle, 'open', PChar(S), nil, nil, SW_SHOW);
       Selected.Selected := False;
     end;
end;



// TNetDirect ------------------------------------------------------------------

constructor TRssViewer.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  fHWnd := AllocateHWnd(CompWndProc);
  NetDialog := TRssViewerDialog.Create(Self);
  NetDialog.Visible := False;
end;

destructor TRssViewer.Destroy;
begin
  DeallocateHWnd(fHWnd);
  NetDialog.Free;
  Inherited Destroy;
end;

procedure TRssViewer.CompWndProc(var Message: TMessage);
begin
  Dispatch(Message);
end;

procedure TRssViewer.WMURLSelected(var Message: TMessage);
begin
  if Assigned(fOnURLSelected) then
    fOnURLSelected(Self, NetDialog.GetSelectedURL);
end;

function TRssViewer.GetTitle : String;
begin
  Result := NetDialog.Caption;
end;

procedure TRssViewer.SetTitle(S : String);
begin
  NetDialog.Caption := S;
end;

procedure TRssViewer.Execute;
begin
  with NetDialog do
  begin
    CompHandle := fHWnd;
    aURL := fURL;
    Visible := true;
  end;
end;

function TRssViewerPanel.GetProxyPassword: string;
begin
  result := FHTTP.ProxyParams.ProxyPassword;
end;

procedure TRssViewerPanel.SetProxyPort (value : integer);
begin
  FHTTP.ProxyParams.ProxyPort := value;
end;

function TRssViewerPanel.GetProxyPort: integer;
begin
  result := FHTTP.ProxyParams.ProxyPort;
end;

function TRssViewerPanel.GetProxyServer: string;
begin
  result := FHTTP.ProxyParams.ProxyServer;
end;

function TRssViewerPanel.GetProxyUsername: string;
begin
  result := FHTTP.ProxyParams.ProxyUsername;
end;

procedure TRssViewerPanel.setProxyPassword(const Value: string);
begin
  FHTTP.ProxyParams.ProxyPassword := value;
end;

procedure TRssViewerPanel.setProxyServer(const Value: string);
begin
  FHTTP.ProxyParams.ProxyServer := value;
end;

procedure TRssViewerPanel.setProxyUsername(const Value: string);
begin
  FHTTP.ProxyParams.ProxyUsername := value;
end;
(*
    FHTTP.ProxyParams.BasicAuthentication := fProxyAuthentification;
*)
procedure Register;
begin
  RegisterComponents('Standard', [TRssViewer,TRssViewerPanel]);
end;

function TRssViewerPanel.GetFeeds: TStrings;
begin
  Result := ffeeds
end;

procedure TRssViewerPanel.Setfeeds(const Value: TStrings);
begin
  Ffeeds.Assign(Value);
end;

end.
