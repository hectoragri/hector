{ 08/07/2015 22:55:00 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.63.46)  }
{ 07/01/2004 18:39:07 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in   }
{ 07/01/2004 15:55:20 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in   }
unit QRForm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, QuickRpt, QRCtrls, ExtCtrls, IniManager, QRExport;

type
  TQRform = class(TForm)
    QR: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRSysData2: TQRSysData;
    PageFooterBand2: TQRBand;
    QRSysData1: TQRSysData;
    QRLabel9: TQRLabel;
    IniManager: TIniManager;
    Timer1: TTimer;
    QRCSVFilter1: TQRCSVFilter;
    QRTextFilter1: TQRTextFilter;
    procedure QRLabel1Print(sender: TObject; var Value: String);
    procedure FormShow(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
    procedure Prepare; virtual;
    procedure Preview;
  end;

implementation

{$R *.dfm}
uses
  CtnConsts,CtnDbTools;

procedure TQRform.QRLabel1Print(sender: TObject; var Value: String);
begin
  value:=FormatDateTime('dd/mm/yyyy',Now);
end;

procedure TQRform.Timer1Timer(Sender: TObject);
var
   pStru : WINDOWPLACEMENT;

begin
  if not assigned(self.QR.QRPrinter) then exit;

  timer1.enabled := false; // we've finished with the timer.

  TForm(self.QR.QRPrinter.Client.parent).WindowState := wsNormal;
  self.QR.QRPrinter.Client.parent.width := self.width;
  self.QR.QRPrinter.Client.parent.height := self.height;
  self.QR.QRPrinter.Client.parent.top := self.top;
  self.QR.QRPrinter.Client.parent.left := self.Left;
  self.QR.Previewwidth := self.width;
  self.QR.Previewheight := self.height;


(*
     // How to do it with API calls. This way is smoother.
     // set the Window position structure
     pstru.length := sizeof( WINDOWPLACEMENT);// mandatory
     pstru.showCmd := SW_RESTORE; // could be SW_SHOWMAXIMIZED etc.
     pstru.flags := WPF_SETMINPOSITION;
     // set the rect in screen pixels for a move/resize
     pstru.rcNormalPosition := self.BoundsRect; // rect( 100, 100, 850, 700 );
     SetWindowPlacement( self.QR.QRPrinter.Client.parent.Handle, @pstru );
*)

end;

procedure TQRform.Preview;
begin
  timer1.enabled := false;
  Prepare;
  timer1.Interval := 300; // millisecs
  timer1.enabled := true;
  Qr.Preview;
end;

procedure TQRform.FormCreate(Sender: TObject);
begin
  IniManager.NomSection := self.Name;
  IniManager.InitOwnerForm;
end;

procedure TQRform.FormDestroy(Sender: TObject);
begin
  IniManager.SaveOwnerForm;
  IniManager.Close;
end;

procedure TQRform.FormShow(Sender: TObject);
begin
  IniManager.Open;

end;

procedure TQRform.Prepare;
begin
end;

end.
