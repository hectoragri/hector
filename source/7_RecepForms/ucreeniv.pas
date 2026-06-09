{ 21/02/2005 14:50:15 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
unit uCreeNiv;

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
    setnivCorresNiveau: TWordField;
    setnivTemoin: TBooleanField;
    setnivNom: TStringField;
    setnivUtile: TBooleanField;
    setnivCodeNFacteur: TStringField;
    setnivRegroupe: TBooleanField;
    setnivIdTypeNiveau: TIntegerField;
    setnivIdEchantillon: TIntegerField;
    setnividtypecodeniveau: TIntegerField;
    procedure FormShow(Sender: TObject);
    procedure OKClick(Sender: TObject);
    procedure NOClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  protected
    procedure Loaded; override;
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
  IniManager.Open;
  OK.enabled:=True;
  No.enabled:=True;
end;

procedure TCreeNIV.OKClick(Sender: TObject);
begin
  ModalResult := MrOK;
end;

procedure TCreeNIV.NOClick(Sender: TObject);
begin
  ModalResult := MrCancel;
  //inherited;
end;

procedure TCreeNIV.FormCreate(Sender: TObject);
begin
  //inherited;
  Niv := TCustCtnHecNiv50.Create (Self);
  SetNiv.CtnObject := Niv;
end;

procedure TCreeNIV.Loaded;
begin
  inherited;
  Align := AlNone;
  BorderStyle := BsNone;
  BorderIcons := [];
  Parent := nil;
  Position := PoDesigned;
end;


end.
