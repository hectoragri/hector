unit URecepPublication;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, ToolWin, Grids, CtnGrids;

type
  TRecepPublication = class(TForm)
    ToolBar1: TToolBar;
    OkButton: TToolButton;
    CancelButton: TToolButton;
    ToolButton2: TToolButton;
    ToolButton8: TToolButton;
    ToolButton1: TToolButton;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    CtnStringGrid1: TCtnStringGrid;
    procedure OkButtonClick(Sender: TObject);
    procedure CancelButtonClick(Sender: TObject);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;


implementation

{$R *.DFM}

procedure TRecepPublication.OkButtonClick(Sender: TObject);
begin
  Close;
end;

procedure TRecepPublication.CancelButtonClick(Sender: TObject);
begin
   Close; //destruction par MAIN juste après
end;

end.
