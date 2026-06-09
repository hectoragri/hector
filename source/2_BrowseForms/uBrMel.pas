{ 08/06/2013 19:23:19 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 03/06/2013 21:34:53 (GMT+2:00) > [escriou2] checked in   }
{ 30/05/2013 23:16:01 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 13/08/2010 22:12:54 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 21/02/2005 11:18:41 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 28/01/2005 10:34:02 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 02/03/2004 18:21:08 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 01/03/2004 18:47:45 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 27/02/2004 11:27:21 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in   }
unit uBrMel;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, UABRFORM, IniManager, Grids, DBGrids,
  JvDBControls,
  dbGridPlus,
  ComCtrls, ToolWin, StdCtrls, Wizard, ExtCtrls, PageControlEx,
  JvExDBGrids, JvDBGrid, Menus, AdvCombo, Lucombo, HistoryCombo, Vcl.DBCtrls;

type
  TbrMel = class(TAbrForm)
    Assistant: TToolButton;
    procedure MoinsClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure AssistantClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure QueryClick(Sender: TObject);
  private
    { Déclarations privées }
//    FSearchString : string;
    FIdficheSelect : string;
    FAmmSelect : string;
    FIddgalSelect : string;
    FstatutSelect : string;

    FDateDepot : TDateTime;
    FDateDepotFin : TDateTime;
  protected
    function PrepareSQLCherche (const ATableName,AliasTable : string): string; override;
    procedure ExecuteChercheLocal; override;
  public
    { Déclarations publiques }
    procedure PrepareQuery;
  end;


implementation

uses
  ControlTools, UMADTPR, UMAD, UMADLogin, UMessages, UQueryMelangeDlg, UMADExp, IniFiles, ctnsystools,
  Dictios,IdDictios, uExpertMelange;

{$R *.dfm}

procedure TbrMel.MoinsClick(Sender: TObject);
begin
  inherited;
  if not Question (MadTPR.MEL.Amm)then exit;
  MADTPR.MEL.Suppress;
end;

procedure TbrMel.ExecuteChercheLocal;
begin
  inherited;
//  MADTPR.PrepareQueryMel(MADTPR.BMELANGES, FQueryActive, PrepareSQLCherche('melanges_phyto', 'MEL'),FSQLWhereClause);
  MADTPR.PrepareQueryMel(MADTPR.BMELANGES, QueryChanged,FQueryActive, PrepareSQLCherche('melanges_phyto', 'MEL'),FSQLWhereClause);
  QueryChanged := False;
end;

procedure TBrMel.FormCreate(Sender: TObject);
begin
  inherited;

{
  if MAD.FQueryBIBChanged then
     if FQueryActive then
        begin
          PrepareQuery;
//          if FQueryChanged then
//             MAD.PrepareQueryBIB (MAD.BBIB,FQueryActive,FSQLText);
        end;
  MAD.FQueryBIBChanged := false;
}

  BRGrid.DataSource := MADTPR.SBMelanges;
end;

procedure TbrMel.AssistantClick(Sender: TObject);
var
  ExpertCorrection : TExpertMelange;

begin
  inherited;

  try
    ExpertCorrection := TExpertMelange.Create (self);
    ExpertCorrection.Show;
    ExpertCorrection.AfficheDebutExpertCorrectionMelanges;
  finally
    // ExpertCorrection.free;
  end;


end;

procedure TbrMel.FormShow(Sender: TObject);
begin
  inherited;
  // Masque le bouton de l'assistant d'ajout des mélanges ...
  if ( MadLogin.isAdministrateur ) then
    Assistant.Visible := True
  else
    Assistant.Visible := False;
end;

procedure TbrMel.QueryClick(Sender: TObject);
var
  QDlg : TQueryMelangeDlg;
begin
//  inherited;
  QDlg := TQueryMelangeDlg.Create (self);
  try
    QDlg.QueryActive.Checked := FQueryActive;
    if (QDlg.ShowModal = mrOk) then
       begin
         FQueryActive := QDlg.QueryActive.Checked;
         PrepareQuery;
//         if FQueryChanged then
//             MADTPR.PrepareQueryMel(MADTPR.BMELANGES, FQueryActive, FSQLText);
         ExecuteChercheLocal;
       end;
  finally
    QDlg.Free;
  end;

end;

procedure TbrMel.PrepareQuery;
var
  LTemp : TStringList;
  i : integer;
  IniSettings : TIniFile;
  P : integer;

  DateDepotDay, DateDepotMonth, DateDepotYear : word;

begin
  IniSettings := TIniFile.Create(IniFileName);
  with IniSettings do
  TRY  {Lecture du fichier INI}
    // pas utilsé pour l'instant : base "locale non indexée"
    // FSearchString := ReadString('QUERYMELANGE','ChaineSelect',FSearchString);
//    FSearchString := '';

    FIdficheSelect := ReadString('QUERYMELANGE', 'IdficheSelect', FIdficheSelect);
    FAmmSelect  := ReadString('QUERYMELANGE', 'AmmSelect', FAmmSelect);
    FIddgalSelect  := ReadString('QUERYMELANGE', 'IddgalSelect', FIddgalSelect);

    FDateDepot :=  ReadDateTime('QUERYMELANGE','DateDepot', FDateDepot);
    FDateDepotFin :=  ReadDateTime('QUERYMELANGE','DateDepotFin', FDateDepotFin);

    // Dico des statuts
    FstatutSelect := ReadString('QUERYMELANGE','StatutSelect', FstatutSelect);
  except
  end;
  IniSettings.Free;

       {
       if (FSearchString <> '') then
          begin
            FSQLText.Clear;
            // Pb table des mélanges non indexée ...
            FSQLText.Add('select mel.* from TS$Select_Or(''hectpr_melange'',''' + FSearchString + ''',0) ts left join hectpr_melange mel on (mel.fts_id = ts.obj_id)');
          end;
       }

  // Début du select :
  FSQLWhereClause.Clear;
  FSQLWhereClause.Add('select identobj, idobjloc, idtraitement, iddgal, amm, idfiche, statut from melanges_phyto mel ');

  if (FQueryActive) then
    begin

      // restrictions du select si des paramètres sont saisis :
      if ( (FIdficheSelect <> '' ) OR (FAmmSelect <> '') OR (FIddgalSelect <> '') OR (FstatutSelect <> '')
      Or (FDateDepot <> DateVide) ) then
      begin
        FSQLWhereClause.Add(' where ');
        if (FIdficheSelect <> '' ) then
          begin
            FSQLWhereClause.Add (' idfiche = ''' + FIdficheSelect + '''');
            if ((FAmmSelect <> '') OR (FIddgalSelect <> '') OR (FstatutSelect <> '') OR (FDateDepot <> DateVide) ) then
              FSQLWhereClause.Add (' and ');
          end;

        if (FAmmSelect <> '') then
           begin
             FSQLWhereClause.Add (' Amm = ''' + FAmmSelect + '''');
             if ( (FIddgalSelect <> '') OR (FstatutSelect <> '') OR (FDateDepot <> DateVide) ) then
               FSQLWhereClause.Add (' and ');
           end;

        if (FIddgalSelect <> '') then
            begin
              FSQLWhereClause.Add (' IDDGAL = ''' + FIddgalSelect + '''');
              if ( (FstatutSelect <> '') OR (FDateDepot <> DateVide) ) then
                FSQLWhereClause.Add (' and ');
            end;

        if (FstatutSelect <> '') then
             begin
               FSQLWhereClause.Add (' Statut ='  + IntToStr(dictionnaires.LibelleToID(idDic[diDicPhytoStatutDepot], FstatutSelect, '') ) );
               if  (FDateDepot <> DateVide)  then
                 FSQLWhereClause.Add (' and ');
             end;

        if (FDateDepot <> DateVide) then
          begin
          {
          select * from melanges_phyto
          where f_year(datedepot) = 2005
          and f_month(datedepot) = 2
          and f_dayofmonth(datedepot)= 2
          }

            DecodeDate( FDateDepot, DateDepotYear, DateDepotMonth, DateDepotDay);

            // a modifier les udf n'existe plus

//            FSQLWhereClause.Add (' f_year(datedepot) = ' + inttostr(DateDepotYear) );
//            FSQLWhereClause.Add (' and f_month(datedepot) = ' + inttostr(DateDepotMonth) );
//            FSQLWhereClause.Add (' and f_dayofmonth(datedepot) = ' + inttostr(DateDepotDay) );

            FSQLWhereClause.Add (' extract(year From datedepot) = ' + inttostr(DateDepotYear) );
            FSQLWhereClause.Add (' and extract(month from  datedepot) = ' + inttostr(DateDepotMonth) );
            FSQLWhereClause.Add (' and extract(day from datedepot) = ' + inttostr(DateDepotDay) );

            if (FDateDepot <> DateVide) then
              begin
               // Plage de dates non implémenté ...

               //  FSQLText.Add ('datetodouble(datedepot) >= ' + Double2Str(FDateDepot, 10));
               //  FSQLText.Add ('AND datetodouble(datedepot) <= ' + Double2Str(FDateDepotFin, 10));
              end;

          end;

       end;

     end;
  inherited;
end;


function TbrMel.PrepareSQLCherche(const ATableName, AliasTable: string): string;
begin
  Result := inherited;
end;

end.
