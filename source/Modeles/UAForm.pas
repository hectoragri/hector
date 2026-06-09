{ 26/03/2018 20:16:56 (GMT+2:00) > [sysdba] checked in   }
unit UAFORM;

interface

uses
{$ifdef UseGnuGetText}
  JvGnuGetText,
{$endif}
  constantes,
  Windows, SysUtils, Classes, Controls, Forms, Menus, ComCtrls;


type
  TAformClass = class of TAform;
  TAForm = class(TForm)
    procedure FormCreate(Sender: TObject);
  protected
    procedure CreateParams (var Params:TCreateParams); override;
    procedure Loaded; override;
    function GetViewDescription: string; virtual;
    function GetViewMenu:TPopUpMenu; virtual;
    function GetViewToolBar:TToolBar; virtual;
  private
   { Déclarations privées }
    FasChild:Boolean;
    FTempParent:TWinControl;
  public
   { Déclarations publiques }
   constructor Create(AOwner:TComponent); overLoad; override;
   constructor Create(AOwner:TComponent;AParent:TWinControl); reintroduce; overLoad;
   function CanChange : boolean; virtual;
   property ViewDescription : string read GetViewDescription;
   property ViewMenu:TPopUpMenu read GetViewMenu;
   property ViewToolBar:TToolBar read GetViewToolBar;
  end;


implementation

{$R *.DFM}

constructor TAform.Create(AOwner: TComponent);
begin
  FasChild := false;
  inherited Create(AOwner);
//  FasChild := false;
end;

constructor TAform.Create(AOwner: TComponent; AParent: TWinControl);
begin
  FasChild := true;
  FTempParent := AParent;
  inherited Create(AOwner);
//  FasChild := true;
//  FTempParent := AParent;
end;

procedure TAform.CreateParams(var Params: TCreateParams);
begin
  inherited CreateParams(Params);
  if FasChild then
     Params.Style := Params.Style or WS_CHILD;
end;

function TAform.CanChange : boolean;
begin
  Result := true;
end;

function TAform.GetViewDescription: String;
begin
  Result := EmptyStr;
end;

function TAform.GetViewMenu: TPopUpMenu;
begin
  Result := nil;
end;

function TAform.GetViewToolBar: TToolBar;
begin
  result := nil;
end;

procedure TAform.Loaded;
begin
  inherited;
  if FAsChild then
     begin
       Visible := false;
       Align:=AlClient;
       BorderStyle := BsNone;
       BorderiCons := [];
       Parent := FTempParent;
       Position := PoDefault;
     end;
end;

procedure TAForm.FormCreate(Sender: TObject);
begin
{$ifdef UseGnuGetText}
  TranslateComponent(self);
{$endif}
end;

end.
