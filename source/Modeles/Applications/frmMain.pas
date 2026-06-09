unit frmMain;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UAMAIN, PanelManager, ComCtrls, dfsStatusBar, ExtCtrls, dfsSplitter,
  PageControlEx,br,det, IniManager;

type
  TfrmPrincipale = class(TAMain)
    TreeView1: TTreeView;
    IniManager: TIniManager;
    procedure FormShow(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;

var
  frmPrincipale: TfrmPrincipale;

implementation

uses UMap,USplash;

{$R *.DFM}

procedure TfrmPrincipale.FormShow(Sender: TObject);
begin
  inherited;
  try
    IniManager.Open;
    PoseFenetres (TfrmBr,TfrmDet);
  finally
    FreeSplash;
  end;
end;

procedure TfrmPrincipale.FormDestroy(Sender: TObject);
begin
  Inimanager.Close;
  inherited;
end;

end.
