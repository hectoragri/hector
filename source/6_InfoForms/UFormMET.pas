{ 25/05/2016 22:39:37 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 24/05/2016 22:42:55 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 24/05/2016 22:28:51 (GMT+2:00) > [escriou3] checked in \\(Checked out to 169.254.185.87)  }
{ 23/05/2016 00:29:07 (GMT+2:00) > [escriou3] checked in \\(Checked out to 169.254.185.87)  }
{ 24/08/2005 15:57:05 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 28/01/2005 10:45:09 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
unit UFormMET;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  uaForm,UADETINFO, ComCtrls, ToolWin, DBCtrls, StdCtrls, Wizard, ExtCtrls, HeCtn,
  CtnHecMet50Lib, Db, CtnHecEte50Lib, Grids, dbgridsVert, dbGridVertPlus,
  CtnMasterHecMET50Lib, DBGrids, dbGridPlus,
  Constantes,JvDBControls,
  IniManager, JvExDBGrids, JvDBGrid, Vcl.Samples.Spin, Vcl.Mask, JvExMask,
  JvToolEdit, CtnGrids, VCLTee.TeEngine, VCLTee.TeeProcs, VCLTee.Chart,
  DictiosCtrls, PageControlEx, Informations, CtnHecIrd50Lib, CtnHecIrr50Lib,
  DBDateTime, JvExStdCtrls, JvButton, JvCtrls, JvBaseEdits;

type
  TFormMET = class(TADetInfo)
    ETE: TCtnHECETE50;
    ListETE: TCtnObjectList;
    SetETE: TCtnDataSet;
    dsETE: TDataSource;
    MET: TCtnHECMET50;
    PCControl: TPageControlEx;
    TSRapportMeteo: TTabSheet;
    NAVIG: TDBNavigator;
    Grille: TDBControlGrid;
    TSBilanHydrique: TTabSheet;
    PCMeteo: TPageControlEx;
    TSIrribet: TTabSheet;
    pnBilanHydrique: TPanel;
    GraphIrribet: TChart;
    Panel1: TPanel;
    TSDonneeIrribet: TTabSheet;
    MemoDataIrribet: TMemo;
    TSParametreBH: TTabSheet;
    PCParametres: TPageControlEx;
    TSParametresBilan: TTabSheet;
    gbGrilleBilan: TGroupBox;
    TSIrrigation: TTabSheet;
    IRR: TCtnHECIRR50;
    CtnList: TCtnObjectList;
    IRD: TCtnhecIrd50;
    DSTourDeau: TDataSource;
    setIRD: TCtnDataSet;
    grParamIrribet: TDBControlGridVert;
    setMET: TCtnDataSet;
    dsMET: TDataSource;
    DBNavTourdeau: TDBNavigator;
    dbGridTourDeau: TDBControlGrid;
    procedure NAVIGBeforeAction(Sender: TObject; Button: TNavigateBtn);
    procedure PCMeteoChange(Sender: TObject);
  Protected
  private
    { Déclarations privées }
		procedure AfficheGraphiqueIrribet;
  public
    { Déclarations publiques }
  end;



implementation

{$R *.DFM}

USES
  UMap,uObjBilanCalcul,CtnSysTools;


{ TFormMET }

procedure TFormMET.NAVIGBeforeAction(Sender: TObject; Button: TNavigateBtn);
begin
  inherited;
  case Button of
    nbInsert :
      begin
        try
          Grille.UnselectAll;
          TDBNavigator(sender).Datasource.Dataset.Append;
        except
        end;
        Abort;
      end;
  end;

end;

procedure TFormMET.PCMeteoChange(Sender: TObject);
begin
  inherited;
  if PCMeteo.ActivePage = TSIrribet then
     AfficheGraphiqueIrribet;

end;

procedure TFormMet.AfficheGraphiqueIrribet;
var
	FBilan : TObjBilanCalcul;
	l : TStringList;
	i : integer;

begin
	inherited;

 {* Affichage OUI/NON du graphique *}
  if (MET.ReserveUtile=0)
	    or (MET.IdStationPluvio=0)
			or	(MET.IdStationEtp=0)
				 or (MET.DateSemis=0) then
					begin
						GraphIrribet.visible := false;
						pnBilanHydrique.Caption := 'Réserve utile, stations météo ou date de semis non renseignées' ;
						exit;
					end;

		 {* Création du Bilan *}
     FBilan := TObjBilanCalcul.CreateWithOwner(Owner);
     try
 		   FBilan.Irrigation.IdentObj := MET.IdentObj;
		   FBilan.Irrigation.IdObjLoc := MET.IdObjLoc;
		   FBilan.Irrigation.Load;

       l := TStringList.Create;
			 try
				 l.add('<parambilanhydrique>');
					l.add('<sol>');
					 l.add(TagStr('parcellename','Information bilan hydrique '+MET.Identobj));
					 l.add(TagStr('ru',IntToStr(MET.ReserveUtile)));
					 l.add(TagStr('texturesol','0'));
					 l.add(TagStr('rapportrurfu','0.6'));
					l.add('</sol>');
					l.add('<plante>');
					 l.add(TagStr('couverturedusol','false'));
					 l.add(TagDateStr(MET.DateSemis,'plantedatesemis',''));
					 l.add(TagDateStr(MET.DateLevee,'plantedatelevee',''));
					 l.add(TagDateStr(MET.DateCouverture,'plantedatecouverture',''));
//					 l.add(TagDateStr(MET.DateRecolte,'plantedaterecolte',''));
					 l.add(TagStr('varietebetterave','0'));
					l.add('</plante>');
					l.add('<climat>');
					 l.add('<pluvio>');
						l.add(TagStr('pluvioidstation',IntToStr(MET.IdStationPluvio)));
						l.add(TagStr('precipitationreleve',''));
						l.add(TagStr('pluviodatas',''));
						l.add(TagDateStr(MET.DateDebutStationPluvio2,'precipitationdatedebutreleve',''));   //????
						l.add(TagStr('precipitationreleveetstation','false'));
					 l.add('</pluvio>');
					 l.add('<evapo>');
						l.add(TagStr('evapoidstation',IntToStr(MET.IdStationEtp)));
						l.add(TagStr('evaporeleve',''));
						l.add(TagStr('evapodatas',''));
						l.add(TagDateStr(MET.DateDebutStationETP2,'evapodatedebutreleve',''));   //????
						l.add(TagStr('evaporeleveetstation','false'));
					 l.add('</evapo>');
					l.add('</climat>');
					l.add('<conduiteagriculteur>');
					 l.add(TagStr('tourdeaudatas',''));
					l.add('</conduiteagriculteur>');
					l.add('<graph><!-- donnees mises en forme du graphique -->');
					 l.add(TagStr('graphwidth','400'));
					 l.add(TagStr('graphheight','400'));
					l.add('</graph>');
					l.add(TagStr('matieresechecouverture','12'));
					l.add(TagStr('msri','12'));
					l.add(TagStr('msriunite','2700265'));
					l.add(TagDateStr(EncodeDate(2007,06,30),'msridate',''));   //????
					l.add('<modelecroissance>');
					 l.add(TagStr('usemodelcroissance','false'));
					 l.add(TagStr('croissanceK1',''));
					 l.add(TagStr('croissanceK3',''));
					 l.add(TagStr('valeurlai1','0'));
					 l.add(TagDateStr(EncodeDate(1899,12,30),'datelai1',''));
					 l.add(TagStr('valeurlai2','0'));
					 l.add(TagDateStr(EncodeDate(1899,12,30),'datelai2',''));
					 l.add(TagStr('valeurlai3','0'));
					 l.add(TagDateStr(EncodeDate(1899,12,30),'datelai3',''));
					 l.add(TagStr('valeurlai4','0'));
					 l.add(TagDateStr(EncodeDate(1899,12,30),'datelai4',''));
					l.add('</modelecroissance>');
					l.add('<internal><!-- donnees envoyees par application -->');
					 l.add('<destinationformat value=""></destinationformat>');
					 l.add('<anneeencours value="'+YeartoString(MET.DateSemis)+'"></anneeencours>');
					 l.add(TagDateStr(MET.DateDebutBilan,'datedebutbilan',''));
					 l.add(TagStr('eaudebutbilan','0'));
					 l.add(TagDateStr(MET.DateFinBilan,'datefinbilan',''));
					 l.add(TagDateStr(EncodeDate(Year(MET.DateSemis),1,1),'datedebutaffichage',''));
					 l.add(TagDateStr(EncodeDate(Year(MET.DateSemis),10,30),'datefinaffichage',''));
					 l.add(TagDateStr(today,'datecourante',''));
					 l.add(TagStr('tourdeauauto',MET.IrrigationAuto));
					 l.add(TagStr('tourdeauautoquantite',MET.QuantitIrrigationAuto));
					 l.add(TagStr('couverturedusol','false'));
					 l.add(TagStr('precipitationauto','true'));
					 l.add(TagStr('evapoauto','true'));
					 l.add(TagStr('grapheprevision','true'));
					 l.add(TagStr('commentaireprevision','true'));
					 l.add(TagStr('systemedexploitation','3'));
					l.add('</internal>');
				 l.add('</parambilanhydrique>');

				 FBilan.LoadFromSoapString(l.Text);
					try
						GraphIrribet.visible := false;
						GraphIrribet.FreeAllSeries;
						Fbilan.InternalLoadXML(GraphIrribet);
						GraphIrribet.customaxes.Items[0].Maximum := FBilan.RU + (FBilan.RU/100);
						GraphIrribet.visible := true;
            MemoDataIrribet.Lines.Text := fBilan.RawData2;
					except
						GraphIrribet.visible := false;
						pnBilanHydrique.Caption := 'Un probléme de calcul a été rencontré!';
					end;
			 finally
				 l.Free;
			 end;
			 finally
				 fBilan.free;
			 end;
end;

initialization
  RegisterInformationForm (IDInfoInfoMeteo,TFormMET,tfPetit,'MET',TCtnHECMET50);
finalization
  UnRegisterInformationForm (IDInfoInfoMeteo);
end.
