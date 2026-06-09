{ 02/12/2003 14:04:56 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit udlgCopyFiles;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ComCtrls, ExtCtrls;

type
  TdlgFilesCopy = class(TForm)
    PanelFond: TPanel;
    lblFileName: TLabel;
    Animate: TAnimate;
    btnStop: TButton;
    Jauge: TProgressBar;
    procedure btnStopClick(Sender: TObject);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
    Stop : boolean;
  end;


implementation

{$R *.dfm}

procedure TdlgFilesCopy.btnStopClick(Sender: TObject);
begin
  stop := true;
end;

end.
