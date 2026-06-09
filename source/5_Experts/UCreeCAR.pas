unit UCreeCAR;
//FENETRE ANNULEE
interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UADETFORM, Db, HeCtn, CtnHecCar50Lib, Grids, dbgridsVert, dbGridVertPlus,
  ComCtrls, ToolWin, DBCtrls, StdCtrls, Wizard, ExtCtrls,
  ObjetsBlocDefEssai, CtnHecFac50Lib, CtnHecBib50Lib,
  Mask, Buttons,Umessages;

type
  TCreeCAR = class(TADetSimple)
    GrCAR: TDBControlGridVert;
    Panel1: TPanel;
    Label1: TLabel;
    DBLookupComboBox1: TDBLookupComboBox;
    Setcar: TCtnDataSet;
    Scar: TDataSource;
    AuxCAR: TCtnHECCAR50;
    Permute: TCheckBox;
    procedure FormShow(Sender: TObject);
    procedure OKClick(Sender: TObject);
    procedure DBLookupComboBox1CloseUp(Sender: TObject);
    procedure NOClick(Sender: TObject);
    procedure CopieCARClick(Sender: TObject);
    procedure GrCARCloseUp(Sender: TObject; FieldName: String);
    procedure GrCARRowExit(Sender: TObject);
  private
    { Déclarations privées}
    OldCAR:TCustCtnHecCAR50;
    OldFAC:TCustCtnHecFAC50;
    Creation:Boolean;  //Si TRUE on CREE si FALSE on modifie
    Function confirme(St:string):Boolean; //question O/N
    Procedure RecopieCAR;
    PROCEDURE RecopieFACNIV;
    Function CARChanged:BOOLEAN;
  public
    { Déclarations publiques}
     CAR:TcustCtnHecCAR50;
     ESS:TctnDefEssai;
     DT:TDatasource;
  end;



implementation

{$R *.DFM}
Uses UMAD,CtnSysTools;


Function TCreeCAR.CarChanged:BOOLEAN;
Begin
  Result:=true;
  With ess.description DO
  Begin
    IF ((Oldcar.Lignes=lignes) and
    (Oldcar.Colonnes=Colonnes) And
    (OldCAR.facteursControles=FacteursControles) AND
    (OldCar.repetitions=repetitions)) Then result:=FALSE;
   End;
end;

function Tcreecar.confirme(St: string): Boolean;
begin
 If MessageDlg(st,MtConfirmation,[MbYes,MbNO],0)<>MrYes
 then result:=false else result:=true;
end;

procedure TCreeCAR.FormShow(Sender: TObject);
begin
  inherited;
  MAD.LookBIB.Active:=TRUE;
  Mad.LOOKCAR.Active:=TRUE; //tables de consultation
  Car:=TCustCtnHecCAR50.Create(self);  //objt annexe pour recevoir contenu à copier

  IF setCar.active=False then  SetCar.active:=True;
  
  GrCar.Datasource := DT;
  IF Ess.DispositifExiste(false)=False then
  Begin
     indic.Caption:=' Créer Dispositif '+ESS.IdentObj;
     Creation:=True;
     Ess.Modified;
     GrCAR.readOnly:=FALSE;
   end  Else
   Begin
     indic.Caption:=' Modifier Dispositif '+ESS.IdentObj;
     Creation:=False;
     Panel1.visible:=FALSE;
  end;
  OldCar:=TCustCtnHecCAR50.create(self); //Objets annexes pour comparaison
  OldCar.copyContentFrom(ESS.description); //Copie le contenu de car au départ
  OldFAC:=TcustCtnHecFAC50.Create(Self);//0 affecter +tard selon facteur à traiter
  If creation=false Then
  GrCAR.readOnly:=FALSE;
end;

procedure TCreeCAR.OKClick(Sender: TObject);
var
   fc:byte;
begin
  //639
  Tag:=1;
  ess.modified:=True;
  Ess.StoreAll;
  inherited;//close;
end;

procedure TCreeCAR.DBLookupComboBox1CloseUp(Sender: TObject);
begin
 IF AuxCAR.dataSet.locate('IdentObj',DBlookUpCombobox1.Text,[])=FALSE then
  Begin
   Showmessage('Copie impossible : L''essai-source '+DblookUpComboBox1.text+' est sans dispositif défini.');
   CAR.ClearContent;
  End ELSE
  BEGIN //on sait que dispositif-source existe
    Ess.recopieDispositif(DblookUpComboBox1.Text,Permute.checked);
    Ess.Description.refresh;
    NO.Enabled:=TRUE;
  END;
end;


procedure TCreeCAR.RecopieCAR;
begin
    AuxCAR.LOAD; //IdentObj obtenu du lookUpCbBox
    Car.CopyContentFrom(AuxCAR);
    IF (Creation=False) Then //Modifier : On vérifie les dimensions
    With CAR do
    Begin
      If (lignes*colonnes=0) OR
       (ess.Description.Colonnes<>Colonnes) OR
        (Ess.description.lignes<>Lignes) Then
        BEGIN
            messageDlg('Copie impossible de '+car.identobj+' à '+ess.IdentObj+' : Nombre de parcelles différent d''un essai à l''autre!',
            Mtinformation,[mbOK],0);
            Car.ClearContent;
            EXIT;
       End;
      if (repetitions=0) OR
        (Ess.description.repetitions<>Repetitions) Then
        Begin
            messageDlg('Copie impossible de '+car.identobj+' à '+ess.IdentObj+' : Nombre de répétitions différent d''un essai à l''autre!',
            Mtinformation,[mbOK],0);
            Car.ClearContent;
            EXIT;
        END;
        If ((FacteursControles=0) Or
        (ess.description.facteursControles<>FacteursControles)) AND
        (Ess.description.FacteursControles<>0) Then
        Begin
        messageDlg('Copie impossible de '+car.identobj+' à '+ess.IdentObj+' : Nombre de facteurs différent d''un essai à l''autre!',
        Mtinformation,[mbOK],0);
        Car.ClearContent;
        EXIT;
        end;
    End; {with CAR}
    ESS.modified:=True;
    ESS.Description.CopyParametresFrom(CAR);//Direct si on crée le dispositif
    ess.STORE; //Copie faite juste pour CAR
    DT.dataSet.refresh;
    DT.enabled:=FALSE;
    DT.enabled:=True;
    GrCAR.refresh;
 end;


procedure TCreeCAR.NOClick(Sender: TObject);
begin
    tag:=0;
    inherited;
    ModalResult:=MrCancel;
    IF carChanged=false THEN  exit;
end;

procedure TCreeCAR.RecopieFACNIV; //Recopie les facteurs ET le dispositif d''un essai dans un autre
VAR
  S:TCtndefEssai;
  Ilig,JCol,Kfact:Integer;
begin
   {Vérifie existence du disp. source}
  // IF AuxCAR.dataSet.locate('IdentObj',DBlookUpCombobox1.Text,[])=FALSE then
  IF mad.LookCAR.locate('IdentObj',DBlookUpCombobox1.Text,[])=FALSE then
  Begin
   Showmessage('Copie impossible : L''essai choisi '+
   DblookUpComboBox1.text+' est sans dispositif défini.');
   CAR.ClearContent;
  End ELSE
  Begin
     S:=TctnDefEssai.create(self);
     S.IdentObj:=AuxCAR.IdentObj;//
     S.LOAD; //charge CAR
     S.LOADALL;//Charge facNiv
     IF ESS.Cloture=True THen
     Begin
        showMessage('Essai clôturé, changements interdits.');
        S.free;
        S:=NIL;
        exit;
     End;

     IF ess.DispositifExiste(false)=FALSE then
     BEGIN
       IF MessageDlg('L''essai-cible n''est pas décrit. Entrer les Paramètres de l''essai-source ?',MtConfirmation,
       [MbYes,MbNo],0)<>MrYes then
                                    Begin
                                         S.free;
                                         S:=NIL;
                                         exit;
                                    end;
       RecopieCAR; //copie les paramètres {Pas fini}
       Ess.Alloue;
     End;
     //Copie des facteurs et des niveaux

     WITH Ess.description Do
     Begin
        If ((FacteursControles=0) Or
        (ess.description.facteursControles<>FacteursControles)) AND
        (Ess.description.FacteursControles<>0) Then
        Begin
        messageDlg('Copie impossible de '+car.identobj+' à '+ess.IdentObj+' : Nombre de facteurs différent d''un essai à l''autre!',
        Mtinformation,[mbOK],0);
        Car.ClearContent;
        EXIT;
        end;

        For KFact:=1 To FacteursReels do
        begin
           IF ((NombreNiveauxFacteur[KFact]=0) or
           (NombreNiveauxFacteur[KFact]=S.Description.NombreNiveauxFacteur[Kfact]))
           Then
           Begin
             IF (S.description.NombreNiveauxFacteur[Kfact]=0) then
                                                 Begin
                                                   ShowMessage('Niveaux de facteur '+IntTostr(kfact)+' non définis.');
                                                   Exit;
                                                 End;
             If Ess.description.facteurs[Kfact]=NIL then
                                     Begin
                                        ess.Alloue;
                                        ess.Description.InitListeFacteur;
                                     end;
             Facteurs[KFACT].CopyContentFrom(S.Description.Facteurs[Kfact]);//ne convient pas
             ListeFacteurs.modified:=True;
             With Facteurs[KFACT] DO
             begin
                Modified:=true;
                Nombreniveau:=S.description.NombreNiveauxFacteur[KFACT];
                ListeNiveaux.Modified:=True;
             end;
           End
           ELSE  //cas essai existant et incompatible
             begin
              messageDlg('Copie impossible de '+car.identobj+
             ' à '+ess.IdentObj+
             ' : Nombre de Niveaux de facteurs différent d''un essai à l''autre!',
              Mtinformation,[mbOK],0);
              Car.ClearContent;
              S.free;
              S:=NIL;
              EXIT;
            end;//2e else
        end;//For
     end;//With ess.Description
     //copie dispositif
     WITH ESS.description do
     Begin
        If (lignes*colonnes=0) OR
       (S.Description.Colonnes<>Colonnes) OR
       (S.description.lignes<>Lignes) Then
        BEGIN
            messageDlg('Copie impossible de '+S.identobj+' à '+Ess.IdentObj+
            ' : Nombre de parcelles différent d''un essai à l''autre!',
            Mtinformation,[mbOK],0);
            S.free;
            s:=NIL;
            EXIT;
        End;
       //Recopie les niveaux de facteurs
         Ess.TableauEssai.CopyFacteursFrom(S.TableauEssai);

          With ess.Description do
          Begin
             Ess.Alloue; //if allocated interne
             FOR Kfact:=1 To FacteursControles do
             Ess.AllocationElementDispositif(kfact);
             Ess.Description.DispositionNiveauFacteur.modified:=True;
             //Initialise fact d''interaction
             For Kfact:=1 To ESS.NombreFacteursReels do
              if (Ess.description.typeFacteur[KFACT]=1) then
                begin
                   Ess.InitDispNiveauFacteur(Kfact);
                end;
          end;
       end;
       ess.RecopieDispositif(S.identObj,permute.Checked);
       ess.STORE;  //sauveDescription
      // Ess.StoreAll;//Plante
       s.free;
       s:=Nil;
   end; //Fin du 1er Else:La source existe
end;


procedure TCreeCAR.CopieCARClick(Sender: TObject);
begin
  inherited;
   IF AuxCAR.dataSet.locate('IdentObj',DBlookUpCombobox1.Text,[])=FALSE then
   Begin
      Showmessage('Copie impossible : L''essai-source '+
      DblookUpComboBox1.text+' est sans dispositif défini.');
      CAR.ClearContent;
   End ELSE
  RecopieCAR;
  grcar.datasource.dataset.refresh;
  grCAR.refresh;
end;
 

procedure TCreeCAR.GrCARCloseUp(Sender: TObject; FieldName: String);
begin
  inherited;
  no.Enabled:=Ok.Enabled;
end;

procedure TCreeCAR.GrCARRowExit(Sender: TObject);
Var
 b:boolean;
begin
    inherited; //Message à la fenêtre appelante
    b:=CarChanged;  //qui a la procedure de mise à jour
    if b=True then
    SendMessage(Application.mainform.Handle,WM_TODETFORM,11,0);//mise à jour
end;

end.
