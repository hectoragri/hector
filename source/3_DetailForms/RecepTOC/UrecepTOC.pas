unit UrecepTOC;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, ToolWin, ExtCtrls, Db, HeCtn, Grids,UMESSAGES,
  dbgridsVert, dbGridVertPlus, DBGrids, dbGridPlus,CtnHecIoc50Lib,
  ImgList, ObjetsBlocDefEssai, CtnHeceti50Lib, Buttons, DictiosCtrls,
  StdCtrls, DBCtrls, HistoryCombo, CheckLst, CtnCheckListBox, Ctngrids,
  Wizard,DBOutils,Dictios,IdDictios,
  DBTables,  CtnHecNiv50Lib, CtnHecFac50Lib,
  CtnHecCar50Lib,  CtnHecOrd50Lib, CtnHecDis50Lib,
  Spin,UMAP,  CtnHecToc50Lib, Mask, CtnDbCtrls;

type

  TAspect=(Maxi,Mini,FacNiv);

  TRecepTOC = class(TForm)
    Panel1: TPanel;
    BarRequetes: TToolBar;
    OK: TToolButton;
    NO: TToolButton;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    TabSheet3: TTabSheet;
    Panel2: TPanel;
    Panel3: TPanel;
    Panel4: TPanel;
    SetCAR: TCtnDataSet;
    SCAR: TDataSource;
    Panel5: TPanel;
    TVPRO: TTreeView;
    Splitter1: TSplitter;
    QuatreBoutons: TPanel;
    Splitter2: TSplitter;
    Fact: TPageControl;
    Dispositif: TTabSheet;
    ChoixRepet: TTabSheet;
    Facteurs: TTabSheet;
    Etiquettes: TTabSheet;
    SetFAC: TCtnDataSet;
    SETI: TDataSource;
    SetETI: TCtnDataSet;
    RadioGroup1: TRadioGroup;
    DBHistoryComboBox1: TDBHistoryComboBox;
    Label1: TLabel;
    ListeInfosSouhaitees: TListBox;
    Panel6: TPanel;
    LocalisationSouhaitee: TDicComboBox;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    ListeInfosDisponibles: TDicListBox;
    Panel7: TPanel;
    GrIPR: TDBControlGrid;
    Panel8: TPanel;
    ToolBar5: TToolBar;
    Plus: TToolButton;
    Moins: TToolButton;
    TabSheet4: TTabSheet;
    TabSheet5: TTabSheet;
    Panel9: TPanel;
    GrETI: TDBControlGridVert;
    ETI: TCtnHECETI50;
    Panel10: TPanel;
    Label5: TLabel;
    Label6: TLabel;
    GrFAC: TDBControlGridVert;
    PcDispositif: TTabControl;
    Gr_1: TCtnStringGrid;
    Panel11: TPanel;
    Label8: TLabel;
    SFAC: TDataSource;
    SetNIV: TCtnDataSet;
    Sniv: TDataSource;
    SetFACIdentObj: TStringField;
    SetFACIdObj: TWordField;
    SetFACIdRecord: TIntegerField;
    SetFACIdTypeFacteur: TIntegerField;
    SetFACTypeStat: TWordField;
    SetFACNom: TStringField;
    SetFACNbNiveau: TWordField;
    SetFACNbTemoin: TWordField;
    SetFACAfficheCodeNFacteur: TBooleanField;
    SetNIVIdentObj: TStringField;
    SetNIVIdObjFacteur: TWordField;
    SetNIVIdObjNiveau: TWordField;
    SetNIVIdRecord: TIntegerField;
    SetNIVCorresNiveau: TWordField;
    SetNIVTemoin: TBooleanField;
    SetNIVNom: TStringField;
    SetNIVUtile: TBooleanField;
    SetNIVUtileDon1: TIntegerField;
    SetNIVUtileDon2: TIntegerField;
    SetNIVUtileDon3: TIntegerField;
    SetNIVCodeNFacteur: TStringField;
    SetNIVRegroupe: TBooleanField;
    SetNIVIdTypeNiveau: TIntegerField;
    Panel12: TPanel;
    BitBtn1: TBitBtn;
    Label9: TLabel;
    GrTOC: TDBControlGridVert;
    Wizard1: TWizard;
    Indic: TLabel;
    Wizard2: TWizard;
    Label7: TLabel;
    Wizard3: TWizard;
    LabelMaster: TLabel;
    Panel13: TPanel;
    Wizard4: TWizard;
    ToolBar1: TToolBar;
    SkNiv: TToolButton;
    Label13: TLabel;
    Panel15: TPanel;
    ToolBar3: TToolBar;
    NO_ETI: TToolButton;
    OK_ETI: TToolButton;
    Print_ETI: TToolButton;
    Label14: TLabel;
    Panel16: TPanel;
    ToolBar4: TToolBar;
    ToolButton16: TToolButton;
    ToolButton17: TToolButton;
    ToolButton18: TToolButton;
    ToolButton19: TToolButton;
    ToolButton20: TToolButton;
    ToolButton21: TToolButton;
    NumParc: TLabel;
    Label15: TLabel;
    DBText1: TDBText;
    DBText2: TDBText;
    DBText3: TDBText;
    PanelMilieu: TPanel;
    Splitter3: TSplitter;
    SpeedButton2: TSpeedButton;
    SpeedButton1: TSpeedButton;
    ESS: TCtnDefEssai;
    Provisoire: TDBControlGridVert;
    grrep: TCtnCheckListBox;
    GrCAR: TDBControlGridVert;
    SetCARNbLigsEssai: TWordField;
    SetCARNbColsEssai: TWordField;
    SetCARNbRepEssai: TWordField;
    SetCARNbFactsControle: TWordField;
    SetCARNbFactsReel: TWordField;
    SetCARIdDispositif: TIntegerField;
    SetCARTirageDispositif: TBooleanField;
    Splitter4: TSplitter;
    GrNIV: TDBControlGrid;
    MIOC: TMasterCtnHECIOC50;
    IOC: TCtnHECIOC50;
    ListeIOC: TCtnObjectList;
    Panel17: TPanel;
    ToolBar2: TToolBar;
    ToolButton7: TToolButton;
    TbCree: TToolButton;
    Label10: TLabel;
    Panel18: TPanel;
    Panel14: TPanel;
    Label12: TLabel;
    PanelIPR: TPanel;
    Splitter5: TSplitter;
    IprOK: TToolButton;
    IprNO: TToolButton;
    ToolButton1: TToolButton;
    Panel19: TPanel;
    Wizard5: TWizard;
    AutorisePermutation: TCheckBox;
    ToolBar6: TToolBar;
    PermuteBtn: TToolButton;
    tirageBtn: TToolButton;
    ToolButton2: TToolButton;
    procedure Panel2Resize(Sender: TObject);
    procedure FormShow(Sender: TObject);
    private
       FFormat:Integer;
       FAspect:Taspect;
       
       OldActivePage:Integer;
       OldCAR:TCustCtnHecCAR50;
       OldFAC:TCustCtnHecFAC50; //Ancienne val d'un facteur
    public
  end;

 implementation

{$R *.DFM}
USES CtnSysTools,UmaD,ucreeniv;



procedure TRecepTOC.Panel2Resize(Sender: TObject);
begin
  ListeInfosDisponibles.Width:=ROUND(Panel2.width/2);
  Label4.Left:=ListeInfosDisponibles.left;
end;

procedure TRecepTOC.FormShow(Sender: TObject);
begin
  //branche accès contrôles blocDef
  SetCAR.CtnObject:=ESS.Description;
  SetFac.CtnObject:=ESS.Description.listeFACteurs;
  SetNiv.CtnObject:=ESS.Description.ListeFacteurs.ListeNiveaux;
  setCar.active:=TRUE;
  SetFAC.Active:=TRUE;
  SetNiv.Active:=TRUE;
  //crée obj annexes
  OldCAR:=TCustCtnHecCAR50.Create(Self);
  OldFAC:=TCustCtnHecFAC50.Create(Self);
  //init. var. globales
  PageControl1.activePage:=PageControl1.pages[0];
  FFormat:=4;{?}
  OldActivePage:=0;


  IF IdMaster='IPR' THEN EXIT; //ReadOnly géré par l'appelant
  IF (self.Parent is Tpanel) THEN LectureSeule:=TRUE ELSE
  LectureSeule:=FALSE; //Modif si pseudo-modale
end;

end.
