{ 23/09/2015 21:52:25 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.62.34)  }
{ 20/02/2013 20:26:44 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 13/08/2010 22:14:32 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 30/08/2005 11:24:17 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 17/02/2005 18:01:11 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 16/02/2005 17:32:05 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 28/01/2005 14:58:25 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 28/01/2005 10:38:04 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
unit UDetLOTS;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UADETFORM, Db,DBGrids,
  JvDBControls,UMessages,
  dbGridPlus, DBCtrls, JPSplitr, Grids,
  dbgridsVert, dbGridVertPlus, ComCtrls, IniManager, ToolWin, StdCtrls,
  Wizard, ExtCtrls,PageControlEx, JvExDBGrids, JvDBGrid;

type
  TdetLOTS = class(TADetSimple)
    PC: TPageControlEx;
    TSLots: TTabSheet;
    Gr: TDBControlGridVert;
    JPSplitter1: TJPSplitter;
    Panel1: TPanel;
    Gr2: TDBControlGrid;
    ToolBar1: TToolBar;
    ToolButton4: TToolButton;
    TSExperimentation: TTabSheet;
    grEssai: TDBControlGrid;
    btnEtiquette: TToolButton;
    NAVIG: TDBNavigator;
    procedure OKClick(Sender: TObject);
    procedure NAVIGBeforeAction(Sender: TObject; Button: TNavigateBtn);
    procedure ToolButton4MouseDown(Sender: TObject; Button: TMouseButton;  Shift: TShiftState; X, Y: Integer);
    procedure Gr2CloseUp(Sender: TObject; FieldName: String);
    procedure PCChange(Sender: TObject);
    procedure PCChanging(Sender: TObject; var AllowChange: Boolean);
    procedure btnEtiquetteClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  protected
    function GetModified : boolean; override;
    function getCanModify : boolean; override;
  private
    { Déclarations privées }
    procedure WmTodetForm (var msg:TMessage); message WM_TODETFORM;
  public
    { Déclarations publiques }
  end;


implementation

uses
  CtnHecPro50Lib,UMadLogin,UMADTOB,Constantes,
  HeCtn,wpToolsInterface,
{$ifdef usewptools}
  WPrteDefs,
{$endif}
  UExpertEtiquette,UEditeur,UMAP,DictiosCtrls,Dictios,IdDictios,
  CtnHecLot50Lib;

{$R *.DFM}

procedure TdetLOTS.WmTodetForm (var msg:TMessage);
begin
  inherited;

  case msg.WParam of
    WpUpdateNodeLOT :
      begin
//        Skriv.Enabled := msg.LParam<>0;
       Skriv.Enabled :=MADTOB.BLOTS.RecordCount <> 0;
       Skriv.Visible :=MADTOB.BLOTS.RecordCount <> 0;
      end;
  end;
end;


procedure TdetLOTS.OKClick(Sender: TObject);
begin
  inherited;
  MADTOB.setLOT.TransferToDataSet(MADTOB.BLOTS);
  MADTOB.LOT.Store;
end;

procedure TdetLOTS.NAVIGBeforeAction(Sender: TObject;  Button: TNavigateBtn);
begin
  inherited;
  Gr2.EndEdit;
  case Button of
    nbInsert :
      begin
        try
          Gr2.UnselectAll;
          TDBNavigator(sender).Datasource.Dataset.Append;
        except
        end;
        Abort;
      end;
  end;
end;

procedure TdetLOTS.ToolButton4MouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  inherited;
  MAP.ObjTemp := MADTOB.PRO;
end;

procedure TdetLOTS.Gr2CloseUp(Sender: TObject; FieldName: String);
begin
  inherited;
  if UpperCase(FieldName)='IDPRODUIT' then
     FillIdUnite (Sender,MADTOB.setPRO);
end;

procedure TdetLOTS.PCChange(Sender: TObject);
begin
  inherited;
  if PC.ActivePage = tsExperimentation then
     begin
       if not MadTOB.LotBIB.Active then
          MadTOB.LOTBIB.Open;
     end
   else  
  if PC.ActivePage = tsLots then
     begin
       if MadTOB.LotBIB.Active then
          MadTOB.LOTBIB.Close;
     end
end;

procedure TdetLOTS.PCChanging(Sender: TObject; var AllowChange: Boolean);
begin
  inherited;
  if PC.ActivePage = tsLots then
     begin
       if MADTOB.BLOTS.RecordCount = 0 then
          AllowChange := false;
     end;
end;

function TdetLOTS.GetModified : boolean;
begin
  Result := MADTob.LOT.OneModified;
end;

procedure TdetLOTS.FormCreate(Sender: TObject);
begin
  inherited;
   MADTOB.LOTBIB.DataSource := MADTOB.SLOT;
end;

function TDetLOTS.getCanModify: Boolean;
begin
  Result := MadLogin.Param.IsAdministrateur;
end;

procedure TdetLOTS.btnEtiquetteClick(Sender: TObject);
var
  Editeur : TEditeur;
  j,i : integer;
  s1,s2,s3,s4,s5 : string;
  NumImage : integer;
  obj : TCustomCtnObject;
{$ifdef UseWpTools}
  TableAff  : TAfficheur;
{$endif}

begin
  inherited;
  with TExpertEtiquette.create (self) do
  try
    Caption := Caption + ' pour '+MadTOB.TOB.NOM;
//    edtUnite.ItemID := MadTPR.TPR.IDUNITEUSAGE;
    if ShowModal = mrOk then
       begin
         Editeur := TEditeur (SendMessage (Application.MainForm.Handle,wm_SHOWEditeur,0,longint (Caption)));
{$ifdef UseWpTools}
         TableAff := TAfficheur.Create (self);
         try
           with TableAff,Dictionnaires,MadTOB do
           begin
             s1 := 'lot :'+LOT.Annee+' - '+Sem.NumeroLot+' - '+Lot.LIEU;
             S2 := tob.AttributeByName ('IdObtenteur').AsDictioItem;
             if (tob.idObtenteur <> tob.idDistributeur) and (tob.idDistributeur <> 0) then
                s2 := s2+' - '+Tob.AttributeByName ('idDistributeur').AsDictioItem;

             S2 := s2+crlf+tob.AttributeByName ('IdSpecification').AsDictioItem;
             s3 := '';
             j := 0;
             for i := 0 to lpro.Count-1 do
             begin
               Obj := sem.ObjectItems[i];
               s3 := s3+obj.AttributeByName ('idproduit').AsDictioItem+' - '+
                        obj.AttributeByName ('dose').AsString+' '+
                        obj.AttributeByName ('idUnite').AsDictioItem;
               inc(j);
               if j = 2 then
                  begin
                    j := 0;
                    s3 := s3+lf
                  end
                else
                  s3 := s3+tab;
             end;
             s4 := 'Itb  : '+DateToStr (now);
             ChangePage (10,7.4);
             ChangeMarges (1.5,0,0,0);

             NumImage := 0;
(*
             if pos ('X',idclassement) <> 0 then
                NumImage := 0
               else
             if pos ('C',idclassement) <> 0 then
                NumImage := 1
               else
             if pos ('T',idclassement) <> 0 then
                NumImage := 2;
*)
             for i := 0 to edtNbEtiquettes.AsInteger-1 do
             begin
               ChangeFontSize (16);
               AjouteFontStyle ([afsBold]);
               Ecrit (MadTOB.TOB.NOM);
               SupprimeFontStyle ([afsBold]);
               ChangeFontSize (7);
               Ecrit(s1);
               ChangeFontSize (10);
               AjouteFontStyle ([afsBold]);
               Ecrit(s2);
               SupprimeFontStyle ([afsBold]);
               ChangeFontSize (7);
               Ecrit(s3);
               ChangeFontSize (12);
               AjouteFontStyle ([afsBold]);
               Ecrit ('Qté : '+FloatToStr(edtVolume.Value)+' '+IdToLibelle (iddic[diDicUniteMesure],edtUnite.ItemID,''));
               SupprimeFontStyle ([afsBold]);
               ChangeFontSize (7);
               Ecrit (edtCommentaire.Lines.Text);
(*
               if ImageList <> nil then
                  EcritBitMap (ImageList, numImage);
*)
               Ecrit(s4);
               SautPage;
             end;
           end;
         except
         end;

         if TableAff.NombreLigne <> 0 then
            TableAff.Visualise(Editeur.WPRichText);

         TableAff.Free;
{$endif}
       end;
  finally
    free;
  end;
end;

end.
