unit UfrmPlanchePhoto;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Buttons, Grids, PlanchePhoto;

type
  TNavigPlanchePhoto = class(TFrame)
    PlanchePhoto: TDBPlanchePhoto;
    btnPrior: TSpeedButton;
    btnNext: TSpeedButton;
    procedure FrameResize(Sender: TObject);
  private
    { Déclarations privées }
    procedure SetColCount (value : integer);
    function GetColCount : integer;
    function GetCol: integer;
    procedure SetCol(const Value: integer);
  public
    { Déclarations publiques }
    property ColCount : integer read GetColCount write SetColCount;
    property Col : integer read GetCol write SetCol;
  end;

implementation

{$R *.dfm}

procedure TNavigPlanchePhoto.FrameResize(Sender: TObject);
begin
  btnPrior.Left := 0;
  BtnPrior.Top := 0;
  BtnPrior.Height := self.Height;
  BtnNext.Width := 25;
  BtnNext.Top := 0;
  BtnNext.Width := 25;
  btnNext.Left := self.Width-btnNext.Width;;
  BtnNext.Height := self.Height;
  PlanchePhoto.left := 25;
  PlanchePhoto.Top := 0;
  PlanchePhoto.Height := self.Height;
  PlanchePhoto.Width := self.Width-50;
end;

function TNavigPlanchePhoto.GetCol: integer;
begin
  Result := PlanchePhoto.Col;
end;

function TNavigPlanchePhoto.GetColCount: integer;
begin
  Result := PlanchePhoto.ColCount;
end;

procedure TNavigPlanchePhoto.SetCol(const Value: integer);
begin
  PlanchePhoto.Col := value;
end;

procedure TNavigPlanchePhoto.SetColCount(value: integer);
begin
  PlanchePhoto.ColCount := value;
end;

end.
