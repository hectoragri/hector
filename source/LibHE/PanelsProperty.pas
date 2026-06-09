unit PanelsProperty;

interface

uses
  SysUtils, Windows, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, IniManager;

type
  TListePanelsProperty = class(TForm)
    Button1: TButton;
    Button2: TButton;
    Button3: TButton;
    ListBox1: TListBox;
    IniManager1: TIniManager;
    procedure FormShow(Sender: TObject);
  public
    Fiche : TForm;
  end;

var
  ListePanelsProperty: TListePanelsProperty;

implementation

{$R *.DFM}

procedure TListePanelsProperty.FormShow(Sender: TObject);
var
  i : integer;
  C : TComponent;

begin
  for i := 0 to Fiche.ComponentCount-1 do
  begin
    C := Fiche.Components [i];
    if  C is TPanel then
         ListBox1.Items.AddObject (C.Name,C);
  end;
end;

end.
