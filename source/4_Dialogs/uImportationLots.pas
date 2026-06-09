{ 17/05/2004 14:27:31 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in   }
unit uImportationLots;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, UADLGFORM, IniManager, ImgList, ComCtrls, ToolWin, StdCtrls,
  Wizard, ExtCtrls, Grids, CtnGrids;

type
  TImportationLots = class(TADlgForm)
    grLots: TCtnStringGrid;
    procedure OKClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure grLotsGetEditText(Sender: TObject; ACol, ARow: Integer;
      var Value: String);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;


implementation

{$R *.dfm}
uses
  ULots;
  
procedure TImportationLots.OKClick(Sender: TObject);
var
  i : integer;
  l : TStringList;
  s : string;

begin
  inherited;
  l := TStringList.Create;
  try
    for i := 1 to grLots.RowCount-1 do
    begin
      s := grlots.Cells[0,i]+';'+grlots.Cells[1,i]+';'+grlots.Cells[2,i]+';'+grlots.Cells[3,i]+';'+
           grlots.Cells[4,i]+';'+grlots.Cells[5,i]+';'+grlots.Cells[6,i]+';';
      if trim(s) <> '' then
         l.Add(s);
    end;
    with TFormLots.Create (self) do
    try
      ImporteLots (l,'');
    finally
      Free;
    end;
  finally
    l.Free;
  end;

end;

procedure TImportationLots.FormShow(Sender: TObject);
begin
  inherited;
  grLots.Cells[0,0] := 'Délégation';
  grLots.Cells[1,0] := 'No ticket';
  grLots.Cells[2,0] := 'Date';
  grLots.Cells[3,0] := 'Lieux achat';
  grLots.Cells[4,0] := 'Variété';
  grLots.Cells[5,0] := 'Numéro lot';
  grLots.Cells[6,0] := 'Traitement';
end;

procedure TImportationLots.grLotsGetEditText(Sender: TObject; ACol,
  ARow: Integer; var Value: String);
begin
  inherited;
  with TInplaceEdit (GrLots.InplaceEditor) do
  begin
    Text := grLots.Cells[ACol,ARow];
  end;
end;

end.
