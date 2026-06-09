{ 23/10/2016 00:41:08 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 20/10/2016 23:52:59 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 20/10/2016 21:31:41 (GMT+2:00) > [escriou3] checked in   }
unit UdlgImportNASA;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UADLGFORM, IniManager, Vcl.ImgList,
  Vcl.ComCtrls, Vcl.ToolWin, Vcl.StdCtrls, Wizard, Vcl.ExtCtrls,
  DragDropListBox, DictiosCtrls;

type
  TdlgImportNASA = class(TADlgForm)
    lbLiaison: TListBox;
    lbDonneesNASA: TListBox;
    lbDonneesHector: TListBox;
    Label2: TLabel;
    dtDebut: TDateTimePicker;
    Label1: TLabel;
    dtFin: TDateTimePicker;
    procedure FormCreate(Sender: TObject);
    procedure lbDonneesHectorClick(Sender: TObject);
    procedure lbLiaisonKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;


implementation

uses
  IdDictios, Dictios;

{$R *.dfm}

procedure TdlgImportNASA.FormCreate(Sender: TObject);
begin
  inherited;
  lbDonneesNASA.Items.AddStrings (Dictionnaires.Dictionnaire (idDic[diDicTypeDonneesMeteoNASA],''));
  lbDonneesHector.Items.AddStrings (Dictionnaires.Dictionnaire (idDic[diDicTypeDonneesMeteo],'') );
end;

procedure TdlgImportNASA.lbDonneesHectorClick(Sender: TObject);
var
  S1,S2 : string;

begin
  inherited;
  if (LBDonneesNASA.ItemIndex > -1) and
     (LBDonneesHector.ItemIndex > -1) then
     begin
       with LBDonneesNASA do
       begin
         S1 := Items [ItemIndex];
         Items.Delete (ItemIndex);
       end;
       with LBDonneesHector do
       begin
         S2 := Items [ItemIndex];
         Items.Delete (ItemIndex);
       end;
       LBLiaison.Items.Add (S1+':'+S2);
     end
   else
  if (LBDonneesNASA.Items.Count =0) and
     (LBDonneesHector.ItemIndex > -1) then
     begin
       with LBDonneesHector do
       begin
         S2 := Items [ItemIndex];
         Items.Delete (ItemIndex);
       end;
       LBLiaison.Items.Add (S2+':'+S2);
     end;
end;

procedure TdlgImportNASA.lbLiaisonKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
var
  s,s1,s2 : string;

begin
  if (Key = VK_DELETE) and (LBLiaison.ItemIndex<> -1) then
     begin
       S := LBLiaison.Items [LBLiaison.ItemIndex];
       LBLiaison.Items.Delete (LBLiaison.ItemIndex);
       s1 := copy (s,1,pos(':',s)-1);
       LBDonneesNASA.items.Add(s1);
       s2 := copy (s,pos(':',s)+1,length(s));
       LBDonneesHector.items.Add(s2);
     end;
end;

end.
