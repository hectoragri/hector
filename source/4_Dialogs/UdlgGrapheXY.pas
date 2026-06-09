unit UdlgGrapheXY;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UADLGFORM, ComCtrls, ToolWin, StdCtrls, Wizard, ExtCtrls,UMadTob,ctnHecTOB_VARPUBLib,
  Buttons, ImgList, IniManager;

type
  TdlgGrapheXY = class(TADlgForm)
    edLibelle: TEdit;
    Label1: TLabel;
    edGroupe: TComboBox;
    Label2: TLabel;
    edAxeX: TComboBox;
    Label3: TLabel;
    edAxeY: TComboBox;
    Label4: TLabel;
    ChkInverseX: TCheckBox;
    chkInverseY: TCheckBox;
    MinAxeX: TEdit;
    MaxAxeX: TEdit;
    MinAxeY: TEdit;
    MaxAxeY: TEdit;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Edtitre: TEdit;
    ColorDialog: TColorDialog;
    btnColor: TBitBtn;
    btnColorMarge: TBitBtn;
    CouleurFond: TPanel;
    CouleurMarge: TPanel;
    Label8: TLabel;
    EdNom: TEdit;
    ChkPublic: TCheckBox;
    procedure FormShow(Sender: TObject);
    procedure edGroupeChange(Sender: TObject);
    procedure btnColorClick(Sender: TObject);
    procedure btnColorMargeClick(Sender: TObject);
    procedure edAxeXChange(Sender: TObject);
    procedure edAxeYChange(Sender: TObject);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
    MadTobLocal :TMADTOB;
    ObjGra : TCustCtnHECTOB_GRAPUB;
  end;


implementation

{$R *.DFM}

uses
  ctnHecTOBGROUPEPUBLib,ctnHecTOB_DONPUBLib;

procedure TdlgGrapheXY.FormShow(Sender: TObject);
var
  i : integer;
  ObjGroupe : TCustCtnHecTOBGroupePub;
  ObjDon : TCustCtnHECTOB_DONPUB;
  ObjDonD : TCustCtnHECTOB_DONPUB;

begin
  inherited;
  edGroupe.Items.Clear;
  edAxeX.Items.Clear;
  edAxeY.Items.Clear;
  for i := 0 to MadTOB.MTOBGROUPE.CountElement -1 do
  begin
    ObjGroupe := MAdTOB.MTOBGROUPE.ObjectItems[i] as TCustCtnHecTOBGroupePub;
    edGroupe.Items.AddObject (ObjGroupe.NOM,ObjGroupe);
  end;

  edLibelle.Text := ObjGra.Libelle;
  edNom.text := ObjGra.Nom;
  edTitre.text := ObjGra.Titre;
  chkPublic.Checked := ObjGra.publicInternet;
  edGroupe.ItemIndex := MadTOB.MTOBGROUPE.GetIndexObjectItemFromIdRecord(ObjGra.IDRecordGroupeDon);

  if edGroupe.ItemIndex >= 0 then
     begin
       ObjGroupe := MAdTOB.MTOBGROUPE.ObjectItems[edGroupe.ItemIndex] as TCustCtnHecTOBGroupePub;

       for i := 0 to ObjGroupe.CtnObjectNodes[0].CountElement -1 do
       begin
         ObjDon := ObjGroupe.CtnObjectNodes[0].ObjectItems[i] as TCustCtnHECTOB_DONPUB;
//         if ObjDon.RADAR then
            begin
              edAxeX.Items.AddObject (ObjDon.LIBELLE,ObjDon);
              edAxeY.Items.AddObject (ObjDon.LIBELLE,ObjDon);
            end;
       end;

       ObjDon := ObjGroupe.CtnObjectNodes[0].CtnDetail as TCustCtnHECTOB_DONPUB;

       ObjDonD := ObjDon.GetObjectDetailFromIdRecord (ObjGra.IDRecordDonX) as TCustCtnHECTOB_DONPUB;
       if ObjDonD <> nil then
          edAxeX.ItemIndex := edAxeX.Items.IndexOf(ObjDonD.LIBELLE);

       ObjDonD := ObjDon.GetObjectDetailFromIdRecord (ObjGra.IDRecordDonY) as TCustCtnHECTOB_DONPUB;
       if ObjDonD <> nil then
          edAxeY.ItemIndex := edAxeY.Items.IndexOf(ObjDonD.LIBELLE);
     end;

  chkInverseX.Checked := ObjGra.InverseX;
  chkInverseY.Checked := ObjGra.InverseY;
  MaxAxeX.text := FloatToStr(ObjGra.MaxAxeX);
  MaxAxeY.text := FloatToStr(ObjGra.MaxAxeY);
  MinAxeX.text := FloatToStr(ObjGra.MinAxeX);
  MinAxeY.text := FloatToStr(ObjGra.MinAxeY);
  if ObjGra.CouleurFond <> 0 then
     CouleurFond.Color := ObjGra.CouleurFond;
  if ObjGra.CouleurMarge <> 0 then
     CouleurMarge.Color := ObjGra.CouleurMarge;
end;

procedure TdlgGrapheXY.edGroupeChange(Sender: TObject);
var
  i : integer;
  ObjGroupe : TCustCtnHecTOBGroupePub;
  ObjDon : TCustCtnHECTOB_DONPUB;
  ObjDonD : TCustCtnHECTOB_DONPUB;

begin
  inherited;
  edAxeX.Items.Clear;
  edAxeY.Items.Clear;
  ObjGroupe := edGroupe.Items.Objects[edGroupe.ItemIndex] as TCustCtnHecTOBGroupePub;
  for i := 0 to ObjGroupe.CtnObjectNodes[0].CountElement -1 do
  begin
    ObjDon := ObjGroupe.CtnObjectNodes[0].ObjectItems[i] as TCustCtnHECTOB_DONPUB;
//    if ObjDon.RADAR then
       begin
         edAxeX.Items.AddObject (ObjDon.LIBELLE,ObjDon);
         edAxeY.Items.AddObject (ObjDon.LIBELLE,ObjDon);
       end;
  end;

  ObjDon := ObjGroupe.CtnObjectNodes[0].CtnDetail as TCustCtnHECTOB_DONPUB;

  ObjDonD := ObjDon.GetObjectDetailFromIdRecord (ObjGra.IDRecordDonX) as TCustCtnHECTOB_DONPUB;
  if ObjDonD <> nil then
     edAxeX.ItemIndex := edAxeX.Items.IndexOf(ObjDonD.LIBELLE);

  ObjDonD := ObjDon.GetObjectDetailFromIdRecord (ObjGra.IDRecordDonY) as TCustCtnHECTOB_DONPUB;
  if ObjDonD <> nil then
     edAxeY.ItemIndex := edAxeY.Items.IndexOf(ObjDonD.LIBELLE);
end;

procedure TdlgGrapheXY.btnColorClick(Sender: TObject);
begin
  inherited;
  with TColorDialog.Create (self) do
  try
    ColorDialog.Color := CouleurFond.Color;
    ColorDialog.CustomColors.Add ('ColorA='+IntToHex(color,4));
    if Execute then
       CouleurFond.Color := ColorDialog.Color;
  finally
    Free;
  end;
end;

procedure TdlgGrapheXY.btnColorMargeClick(Sender: TObject);
begin
  inherited;
  with TColorDialog.Create (self) do
  try
    ColorDialog.Color := CouleurMarge.Color;
    ColorDialog.CustomColors.Add ('ColorA='+IntToHex(color,4));
    if Execute then
       CouleurMarge.Color := ColorDialog.Color;
  finally
    Free;
  end;
end;

procedure TdlgGrapheXY.edAxeXChange(Sender: TObject);
var
  ObjDon : TCustCtnHECTOB_DONPUB;

begin
  inherited;
  ObjDon := edAxeX.Items.Objects[edAxeX.ItemIndex] as TCustCtnHECTOB_DONPUB;
  MinAxeX.Text := FloatToStr(ObjDon.VALEURMin);
  MaxAxeX.Text := FloatToStr(ObjDon.VALEURMax);
end;

procedure TdlgGrapheXY.edAxeYChange(Sender: TObject);
var
  ObjDon : TCustCtnHECTOB_DONPUB;

begin
  inherited;
  ObjDon := edAxeY.Items.Objects[edAxeY.ItemIndex] as TCustCtnHECTOB_DONPUB;
  MinAxeY.Text := FloatToStr(ObjDon.VALEURMin);
  MaxAxeY.Text := FloatToStr(ObjDon.VALEURMax);
end;

end.
