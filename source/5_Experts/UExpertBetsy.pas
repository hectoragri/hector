unit UExpertBetsy;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, UAEXPERT, IniManager, ComCtrls, Buttons, ToolWin, Wizard,
  ExtCtrls, StdCtrls, 
  FIBDatabase, 
//  FIBTables,
  DB, FIBDataSet; 

type
  TExpertBetsy = class(TAexpert)
    GroupBox1: TGroupBox;
    Button1: TButton;
    edtDose: TEdit;
    edtIdunite: TEdit;
    edtIdproduit: TEdit;
    FIBDataSet1: TFIBDataSet;
    HectorBaseConnected: TFIBDatabase;
    FIBTransaction1: TFIBTransaction;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label6: TLabel;
    edtNouvelleDose: TEdit;
    Label7: TLabel;
    Button2: TButton;
    edtNouveauProduit: TEdit;
    edtNouvelleunite: TEdit;
    Label5: TLabel;
    Label8: TLabel;
    Button3: TButton;
    procedure Button1Click(Sender: TObject);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;


implementation

uses
//  UQrBetsyDoseProduit,
  uMadDesh;

{$R *.dfm}

procedure TExpertBetsy.Button1Click(Sender: TObject);
begin
  inherited;
 // désactivé ... à activer que quand besoin !

 //  Correction de dose des melanges de Betsy :
 // Maddesh.ChangerDoseBetsy(FIBDataset1, edtIdproduit.Text, edtIdunite.Text, edtDose.text, StrToInt(edtNouvelleunite.text));
 Maddesh.ChangerDoseProduitBetsy(FIBDataset1, edtIdproduit.Text, edtIdunite.Text, edtDose.text, strtoint(edtNouveauProduit.Text), strtoint(edtNouvelleunite.Text), StrToFloat(edtNouvelleDose.Text));


end;

end.
