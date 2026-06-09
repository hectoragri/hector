{ 04/02/2015 09:49:44 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.159)  }
{ 03/02/2015 22:48:46 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.63.34)  }
{ 30/11/2014 22:29:54 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.63.62)  }
{ 03/06/2014 15:51:04 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.160)  }
{ 08/06/2013 19:23:46 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 07/06/2013 23:47:08 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 30/05/2013 23:16:38 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 29/05/2013 23:37:50 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 26/05/2013 23:43:43 (GMT+2:00) > [escriou2] checked in   }
{ 25/05/2013 22:45:25 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 12/01/2012 20:51:35 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 18/02/2005 10:48:00 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 16/02/2005 17:31:58 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 16/02/2005 16:38:35 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 28/01/2005 14:58:55 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 28/01/2005 10:35:34 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 04/10/2004 11:22:57 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 03/08/2004 16:37:01 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{$include directives.pas}
unit UBrTOB;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UABRFORM, ComCtrls, ToolWin, StdCtrls, Wizard, ExtCtrls, Grids,Db, DBGrids,
  dbGridPlus, UMessages,DictiosCtrls, IniManager,
  PageControlEx, JvExDBGrids, JvDBGrid, Menus, AdvCombo, Lucombo, HistoryCombo,
  Vcl.DBCtrls;

type
  TBrTOB = class(TAbrForm)
    procedure MoinsClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure QueryClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure PrintClick(Sender: TObject);
  protected
    procedure InterpreteMessage(WParam,LParam:Integer); override;
    function PrepareSQLCherche (const ATableName,AliasTable : string): string; override;
    procedure ExecuteChercheLocal; override;
  private
    { Déclarations privées}
    FIdObtenteur : integer;
    FIdDistributeur : integer;
    FInscrite : boolean;
    FAnnees : string;
  public
    { Déclarations publiques}
    procedure PrepareQuery; override;
  end;


implementation

{$R *.DFM}

uses
  ControlTools,Dictios,IdDictios,UMad,UMadLogin,
  UMadlookup,UMADTOB,UQueryTOBDlg,CtnSysTools;

procedure TbrTob.InterpreteMessage(WParam,Lparam:integer);
var
 St : string;
 Mark : TBookMark;
 D : TDataset;

begin
  St := string (LParam);
  if Trim (st) = '' then exit; //vide
  if Wparam <> WpChercheEnregistrement then exit;
  if not (st[1] in ['0'..'9']) then
     begin
       FindStr := St;
       FindKeyFields := 'nom';
       try
         D := BrGrid.Datasource.Dataset;
       except
         exit;
       end;
       D.DisableControls;
       Mark := D.GetBookMark;
       D.First;
       if not FindBrowseRecord then
          begin
            D.GotoBookmark (Mark);
            D.FreeBookmark (Mark);
            D.EnableControls;
          end;
     end
   else
     begin
       D.locate('Identobj',St,[LoPartialKey]);
       D.EnableControls;
       D.AfterScroll(D);
     end;

end;

procedure TBrTOB.MoinsClick(Sender: TObject);
var
  Idtmp : longint;

begin
  with MADTOB do
  begin
    if not Question(TOB.Nom) then exit;
    IdTmp := TOB.IdElement;
    try
      if IdTmp = 0 then
         IdTmp := StrToInt (TOB.IdentObj);
    except
      IdTmp := 9999;
    end;
    Mad.SuppressLocal(TOB,BTOB);
    DeleteItem (IdDic[DidicVarietes],IdTmp);
    MadLookup.Refresh ('tob');
  end;
end;

procedure TBrTOB.FormShow(Sender: TObject);
begin
  inherited;
  if MadLogin.Param.IsAdministrateur then
     begin
       Plus.Visible := true;//empêche d'appeler l'expert de recensement variétés
       Moins.Visible := true;
     end
   else
     begin
       Plus.Visible:=false;//empêche d'appeler l'expert de recensement variétés
       Moins.Visible:=false;
     end;
end;

procedure TBrTOB.QueryClick(Sender: TObject);
var
  QDlg : TQueryTOBDlg;

begin
//  inherited;
  QDlg := TQueryTOBDlg.Create (self);
  try
    QDlg.QueryActive.Checked := FQueryActive;
    if QDlg.ShowModal = mrOk then
       begin
         FQueryActive := QDlg.QueryActive.Checked;
         QueryChanged := True;
         PrepareQuery;
         ExecuteChercheLocal;
       end;
  finally
    QDlg.Free;
  end;
end;

procedure TBrTOB.ExecuteChercheLocal;
begin
  inherited;
  MADTob.PrepareQueryTOB (MADTob.BTOB,QueryChanged, FQueryActive, PrepareSQLCherche('HECTOB50', 'TOB'), FSQLWhereClause);
  QueryChanged := False;
end;

procedure TBrTOB.FormCreate(Sender: TObject);
begin
  IniSection := TOBSectiondlg;
  if MadTob = nil then
     begin
       Application.CreateForm(TMADTOB, MADTOB);
       MADTOB.Prepare;
     end;
  inherited;

  BRGrid.DataSource := MadTob.SBTOB;
end;

procedure TBrTOB.PrepareQuery;
var
  LTemp : TStringList;
  i : integer;
  P : integer;

begin
  inherited;
  FSQLWhereClause.Clear;
  with IniManager do
  try  {Ecriture ds INI}
    fQueryActive :=readValueAsBoolean(TOBSectiondlg,'QueryActive',fQueryActive);
    FIdObtenteur := ReadValueAsInteger(TOBSectiondlg,'Obtenteur',FIdObtenteur);
    FIdDistributeur := ReadValueAsInteger(TOBSectiondlg,'distributeur',FIdDistributeur);
    FInscrite := ReadValueAsBoolean(TOBSectiondlg,'inscrite',FInscrite);
    FAnnees := ReadValue(TOBSectiondlg,'Années',FAnnees);
  except
  end;
  if FQueryActive then
     begin
       if FAnnees <> '' then
          begin
            LTemp := TStringList.Create;
            try
              GetDelimitedText(LTemp,FAnnees);
              for i := 0 to LTemp.count-1 do
              begin
                if i = 0 then
                   FSQLWhereClause.Add ('(AnneeInscription> ''01/01/'+LTemp [i]+''' and AnneeInscription<''01/01/'+IntToStr(StrToInt(LTemp [i])+1)+'''')
                 else
                   FSQLWhereClause.Add (' or (AnneeInscription> ''01/01/'''+LTemp [i]+ ' and AnneeInscription<''01/01/'+IntToStr(StrToInt(LTemp [i])+1)+'''');
              end;
              FSQLWhereClause.Add (')');
            finally
              LTemp.Free;
            end;
          end;
       if FIdObtenteur <> 0 then
          begin
            if FSqlWhereClause.Count <> 0 then
               FSQLWhereClause.Add (' and ');
            FSQLWhereClause.Add ('IdObtenteur='+IntToStr(FIdObtenteur));
          end;
       if FIdDistributeur <> 0 then
          begin
            if FSqlWhereClause.Count <> 0 then
               FSQLWhereClause.Add (' and ');
            FSQLWhereClause.Add ('IdDistributeur='+IntToStr(FIdDistributeur));
          end;
       if FInscrite then
          begin
            if FSqlWhereClause.Count <> 0 then
               FSQLWhereClause.Add (' and ');
            FSQLWhereClause.Add ('AnneeInscription > ''01/01/1950''');
//            'AnneeResiliation'
          end;
     end;
end;


function TBrTOB.PrepareSQLCherche(const ATableName, AliasTable: string): string;
begin
  Result := inherited;
end;

procedure TBrTOB.PrintClick(Sender: TObject);
begin
	SendMessage(Application.MainForm.Handle,WM_SHOWQUICKREPORT,wpShowRapportTOB,0);
//  inherited;
end;

end.
