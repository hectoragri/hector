unit UExpTOBChoixDON;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UAEXPERT, ComCtrls, CtnTreeView, StdCtrls, Buttons, ToolWin, Wizard,
  ExtCtrls, JPSplitr,ObjetsEssaiLib, IniManager;

type
  TExpTobChoixDON = class(TAexpert)
    Panel6: TPanel;
    ChoixDonnee: TCtnTreeView;
    ListBoxChoix: TListBox;
    JPSplitter1: TJPSplitter;
    Inclure: TBitBtn;
    BitBtn1: TBitBtn;
    LabelChoixDonnee: TLabel;
    procedure ChoixDonneeClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure InclureClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btn_okClick(Sender: TObject);
  private
    { Déclarations privées }
    Function textTodataNum(txt:string):Integer;
    function DataNumtoText(Num:integer):string;
    Procedure InternalDefinedataNum;
    Procedure Initialise;
    procedure AjoutealaListe(St: String);
    procedure AjouteNumAlaListe(Num: Integer);
    procedure FillNavetteFromTextList(TL: Tstrings);
    procedure FillTextListFromNavette(Navette: Tlist);

  public
    { Déclarations publiques }
    FNavette:TList;
  end;

 
implementation

{$R *.DFM}
  USES UMAD;


procedure TExpTobChoixDON.ChoixDonneeClick(Sender: TObject);
begin
  inherited;
  InternalDefinedataNum;
end;

procedure TExpTobChoixDON.Initialise;
var
  i:Integer;
begin
  With ChoixDonnee DO
  Begin
    For i:=0 To ChoixDonnee.Items.Count-1 DO
       ChoixDonnee.Items[i].data:=Pointer(i);
  End;
//  Application.ProcessMessages;
  Update;
  Mad.CreeTreeViewChoixDonnee(ChoixDonnee,TRUE);
end;


procedure TExpTobChoixDON.InternalDefinedataNum;
Const
  CL_ABSENTE=-999;
var
   FNumeroDonnee:Longint;
begin
  FNumeroDonnee:=0;
  IF choixDonnee.selected.count<>0 then
  Begin
    ChoixDonnee.Selected.Expand(False);//non recurse
    LabelChoixDonnee.Caption:='Aucun choix';
    Inclure.Enabled:=False; //ne peut rien faire donc
  End
  Else
  Begin
     FNumeroDonnee := choixDonnee.Selected.selectedIndex; //écrit comme ça dans recepdon

     If ((FNumeroDonnee<>0) and (FNumeroDonnee<>CL_ABSENTE)) then
     Begin
      LabelChoixDonnee.Caption:='Donnée : '+intToStr(FNumeroDonnee)+' '+choixDonnee.Selected.text;
      IF ListBoxChoix.Items.IndexOf(choixDonnee.Selected.text)<>-1 Then
        Inclure.Enabled:=False
        Else
        Begin
           Inclure.Enabled:=True; //si on veut, on peut ajouter
           Inclure.Tag:=FNumeroDonnee;
        end;
     End;
  end;
end;

{Met un item s'il ne s'y trouve pas déjà}
Procedure TExpTOBChoixDON.AjoutealaListe(St:String);
Begin
   IF ListBoxChoix.Items.IndexOf(st)=-1 Then
   ListBoxChoix.Items.add(st);
End;
{Depuis un numéro on rajoute un item}
Procedure TExpTOBChoixDON.AjouteNumAlaListe(Num:Integer);
var
  st:string;
begin
   St:=DataNumToText(Integer(Fnavette.Items[Num]));
   AjouteAlaListe(St);
end;

Procedure TExpTobChoixDON.FillNavetteFromTextList(TL:Tstrings);
var
 i,k:integer;
 st:string;
Begin
  If Tl.Count<>0 then
  For i:=0 TO TL.Count-1 DO
  Begin
    St:=Tl.Strings[i];
    k:=TextTodataNum(St);
    Fnavette.Add(pointer(k));
  End;
End;
Procedure TExpTobChoixDON.FillTextListFromNavette(Navette:Tlist);  //généralt navette=FNavette
var
 i:integer;
 st:string;
Begin
  If Navette.Count<>0 then
  For i:=0 TO Fnavette.Count-1 DO
  Begin
    St:=DataNumToText(Integer(navette.Items[i]));
    AjouteAlaListe(St);
  End;
END;
procedure TExpTobChoixDON.FormShow(Sender: TObject);
var
  i:Integer;
  st:string;
begin
  inherited;
  Initialise; //met le treeView
  ListBoxChoix.Sorted:=FALSE;//Si on trie, la navette n'est plus synchrone pour delete
  ListBoxChoix.clear;
  FillTextListFromNavette(Fnavette);  //Met les items existants
  bitBtn1.Enabled:=(ListboxChoix.Items.Count<>0);
  Btn_OK.Enabled:=(ListboxChoix.Items.Count<>0);
end;

procedure TExpTobChoixDON.InclureClick(Sender: TObject);
var
  st:String;
  k:Integer;
begin
            (*
        DonRecolteRacine,DonRecolteRacineDecolletee,

        DonRecolteRichesse,DonRecolteTechnRichesse,
           *)

  inherited;
  K:=ChoixDonnee.Selected.SelectedIndex;
  IF TypeDonnee(K) in [DonRecolteRacine,DonRecolteRacineDecolletee] Then
  Begin
     k:=Ord(DonRecolteRacine);
     St:=DataNumtoText(k);
     AjoutealaListe(St);  //Exclut toute double entrée de toutes façons
     K:=Ord(DonRecolteRacineDecolletee);
     St:=DataNumtoText(k);
     AjoutealaListe(St);  //Exclut toute double entrée de toutes façons
  End;
  IF TypeDonnee(K) in [DonRecolteRichesse,DonRecolteTechnRichesse] Then
  Begin
     k:=Ord(DonRecolteRichesse);
     St:=DataNumtoText(k);
     AjoutealaListe(St);  //Exclut toute double entrée de toutes façons
     K:=Ord(DonRecolteTechnRichesse);
     St:=DataNumtoText(k);
     AjoutealaListe(St);  //Exclut toute double entrée de toutes façons
  End;
  st:=ChoixDonnee.Selected.Text;
  AjoutealaListe(St);  //Exclut toute double entrée de toutes façons
  Btn_OK.Enabled:=(ListboxChoix.Items.Count<>0);
  BitBtn1.Enabled:=(ListboxChoix.Items.Count<>0);
  Inclure.enabled:=False;
end;

procedure TExpTobChoixDON.BitBtn1Click(Sender: TObject);
var
 s:Word;
begin
  inherited;
  if ListBoxChoix.items.Count<1 then exit;
  While ListBoxChoix.ItemIndex>=0 Do
  Begin
    S:=ListBoxChoix.ItemIndex;
    //FNavette.Delete(s); Obsolete
    ListBoxChoix.Items.Delete(s);
  end;
  Btn_OK.Enabled:=(ListboxChoix.Items.Count<>0);
  BitBtn1.Enabled:=(ListboxChoix.Items.Count<>0);
end;

procedure TExpTobChoixDON.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (ssctrl in shift) then
     case UpCase(chr(Key)) Of
      'I':InclureClick(Inclure);
      'R':BitBtn1Click(BitBtn1);
      'S':Begin
           If ListBoxChoix.Items.count<>0 then
           Begin
              ActiveControl:=ListBoxChoix;
              ListboxChoix.setFocus;
              ListBoxChoix.ItemIndex:=0;

           end;
        end;
     end;
end;

function TExpTobChoixDON.DataNumtoText(Num: integer): string;
var
  i:integer;
begin
   result:='';
   For i:=0 TO ChoixDonnee.Items.count-1 DO
   IF choixDonnee.Items[i].selectedIndex=Num then
   begin
     Result:=choixDonnee.Items[i].Text;
     exit;
   end;
end;

function TExpTobChoixDON.textTodataNum(txt: string): Integer;
var
  i:integer;
begin
   result:=-1;
   For i:=0 TO ChoixDonnee.Items.count-1 DO
   IF choixDonnee.Items[i].Text=Txt then
   begin
     Result:=choixDonnee.Items[i].SelectedIndex;
     exit;
   end;
end;

procedure TExpTobChoixDON.btn_okClick(Sender: TObject);
begin
  inherited;
  //on est d'accord pour adopter la nouvelle liste
   Fnavette.Clear;  //enlève tous les vieux items éventuels
   Self.FillNavetteFromTextList(ListBoxChoix.Items);
  //DataNumToText(Integer(navette.Items[i]));
end;

end.
