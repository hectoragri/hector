unit UFormMES;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UADETFORM, ComCtrls, ToolWin, DBCtrls, StdCtrls, Wizard, ExtCtrls, Db,
  HeCtn, CtnHecMes50Lib, WPDefs, WpWinCtr, WPRich,UMessages,
  CtnHecEte50Lib, CtnHecMet50Lib, DBDateTime, Spin, DictiosCtrls;

type
  TFormMET = class(TADetSimple)
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    ChoixRapport: TRadioGroup;
    Panel3: TPanel;
    Splitter3: TSplitter;
    Splitter4: TSplitter;
    Panel4: TPanel;
    Label4: TLabel;
    DicListBox1: TDicListBox;
    Panel5: TPanel;
    Label5: TLabel;
    ListeAnnees: TListBox;
    Panel6: TPanel;
    Label6: TLabel;
    ListBox5: TListBox;
    Panel9: TPanel;
    Label9: TLabel;
    Label10: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    SpinEdit2: TSpinEdit;
    SpinEdit3: TSpinEdit;
    DBDateTimePicker1: TDBDateTimePicker;
    DBDateTimePicker2: TDBDateTimePicker;
    TabSheet2: TTabSheet;
    Base: TLabel;
    SpinEdit1: TSpinEdit;
    Panel2: TPanel;
    Splitter1: TSplitter;
    Splitter2: TSplitter;
    RadioGroup1: TRadioGroup;
    Panel7: TPanel;
    Label2: TLabel;
    ListBox1: TListBox;
    Panel8: TPanel;
    Label3: TLabel;
    ListBox2: TListBox;
    SaveDialog1: TSaveDialog;
    MET: TCtnHECMET50;
    setMet: TCtnDataSet;
    SMet: TDataSource;
    CtnList: TCtnObjectList;
    ETE: TCtnHECETE50;
    SetETE: TCtnDataSet;
    SETE: TDataSource;
    OpenDialog1: TOpenDialog;
    SaveDialog2: TSaveDialog;
    Label1: TLabel;
    procedure ChoixRapportClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
  Protected
     PROCEDURE WmStoreInfo(var Msg:TMessage);Message
       WM_STOREINFO;
  private
    { Déclarations privées}
  public
    { Déclarations publiques}
  end;



implementation

{$R *.DFM}
 USES UMAP,informations;

{ TFormMES }

procedure TFormMET.WmStoreInfo(var Msg: TMessage);
begin
   MES.Store;// (?)
end;

procedure TFormMET.ChoixRapportClick(Sender: TObject);
begin
  inherited;
   With Ete DO
   Begin
   RapportJour:=False;
   rapportDecade:=False;
   RapportMois:=False;
   RapportCumul:=False;
  Case ChoixRapport.ItemIndex OF
    0:RapportJour:=true;
    1:RapportDecade:=True;
    2:RapportMois:=True;
    3:RapportCumul:=True;
   End;
   End;
end;

procedure TFormMET.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
     LectureSeule:=TRUE;
end;

procedure TFormMET.FormShow(Sender: TObject);
begin
  inherited;
   Indic.Caption:=' '+Caption; //Tître
   ToolButton2.Enabled:=True;  //Copier tjours actif
   VoirTexte.Enabled:=True; //Crayontexte tj actif
   IF Parent=Nil THEN
   LectureSeule:=FALSE ELSE LectureSeule:=TRUE;
   Update;
   Indic.Left:=Commandes.left+Commandes.Width+3;
   DBtext1.Left:=Indic.Left+Indic.Width+3; //position
end;

end.
