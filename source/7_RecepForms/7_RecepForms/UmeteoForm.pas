unit UmeteoForm;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, ToolWin, Buttons, ExtCtrls, StdCtrls, DictiosCtrls, Spin, Db,
  HeCtn, CtnHecMet50Lib;

type
  TMeteoForm = class(TForm)
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    Panel1: TPanel;
    SpeedButton1: TSpeedButton;
    SpeedButton2: TSpeedButton;
    SaveDialog1: TSaveDialog;
    ListeAnneesGraphe: TListBox;
    Label1: TLabel;
    Label2: TLabel;
    SpinEdit1: TSpinEdit;
    Base: TLabel;
    RadioGroup1: TRadioGroup;
    Label3: TLabel;
    ListeAnnees: TListBox;
    ListBox5: TListBox;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    DateTimePicker1: TDateTimePicker;
    DateTimePicker2: TDateTimePicker;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    SpinEdit2: TSpinEdit;
    SpinEdit3: TSpinEdit;
    Bevel4: TBevel;
    DicListBox1: TDicListBox;
    ListBox1: TListBox;
    procedure SpeedButton2Click(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Déclarations privées}
  public
    { Déclarations publiques}
  end;


implementation

{$R *.DFM}
USES Umap,Umad;

procedure TMeteoForm.SpeedButton2Click(Sender: TObject);
begin
   IF SaveDialog1.Execute THEN
   BEGIN

   END;
end;

procedure TMeteoForm.SpeedButton1Click(Sender: TObject);
begin
  Close;
end;

procedure TMeteoForm.FormShow(Sender: TObject);
VAR
  i,j:INTEGER;
begin
  j:=StrTOInt(FormatDateTime('yyyy',Now));
  FOR i:=1989 TO J DO
  BEGIN
  ListeAnnees.ITEMS.Add(IntTOSTR(i));
  ListeAnneesGraphe.Items.Add(IntToStr(i));
  END;
end;

end.
