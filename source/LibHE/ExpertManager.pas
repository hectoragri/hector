{ 15/11/2007 11:14:24 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
unit ExpertManager;

// Navigation  

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, ToolWin, StdCtrls, Buttons;

type
  TExpertManagerEvent=Procedure(Etape:Integer;AllowChange:Boolean) Of Object;
  TDefilement = Array of Integer;
  Tvalidations = Array of Boolean;

  TExpertManager = class(TComponent)
  private
    { Déclarations privées }
    FPageControl:TPageControl;
    FBtnSuite:TControl;
    FBtnPreced:TControl;
    FBtnOk:TControl;
    FBtnCancel:TControl;
    FDefilement:TList; //Pointeurs sur pages effectives du tabsheet
    FallowChange:Boolean;
    FcurrentPos:Integer; //situation ds la liste des pages selectionnées
    FOnLastPage : TNotifyEvent;
    FOnChange: TNotifyEvent;
    FOnChanging: TExpertManagerEvent;
    FOnNext:TNotifyEvent;
    FOnBack:TNotifyEvent;
    FOnBeforeNext:TNotifyEvent;
    FOnBeforeBack:TNotifyEvent;
  protected
    { Déclarations protégées }
    procedure Avance(sender:Tobject); virtual;
    procedure recule(Sender:TObject); virtual;
    function CanChange:Boolean;
    function getNombreEtapes:integer;
    procedure Btns; virtual;
    procedure SetBtnsuite(Value:TControl);
    procedure SetBtnPreced(Value:TControl);
    procedure setPageControl(Value:TPageControl);
    procedure Notification (AComponent : Tcomponent; Operation : TOperation); override;
    procedure AddDirectlytoList(PgIdx:Integer); //1 item
    procedure suppressDirectlyFromList(PgIdx:Integer); //1 Item
    procedure ClearList; //Ote tout mais ne met pas la liste à NIL
    procedure InitList;
    procedure Loaded; override;
  public
    { Déclarations publiques }
    procedure FirstPage;
    Procedure AddSelection(NumPages : array of integer);
    Procedure DeleteSelection(NumPages : array of integer);
    Procedure ClearSelection;
    Procedure SetDefilement(NumPages : array of integer);
    Procedure SetValidations( enabled : array Of Boolean);
//     Function  GetActiveTabsheetBtnNesteState(PageIndex : Integer) : boolean;
    Function  GetValidation(DefilementPageIndex : Integer) : boolean;
    Property Etape:Integer read FCurrentPos;
    Property NombreEtapes: Integer Read GetNombreEtapes;
    Constructor Create(Aowner:TComponent);Override;
    Destructor Destroy;Override;
  published
    { Déclarations publiées }
    Property BtnSuite:TControl Read FBtnSuite Write SetBtnSuite;
    Property BtnPreced:TControl Read FBtnPreced Write SetBtnPreced;
    Property BtnOk:TControl Read FBtnOk Write FBtnOk;
    Property BtnCancel:TControl Read FBtnCancel Write FBtnCancel;
    Property PageControl:TPageControl Read FpageControl Write SetPageControl;
    Property OnAfterNext:TNotifyevent Read FOnNext Write FOnNext;
    Property OnAfterback:TnotifyEvent Read FOnBack Write FonBack;
    Property OnChanging:TExpertManagerEvent Read FOnChanging Write FOnchanging;
    Property OnLastPage:TNotifyEvent Read FOnLastPage Write FOnLastPage;
    Property OnChange:TNotifyEvent Read FOnChange Write FOnChange;
    PROPERTY OnBeforeNext:TNotifyEvent Read FOnBeforeNext Write FonBeforeNext;
    Property OnBeforeBack:TNotifyEvent Read FOnBeforeBack Write FonBeforeBack;
  end;

procedure Register;

implementation

procedure Register;
begin
  RegisterComponents('Supplément', [TExpertManager]);
end;

{ TExpertManager }

constructor TExpertManager.Create(Aowner: TComponent);
begin
  inherited Create(AOwner);
  FDefilement := TList.Create;
  FCurrentPos := 0;
  FAllowChange := true;
 end;

destructor TExpertManager.Destroy;
begin
  Fdefilement.Free;
  Fdefilement := nil;
  FBtnSuite := nil;
  FBtnPreced := nil;
  FPageControl := nil;
  inherited Destroy;
end;

procedure TExpertManager.FirstPage;
begin
  FPageControl.ActivePage := TTabSheet(Fdefilement.Items[0]);
end;

procedure TExpertManager.Btns;
begin
  // Désactivation des boutons sur la première page
  // sur la dernière page
  if FPageControl.ActivePage = TTabSheet(Fdefilement.Items[FDefilement.count-1]) then
     begin
       btnSuite.enabled := false;
     end;
  if FPageControl.ActivePage = TTabSheet(Fdefilement.Items[0]) then
     begin
       btnPreced.Enabled := false;
     end;
end;

procedure TExpertManager.Avance(Sender:TObject);
begin
  if not CanChange then exit;
  if Assigned(FOnBeforeNext) then FOnBeforeNext(sender);
  if not Assigned (FDefilement) then exit;

  // Si cette page n'est pas la dernière
  // modif he 15/11/2007 < à la place de <=
  if (FCurrentPos < FDefilement.Count)  then
  begin
    // On passe à la page suivante
    Inc (FCurrentPos);
    FPageControl.ActivePage := TTabSheet(Fdefilement.items[FCurrentPos]);

    // Chargement Bouton suite par défaut
    if (btnSuite <> nil) then
      btnSuite.Enabled := GetValidation (FCurrentPos);

    // A Ajouter : Etat par def du bouton OK
    if (btnOk <> nil) then
      btnOk.Enabled := true;

    // A ajouter : Etat par def du bouton Précédent  
    if (BtnPreced <> nil) then
       BtnPreced.Enabled := true;

    // desactivation des boutons pour dernière / première page
    Btns;
  end;

{
// code de départ

  if not CanChange then exit;
  if Assigned(FOnBeforeNext) then FOnBeforeNext(sender);
  if not Assigned (FDefilement) then exit;
  Inc (FCurrentPos);
  BtnPreced.Enabled := true; //Btn de retour arrière
  if (FCurrentPos <= FDefilement.Count)  then
     begin
       inc (FCurrentPos);
       if btnOk <> nil then
          btnOk.Enabled := true;
       if btnSuite <> nil then
          btnSuite.Enabled := false;
       (Owner as TControl).Update;
     end;
   else
     begin
       FPageControl.ActivePage := TTabSheet(Fdefilement.items[FCurrentPos]);
       BtnSuite.enabled := boolean(FPageControl.ActivePage.tag);
     end;
}

  if assigned(FOnNext) then FOnNext(sender);
  if assigned(FOnChange) then FOnChange(Sender);
  // Dernière page
  if FCurrentPos = FDefilement.Count-1 then
     if Assigned(FOnlastPage) then FOnlastPage(Self);
end;

procedure TExpertManager.recule(Sender: TObject);
begin
  if not CanChange then exit;
  if not assigned(FDefilement) then exit;
  if Assigned (FOnBeforeBack) then FOnBeforeBack(sender);
  // Si l'on est pas sur la première page
  if (FCurrentPos <> 0)  then
     begin
       // On passe à la page précédente
       Dec(FCurrentPos);
       FPageControl.ActivePage := TTabSheet(Fdefilement.items[FCurrentPos]);
       // Affichage par def du bouton suite
       if (btnSuite <> nil) then
         btnSuite.Enabled := GetValidation (FCurrentPos);

       // Desactivation des Boutons pour première et dernière page
       Btns;
     end;
  If assigned(FOnBack) then FOnBack(sender);
  If assigned(FOnChange) Then FOnChange(Sender);
end;

procedure TExpertManager.SetBtnPreced(Value: TControl);
begin
  IF Value = FbtnSuite then FbtnSuite:=NIL;
  FBtnPreced:=Value;
  IF (Fbtnpreced is TspeedButton) then
    (FbtnPreced as TspeedButton).OnClick:=Recule;
  IF (Fbtnpreced is TToolButton) then
     (FbtnPreced as TToolButton).OnClick:=Recule;
  IF (Fbtnpreced is TButton) then
   (FbtnPreced as TButton).OnClick:=Recule;
end;

procedure TExpertManager.SetBtnsuite(Value: TControl);
begin
  if Value = FbtnPreced then FbtnPreced := nil;
  FbtnSuite:=Value;
  if (FbtnSuite is TspeedButton) then
     (FbtnSuite as TspeedButton).OnClick:=Avance;
  if (FbtnSuite is TToolButton) then
    (FbtnSuite as TToolButton).OnClick:=Avance;
  if (FbtnSuite is TButton) then
     (FbtnSuite as TButton).OnClick:=Avance;
end;

procedure TExpertManager.SetDefilement (NumPages: array of integer);
var
  i,NumPage:Integer;  //NumPage=Numéro donc commence à 1

begin
  if not Assigned(FpageControl) then Exit;
  if not assigned(FDefilement) then
     Fdefilement:=Tlist.create
   else
     FDefilement.clear;
  for i:=Low(NumPages) to high(NumPages) Do
  begin
    NumPage:=NumPages[i];//NumPage=NUMERO de page : commence donc à 1
    if (NumPage>0) and (NumPage<=FPageControl.pagecount) then
        Fdefilement.Add(pointer(FPageControl.pages[NumPage-1]));
  end;
  //pour valid autom btn Suite : voir SetValidations
  FPageControl.Activepage := FPageControl.pages[NumPages[0]-1]; //Se met au départ
  FCurrentPos := 0;//Ini
  BtnPreced.enabled := false;
end;

procedure TExpertManager.setPageControl(Value: TPageControl);
begin
  if FPageControl = Value then exit;
  FPageControl := Value;
  InitList;
end;

procedure TExpertManager.SetValidations (enabled:array of Boolean);
var
 i:Integer;

begin
  if not Assigned(Fdefilement) then exit;
  if sizeof (Enabled)=0 then exit; //Présence option facultative validation suite
//  for i := Low(Enabled) TO High(Enabled)-1 Do
  for i := Low(Enabled) TO High(Enabled) Do
  begin
//    if (i < Fdefilement.count) then
       TTabSheet(FDefilement[i]).Tag := integer(Enabled[i]);
  end;
  if Assigned (Fdefilement) and Assigned(BtnSuite) then
     BtnSuite.enabled := TTabSheet(FDefilement[0]).Tag = 1;
  BtnSuite.refresh;
end;

Function  TExpertManager.GetValidation(DefilementPageIndex : Integer) : boolean;
begin
  if not Assigned(Fdefilement) then exit;
  // Page index : Index de la page dans les pages chargées
  Result := TTabSheet(Fdefilement.items[DefilementPageIndex]).Tag = 1
end;

function TExpertManager.CanChange: Boolean;
var
  Aux:Integer;

begin
  Result := True;
  if Assigned(FOnChanging) then
     begin
       Aux := FCurrentPos;
       FOnChanging(Aux, Result);
     end;
end;


function TExpertManager.getNombreEtapes: integer;
begin
  Result:=0;
  if (Assigned(FPageControl) and Assigned(Fdefilement)) then
     Result:=Fdefilement.Count-1;
end;

procedure TExpertManager.Notification (AComponent : Tcomponent; Operation : TOperation);
begin //Ccerne le retrait d'éléments
  inherited Notification (AComponent,Operation);
  if Operation = opRemove then
     begin
       if AComponent = FBtnSuite then FBtnSuite := nil;
       if Acomponent=FBtnPreced then
          FBtnPreced := nil;
       if AComponent=FPageControl then FPageControl:=nil;
     end;
end;

//Attention ces 2 procs. n'effacent pas la liste au début
procedure TExpertManager.AddDirectlyToList(PgIdx:Integer);
begin
  if not Assigned(FDefilement) then
     Fdefilement := Tlist.Create;
  FDefilement.Add (pointer(FPageControl.pages[PgIdx]));
end;

procedure TExpertManager.ClearList;
begin
  if Assigned(Fdefilement) then FDefilement.clear;
end;

procedure TExpertManager.suppressDirectlyFromList(pgIdx:Integer);
var
 i,j:integer;
 ptr:Pointer;

begin
  if not assigned(FDefilement) then exit;
  if Fdefilement.count = 0 then Exit;
  Ptr := pointer(FPageControl.pages[PgIdx]);
  i:=0;
  repeat
    inc(i);
  until ((i=FDefilement.Count) Or (Ptr=FDefilement.Items[i-1]));
  if i > 0 then
     FDefilement.Delete(i-1);
end;

procedure TExpertManager.AddSelection (NumPages: array of integer);
var
 i,numpage:integer;

begin
  if not Assigned(FpageControl) then exit;
  if not Assigned(FDefilement) then
     Fdefilement := Tlist.create;
  for i:=Low(NumPages) to high(NumPages) Do
  begin
    AddDirectlyToList(NumPages[i]);
  end;
end;

procedure TExpertManager.ClearSelection;
begin
  ClearList;
end;

procedure TExpertManager.DeleteSelection (NumPages: array of integer);
var
  i:integer;

begin
  if not Assigned(FDefilement) then exit;
  if Fdefilement.count=0 then exit;
  for i := Low(NumPages) to high(NumPages) do
  begin
    SuppressDirectlyFromList(NumPages[i]);
  end;
end;

procedure TExpertManager.InitList;
var
  i : integer;

begin
  if Assigned(Fdefilement) then FDefilement.clear;
  if not Assigned (FPageControl) then exit;
  for i := 0 to FPageControl.PageCount -1 do
  begin
    AddDirectlyToList(i);
  end;
end;

procedure TExpertManager.Loaded;
begin
  inherited Loaded;
  InitList;
end;

end.
