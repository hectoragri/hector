{ 30/08/2005 10:57:10 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
unit UdetADR;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UADETFORM, ComCtrls, ToolWin, DBCtrls, StdCtrls, Wizard, ExtCtrls, Grids,
  dbgridsVert, dbGridVertPlus, IniManager;

type
  TDetADR = class(TADetSimple)
    GrAdrExP: TDBControlGridVert;
    procedure NOClick(Sender: TObject);
    procedure OKClick(Sender: TObject);
    procedure GrAdrExPRowExit(Sender: TObject);
    procedure Toolbutton1Click(Sender: TObject);
    procedure ToolButton2Click(Sender: TObject);
    procedure ToolButton3Click(Sender: TObject);
  Protected
    function GetModified : boolean; override;
  private
    { Déclarations privées}

  public
    { Déclarations publiques}
  end;



implementation

{$R *.DFM}

uses
  UMADAdr, UMAD;

(*
Var_adresse = "1, rue de la halle"
Var_code_postale = 50500 (numérique ou chaine de caractères)
Var_ville = "Carentan"

Il ne reste qu'à ouvrir la page GoogleMaps avec en paramètre l'adresse complète :


http://maps.google.fr/maps?f=q&hl=fr&q=" + [Var_adresse] + ",+" + [Var_code_postale] + "+" + [Var_ville]

procedure Search(const Adresse : string; const CP : string;
  const Ville : string);
var URL : string;
begin
  URL := 'http://maps.google.fr/maps?f=q&hl=fr&q=';
  URL := URL + Adresse + ' ,+ ' + CP + '+' + Ville;
  ShellExecute(GetDesktopWindow(), 'open', PChar(URL),
    nil, nil, SW_SHOWNORMAL);
end;

*)

function TdetADR.GetModified : boolean;
begin
  Result := MADAdr.ADRBAseAdresses.OneModified;
end;

procedure TDetADR.NOClick(Sender: TObject);
begin
  inherited;
  MADAdr.BADR.AfterScroll(MAdAdr.Badr);
end;

procedure TDetADR.OKClick(Sender: TObject);
begin
  inherited;
  with MadAdr do
  begin
    ADRBaseAdresses.TransferToDataSet(BADR);
    MAD.Store (AdrBaseAdresses);
  end;
end;

procedure TDetADR.GrAdrExPRowExit(Sender: TObject);
begin
  inherited;
  OnCtnObjectChange(sender,2);
  if OK.enabled then  No.enabled:=true;
end;


procedure TDetADR.Toolbutton1Click(Sender: TObject);
begin
  inherited;
  Sendmessage(GradrExp.Handle,WM_CUT,0,0);
end;

procedure TDetADR.ToolButton2Click(Sender: TObject);
begin
  inherited;
  Sendmessage(GradrExp.Handle,WM_COPY,0,0);
end;

procedure TDetADR.ToolButton3Click(Sender: TObject);
begin
  inherited;
  Sendmessage(GradrExp.Handle,WM_PASTE,0,0);
end;

end.
