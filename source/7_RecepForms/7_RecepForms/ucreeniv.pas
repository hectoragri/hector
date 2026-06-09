unit ucreeniv;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UADETFORM, Db, Grids, dbgridsVert, dbGridVertPlus, HeCtn, CtnHecNiv50Lib,
  ComCtrls, ToolWin, DBCtrls, StdCtrls, Wizard, ExtCtrls, CtnHecTob50Lib,
  IniManager;

type
  TCreeNIV = class(TADetSimple)
    setniv: TCtnDataSet;
    sniv: TDataSource;
    gr: TDBControlGridVert;
    setnivIdentObj: TStringField;
    setnivIdObjFacteur: TWordField;
    setnivIdObjNiveau: TWordField;
    setnivIdRecord: TIntegerField;
    setnivCorresNiveau: TWordField;
    setnivTemoin: TBooleanField;
    setnivNom: TStringField;
    setnivUtile: TBooleanField;
    setnivUtileDon1: TIntegerField;
    setnivUtileDon2: TIntegerField;
    setnivUtileDon3: TIntegerField;
    setnivCodeNFacteur: TStringField;
    setnivRegroupe: TBooleanField;
    setnivIdTypeNiveau: TIntegerField;
    procedure FormShow(Sender: TObject);
    procedure OKClick(Sender: TObject);
    procedure NOClick(Sender: TObject);
    procedure grCloseUp(Sender: TObject; FieldName: String);
    procedure FormCreate(Sender: TObject);
  protected
    Procedure Loaded;OVerride;
  private
    { Déclarations privées}
  public
    { Déclarations publiques}
     Niv:TCustCtnHecNiv50;
    // Ess:TCtnDefEssai;
  end;


implementation

{$R *.DFM}

procedure TCreeNIV.FormShow(Sender: TObject);
begin
    OK.enabled:=True;
    No.enabled:=True;
end;

procedure TCreeNIV.OKClick(Sender: TObject);
begin
    ModalResult:=MrOK;
end;

procedure TCreeNIV.NOClick(Sender: TObject);
begin
  ModalResult:=MrCancel;
  //inherited;
end;

procedure TCreeNIV.grCloseUp(Sender: TObject; FieldName: String);
var
  Rec:string;
begin
  inherited;
(*
   IF (NIV._11_CodeNFacteur='') THEN EXIT;
    if Sender is TDBLookupComboBoxTOB then
     with Sender as TDBLookupComboBoxTOB do
     begin
        Rec := ListSource.Dataset.FieldByName('Nom').AsString;
        Niv.nom:=Rec;
     end;
*)
end;

procedure TCreeNIV.FormCreate(Sender: TObject);
begin
  //inherited;
   Niv:=TCustCtnHecNiv50.create(Self);
   SetNiv.CtnObject := Niv;
end;

procedure TCreeNIV.Loaded;
begin
   inherited;
   align:=AlNone;
   BorderStyle:=BsNone;
   BorderIcons:=[];
   Parent:=Nil;
   Position:=Podesigned;
end;

end.
