{ 13/11/2016 23:49:07 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.100.44)  }
{ 08/06/2013 19:25:13 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 29/05/2013 23:38:31 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 27/01/2012 00:01:51 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 22/07/2010 15:33:30 (GMT+2:00) > [escriou2] checked in   }
unit UMADUtilisateur;

interface

uses
  SysUtils, Classes, DB, FIBDataSet, pFIBDataSet, HeCtn, CtnHecRam50Lib;

type
  TMadUtilisateur = class(TDataModule)
    SBUTI: TDataSource;
    BUTI: TpFIBDataSet;
    UTI: TCtnHecRam50;
    setUTI: TCtnDataSet;
    dsUTI: TDataSource;
    BUTIutilisateur: TStringField;
    BUTIjour: TDateTimeField;
    BUTIheuredebut: TDateTimeField;
    BUTIheurefin: TDateTimeField;
    BUTIappli: TStringField;
    procedure BUTIAfterScroll(DataSet: TDataSet);
    procedure BUTIjourGetText(Sender: TField; var Text: string; DisplayText: Boolean);
    procedure BUTIheuredebutGetText(Sender: TField; var Text: string; DisplayText: Boolean);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
    procedure Prepare;
    procedure PrepareQueryUtilisateur (QueryChanged, QueryActive:boolean ; aLocalChercheText : string; Et_Ou:Integer;recherchelibre:string);
  end;

var
  MadUtilisateur: TMadUtilisateur;

implementation

{$R *.dfm}

uses
  CtnConsts,CtnDbTools;

{ TMadUtilisateur }

procedure TMadUtilisateur.BUTIAfterScroll(DataSet: TDataSet);
begin
  UTI.ActiveScrollingLoad (Dataset);   //charge lors d'un scroll
end;

procedure TMadUtilisateur.BUTIheuredebutGetText(Sender: TField; var Text: string; DisplayText: Boolean);
var
  AFormatSettings: TFormatSettings;

begin
//	aFormatSettings.ShortTimeFormat := 'hh:nn:ss';
//	aFormatSettings.LongTimeFormat := 'hh:nn:ss';
	Text := FormatDateTime('hh:nn:ss',Sender.AsDateTime)
//	Text := TimeToStr ( sender.AsDateTime,aFormatSettings);
end;

procedure TMadUtilisateur.BUTIjourGetText(Sender: TField; var Text: string;DisplayText: Boolean);
var
  AFormatSettings: TFormatSettings;

begin
  aFormatSettings.ShortDateFormat := 'dd-mm-yyyy';
  aFormatSettings.LongDateFormat := 'dd-mm-yyyy';
  Text := DateToStr ( sender.AsDateTime,aFormatSettings);
end;

procedure TMadUtilisateur.Prepare;
begin
  CreateQuery (self,BUTI,stAliasHector_Base,nil);
  BUTI.Unidirectional := false;
  BUTI.Transaction.Active := true;

end;

procedure TMadUtilisateur.PrepareQueryUtilisateur(QueryChanged, QueryActive: boolean; aLocalChercheText: string; Et_Ou: Integer; recherchelibre: string);
var
  sql:string;

begin
  if (not QueryChanged) and (BUTI.Active) then Exit;
  

end;

end.
