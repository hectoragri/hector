unit Usplash;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  jpeg, ExtCtrls, StdCtrls, Gauges;

type
  TSplash = class(TForm)
    Panel1: TPanel;
    Label1: TLabel;
    Image1: TImage;
    procedure FormShow(Sender: TObject);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;

var
  Splash: TSplash;

implementation

{$R *.DFM}

procedure TSplash.FormShow(Sender: TObject);
begin
   Image1.Visible:=TRUE;
   Image1.Repaint;
   Image1.Update;
   application.processMessages;
end;

end.
