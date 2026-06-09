{ 03/05/2018 18:01:52 (GMT+2:00) > [herve.escriou] checked in   }
{ 02/12/2016 19:44:16 (GMT+1:00) > [escriou3] checked in \\(Checked out to 10.188.171.236)  }
{ 29/01/2014 22:49:21 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
unit UExpertDIC;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, UAEXPERT, IniManager, ComCtrls, Buttons, ToolWin, Wizard, ExtCtrls,
  Vcl.StdCtrls;

type
  TExpertDIC = class(TAexpert)
    TSImportItems: TTabSheet;
    Memo: TMemo;
    pnImportItems: TPanel;
    rgImport: TRadioGroup;
    procedure MemoChange(Sender: TObject);
    procedure btn_okClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure rgImportClick(Sender: TObject);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
    IdDictionnaire : integer;
    lcid : integer;
    IdCulture : integer;
  end;


implementation

{$R *.dfm}

uses
  uMadDic;

procedure TExpertDIC.btn_okClick(Sender: TObject);
begin
  inherited;
  case rgImport.itemIndex of
   0 : MadDic.ImporterSynonymes (lcid,idCulture);
   1 : MadDic.ImporterItems (IdDictionnaire,lcid,IdCulture,Memo.Lines);
  end;
end;

procedure TExpertDIC.FormShow(Sender: TObject);
begin
  inherited;
  pnImportItems.Caption := 'Ajoute les éléments dans le dictionnaire';
end;

procedure TExpertDIC.MemoChange(Sender: TObject);
begin
  inherited;
  if (Memo.Lines.Count > 0) then
     Btn_OK.Enabled := true
   else
     Btn_OK.Enabled := false;

end;

procedure TExpertDIC.rgImportClick(Sender: TObject);
begin
  inherited;
  btn_Neste.Enabled := RGImport.ItemIndex=1;
  btn_ok.Enabled := RGImport.ItemIndex=0;
end;

end.
