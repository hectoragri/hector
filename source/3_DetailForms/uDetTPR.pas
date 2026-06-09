{ 18/07/2016 22:13:10 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 06/04/2016 19:35:11 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.0.102)  }
{ 04/04/2016 20:46:29 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 22/09/2015 23:24:49 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.62.34)  }
{ 31/05/2014 22:31:09 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.100.11)  }
{ 11/04/2014 13:07:22 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.160)  }
{ 11/05/2013 21:48:57 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.100.22)  }
{ 07/05/2013 16:44:36 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.190.147)  }
{ 12/03/2012 22:18:55 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 30/01/2012 20:59:54 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 30/10/2010 00:15:15 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 13/08/2010 22:14:18 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 10/05/2007 16:19:01 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 30/08/2005 11:18:55 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 18/02/2005 11:20:07 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 17/02/2005 18:01:20 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 28/01/2005 15:00:05 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 28/01/2005 10:40:13 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 27/01/2005 18:19:21 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 01/06/2004 17:47:11 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 21/04/2004 15:52:47 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 21/04/2004 15:40:18 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 04/03/2004 11:14:43 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 01/03/2004 18:47:55 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 24/02/2004 19:25:46 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 03/02/2004 18:26:46 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 28/10/2003 10:42:21 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 08/01/2002 18:04:05 (GMT+1:00) > [escriou on DELLXPS450_HE] checked out / }
unit uDetTPR;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UADETFORM, IniManager, ComCtrls, ToolWin, DBCtrls, StdCtrls, Wizard,
  ExtCtrls, JPSplitr, Grids, dbgridsVert, dbGridVertPlus, PageControlEx,
  DBGrids,
  JvDBControls,
  dbGridPlus, OleCtrls, SHDocVw,UMessages, JvExDBGrids, JvDBGrid, JvExExtCtrls,
  JvNetscapeSplitter,DictiosCtrls, UFrameFileView;

type
  TdetTPR = class(TADetSimple)
    GR: TDBControlGridVert;
    btnPrint: TToolButton;
    JvNetscapeSplitter1: TJvNetscapeSplitter;
    PCProduit: TPageControlEx;
    TSMatieresActives: TTabSheet;
    NAVIG: TDBNavigator;
    GR1: TDBControlGrid;
    TSUsages: TTabSheet;
    GR2: TDBControlGrid;
    NAVIG2: TDBNavigator;
    TSEPhy: TTabSheet;
    WebEphy: TWebBrowser;
    TSPrixVente: TTabSheet;
    NavigPrix: TDBNavigator;
    GrPrix: TDBControlGrid;
    TabSheet1: TTabSheet;
    tsEphy2: TTabSheet;
    wbEphy2: TWebBrowser;
    pnDetailTPR: TPanel;
    PCTPR: TPageControlEx;
    TSTPR: TTabSheet;
    TSFichiers: TTabSheet;
    Fichiers: TframeFileView;
    procedure OKClick(Sender: TObject);
    procedure NAVIGBeforeAction(Sender: TObject; Button: TNavigateBtn);
    procedure NAVIG2BeforeAction(Sender: TObject; Button: TNavigateBtn);
    procedure FormShow(Sender: TObject);
    procedure btnPrintClick(Sender: TObject);
    procedure NavigPrixBeforeAction(Sender: TObject; Button: TNavigateBtn);
    procedure PCProduitChange(Sender: TObject);
  protected
    function GetModified : boolean; override;
    function getCanModify: Boolean; override;
    procedure InterpreteMessage(WParam,Lparam:Longint); override;
  private
    { Déclarations privées }
//    procedure WmTodetForm (var msg:TMessage); message WM_TODETFORM;
    procedure AfficheEPHY;
  public
    { Déclarations publiques }
  end;


implementation

uses
  CtnConsts,Dictios,IdDictios,UMADTPR,UEditeur,
  UMADLogin,CtnSysTools,UExpertEtiquette, CtnHecTPR50Lib;

{$R *.DFM}

//procedure TdetTPR.WmTodetForm (var msg:TMessage);
procedure TdetTPR.InterpreteMessage(WParam, Lparam: Integer);
begin
  inherited;
  case wparam of
    WpUpdateNodeTPR :
      begin
        if (PCProduit.ActivePage = TSEPhy) or (PCProduit.ActivePage = TSEPhy2) then
           AfficheEPHY;
       end;

  wpRefresDetail :
    begin
      Fichiers.MFICHIER.IdentObj := MadTPR.TPR.IdentObj;
      Fichiers.MFICHIER.IdObjLoc := 0;
      Fichiers.MFICHIER.Load;
      Fichiers.ShowFiles;

    end;
  end;
end;

procedure TdetTPR.AfficheEPHY;
var
  s : string;
begin
//        s := 'http://e-phy.agriculture.gouv.fr/spe/amm/'+LeftPadCh(MadTPR.TPR.Apv,'0',8)+'.htm';
  if (MadTPR.TPR.Apv = '') then
     s := 'http://www.itbfr.org/apps/betsy/accueil.asp'
   else
//           s := 'http://e-phy.agriculture.gouv.fr/spe/amm/'+MadTPR.TPR.Apv+'.htm';
     s := 'http://e-phy.agriculture.gouv.fr/spe/'+MadTPR.TPR.Apv+'.htm';

  WebEphy.Navigate(s);

  if Pos ('ITB',MadTPR.TPR.NOM) = 0 then
     s := MadTPR.TPR.NOM
   else
     s := MadTPR.TPR.NOMPROVISOIRE;

  s := ReplaceStrStr (s,'.','');
  s := ReplaceStrStr (s,',','');
  s := ReplaceStrStr (s,' ','-');
  s := 'https://ephy.anses.fr/ppp/'+s;
  WbEphy2.Navigate(s);
end;

procedure TdetTPR.OKClick(Sender: TObject);
var
  id : longint;
  IDSociete : longint;
  IdDico : longint;

begin
  inherited;

    if (trim(MADTPR.TPR.LibelleReduit)='')and (madtpr.TPR.VisibleDictionnaire) then
    begin
       showmessage('Validation refusée : Le libellé réduit manque ou est incorrect.');
       exit;
    end;
     //Ajt JRO 26.10.2011 Libellé réduit anomalie 261
  if MADTPR.TPR.Modified then
     begin
       MADTPR.TPR.TransferToDataset (MADTPR.BTPR);
     end;

  if MadTPR.TPR.OneModified then
		 begin
       MADTPR.TPR.Modified := True;
       MADTPR.TPR.Store;
       // Mise à jour du dictionnaires
       Id := MADTPR.TPR.IdElement;
       if Id = 0 then
          begin
            ID := StrToInt(MADTPR.TPR.Identobj);
            MADTPR.TPR.IdElement := id;
          end;
       IDSociete := MADTPR.TPR.IdDistributeur;
       if IDSociete = 0 then
          IdSociete := MADTPR.TPR.IdFabricant;

       IdDico := Dictionnaires.IDToIdSousDictio (idDic[didicProduitPhyto],MADTPR.TPR.IdTypeProduit,stAliasHector_base);
       Dictios.CreateNewItem (IdDico,Id,MADTPR.TPR.Nom,MADTPR.TPR.LibelleReduit,
                              MADTPR.TPR.IdUniteUsage,idDic[didicSocietePhyto],
                              IdSociete,0,MadTpr.TPR.VisibleDictionnaire);

       if (PCProduit.ActivePage = TSEPhy) or (PCProduit.ActivePage = TSEPhy2) then
           AfficheEPHY;
     end;

    Fichiers.MFICHIER.IdentObj := MadTPR.TPR.IdentObj;
    Fichiers.MFICHIER.IdObjLoc := 0;
    Fichiers.MFICHIER.Store;

end;

procedure TdetTPR.PCProduitChange(Sender: TObject);
begin
  inherited;
  if (PCProduit.ActivePage = TSEPhy) or (PCProduit.ActivePage = TSEPhy2) then
      AfficheEPHY;
end;

procedure TdetTPR.NAVIGBeforeAction(Sender: TObject; Button: TNavigateBtn);
begin
  GR1.EndEdit;
  inherited;
  case Button of
    nbInsert :
      begin
        try
          Gr1.UnselectAll;
          TDBNavigator(sender).Datasource.Dataset.Append;
        except
        end;
        Abort;
      end;
  end;
end;

procedure TdetTPR.NavigPrixBeforeAction(Sender: TObject; Button: TNavigateBtn);
begin
  GRPrix.EndEdit;
  inherited;
  case Button of
    nbInsert :
      begin
        try
          GrPrix.UnselectAll;
          TDBNavigator(sender).Datasource.Dataset.Append;
        except
        end;
        Abort;
      end;
  end;
end;

procedure TdetTPR.NAVIG2BeforeAction(Sender: TObject; Button: TNavigateBtn);
begin
  GR2.EndEdit;
  inherited;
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

function TdetTPR.GetModified : boolean;
begin
  Result := MADTPR.TPR.OneModified;
end;


function TDetTPR.getCanModify: Boolean;
begin
  Result := MADLogin.IsAdministrateur;
end;

procedure TdetTPR.FormShow(Sender: TObject);
begin
  PCProduit.ActivePage := TSMatieresActives;
  inherited;
  if (MADLogin.isAdministrateur) then
    Gr.Columns.ColByName('NODOSSIERITB').Visible := True
  else
  Gr.Columns.ColByName('NODOSSIERITB').Visible := False;
end;

procedure TdetTPR.btnPrintClick(Sender: TObject);
var
  Editeur : TEditeur;

begin
  inherited;
  with TExpertEtiquette.create (self) do
  try
    Caption := Caption + ' pour '+MadTPR.TPR.NOM;
    edtUnite.ItemID := MadTPR.TPR.IDUNITEUSAGE;
    if ShowModal = mrOk then
       begin
         Editeur := TEditeur (SendMessage (Application.MainForm.Handle,wm_SHOWEditeur,0,longint (Caption)));
         MadTPR.TPR.PrepareEtiquettes(Editeur.WPRichText,ImageList,edtNbEtiquettes.AsInteger,edtVolume.Value,edtUnite.ItemID,edtCommentaire.Lines.Text);

       end;
  finally
    free;
  end;
end;

end.
