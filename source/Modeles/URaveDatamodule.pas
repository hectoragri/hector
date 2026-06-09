{ 22/11/2011 22:28:59 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 22/11/2011 22:12:57 (GMT+1:00) > [escriou2] checked in   }
unit URaveDatamodule;
 {Module ancêtre pour les nouveaux rapports RAVEREPORT 24.11.2011}


interface

uses
  SysUtils, Classes, RpRenderPrinter, RpRenderCanvas,
  RpRenderPreview, RpRender, RpRenderRTF, RpDefine, RpRave;

type

  TRaveDM = class(TDataModule)
    RAPPORT: TRvProject;
    RvRenderRTF: TRvRenderRTF;
    RvRenderPreview: TRvRenderPreview;
    RvRenderPrinter: TRvRenderPrinter;
  private
    { Déclarations privées }
  protected
     FReportFile : String;//Fichier .rav avec le modèle de rapport
     procedure preparerapport; virtual; //Connecte, met les queries et effectue le reporting
  public
    { Déclarations publiques }
  end;


implementation


{$R *.dfm}

{ TRaveDM }

procedure TRaveDM.preparerapport;
begin

end;

end.
