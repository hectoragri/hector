{ 30/08/2005 11:24:38 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
unit UDetMAT;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UADETFORM, IniManager, ComCtrls, ToolWin, DBCtrls, StdCtrls, Wizard,
  ExtCtrls, Grids, dbgridsVert, dbGridVertPlus, PageControlEx, Vcl.OleCtrls,
  SHDocVw;

type

  TdetMAT = class(TADetSimple)
    PageControlEx1: TPageControlEx;
    TSMatiereActive: TTabSheet;
    gr: TDBControlGridVert;
    tbAgriTox: TTabSheet;
    BroWser: TWebBrowser;
    procedure OKClick(Sender: TObject);
    procedure PageControlEx1Change(Sender: TObject);
  protected
    function GetModified : boolean; override;
    function getCanModify: Boolean; override;
    procedure InterpreteMessage(Wparam, LParam: Integer);override;//13.03.2012 AgroTox
  private

    { Déclarations privées }
  public
    { Déclarations publiques }
  end;


implementation

uses
  UMADTPR,UMADLogin,IdDictios,Dictios,CtnHecMat50Lib;

{$R *.DFM}
const
 urlListe='http://www.dive.afssa.fr/agritox/php/fiches.php';
 urlProduit:string='http://www.dive.afssa.fr/agritox/php/sa.php?sa=';

procedure TdetMAT.OKClick(Sender: TObject);
begin
  inherited;
  if MADTPR.MAT.Modified then
  begin
       MADTPR.MAT.TransferToDataset (MADTPR.BMAT);
  end;
  MADTPR.MAT.Store;
// Mise à jour du dictionnaires
  Dictios.CreateNewItem (idDic[didicMatiereActive],MADTPR.MAT.Identobj,MADTPR.MAT.Nom,'');
end;

procedure TdetMAT.PageControlEx1Change(Sender: TObject);
var
 aux:string;
begin
  inherited;
  if (MADTPR.MAT.Code_AgriTox>0) then
  aux:=urlProduit+intToStr(MADTPR.MAT.Code_AgriTox) else
  aux:=urlListe;
  Browser.Navigate(aux);
end;



function TdetMAT.GetModified : boolean;
begin
  Result := MADTPR.MAT.OneModified;
end;

function TDetMAT.getCanModify: Boolean;
begin
  Result := MADLogin.IsAdministrateur;
end;

{ TRT DES MESSAGES}
procedure TDetMAT.InterpreteMessage(Wparam,LParam:Longint);
begin
     //attendre
     if (PageControlEx1.activePage=tbAgriTox) then
     begin
        PageControlEx1Change(nil);
     end;
     inherited;
end;

end.
