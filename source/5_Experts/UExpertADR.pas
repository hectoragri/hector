{ 08/02/2016 23:19:24 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 26/10/2010 00:06:17 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 13/06/2010 00:43:54 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{$include Directives.pas}
unit UExpertADR;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UAEXPERT, ComCtrls, Buttons, ToolWin, Wizard, ExtCtrls, Db, HeCtn,
  CtnHecAdr50Lib, Grids, dbgridsVert, dbGridVertPlus, StdCtrls,CtnDBTools,
  IniManager, FIBDataSet, pFIBDataSet, Vcl.DBGrids;

type
  TExpertADR = class(TAexpert)
    Label1: TLabel;
    GR: TDBControlGridVert;
    ADR: TCtnHECADR50;
    SetADR: TCtnDataSet;
    SADR: TDataSource;
    procedure btn_okClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
		{ Déclarations privées}
		fIdAuteur : Integer;
		function getIdAuteur: Integer;
	public
    { Déclarations publiques}
		ADRDataset : TFibDataset;
		ADRObj : TCtnHECADR50;
		Property IdAuteur : Integer read getIdAuteur write fIdAuteur;
  end;


implementation

{$R *.DFM}
uses
	 UMADLookup,UMadLogin, constantes;

procedure TExpertADR.btn_okClick(Sender: TObject);
begin
	ADR.Store;
  if ADRDataset.Active then
     begin
       try
				 ADRDataset.Transaction.Active:=TRUE;
         ADRDataset.Insert;
				 ADR.TransferToDataSet(ADRDataset);
			 except
       end;
		 end;
     ADRObj.IdAdresse := ADR.IdAdresse;
     ADRObj.Load;
	inherited;
end;


procedure TExpertADR.FormShow(Sender: TObject);
begin
	inherited;
	ADR.IdAdresse := CreateIdCtnObject(ADR);
	ADR.CodeRegion := MadLogin.Param.CodeRegion;
	ADR.IdAuteur := IdAuteur;
	ADR.IdTypeAcces := idTypeAccesGroupe;
end;

function TExpertADR.getIdAuteur: integer;
begin
  if fIdAuteur=0  then
     if uMadLogin.MADLogin <> nil then
        fIdAuteur := uMadLogin.MADLogin.IdUtilisateur;
  Result := fIdAuteur;
end;

end.
