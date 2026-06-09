{ 16/04/2013 23:12:57 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 05/01/2011 23:26:46 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 04/01/2011 22:51:10 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 30/12/2010 18:58:25 (GMT+1:00) > [escriou2 on B39GK4J_HE] checked in   }
{ 03/08/2004 16:25:00 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit UQueryPARDlg;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UADLGFORM, ComCtrls, ToolWin, StdCtrls, Wizard, ExtCtrls,
  IniManager, ImgList, AdvCombo, Lucombo, HistoryCombo;

type
  TQueryPARDlg = class(TADlgForm)
    QueryActive: TCheckBox;
    Label2: TLabel;
    Annees: THistoryComboBox;
    edtRechercheLibre: TMemo;
    Label1: TLabel;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure OKClick(Sender: TObject);
    procedure FormKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure QueryActiveClick(Sender: TObject);
  private
    { Déclarations privées }
		FAnnees : string;
		fRechercheLibre :string;
		procedure synchroControls;
  public
		{ Déclarations publiques }
		FQueryActive : boolean;
		FQueryChanged : boolean;
  end;

const
  PARSectionDlg = 'QUERYPAR';

implementation

{$R *.DFM}

uses
  ControlTools,CtnSysTools;

procedure TQueryPARDlg.FormKeyUp(Sender: TObject; var Key: Word;  Shift: TShiftState);
begin
  if Key = vk_return then
    OKClick(Sender)
  else
    inherited;
end;

procedure TQueryPARDlg.FormShow(Sender: TObject);
begin
  with IniDlg do
  TRY  {Ecriture ds INI}
    {Taille et position fenêtre}
		Annees.Text := ReadValue(PARSectionDlg,'Années',Annees.Text);
		edtRechercheLibre.Lines.Text := ReadValue(PARSectionDlg,'rechercheLibre',edtRechercheLibre.Lines.Text);
		FQueryActive := QueryActive.Checked;
		fRechercheLibre := edtRechercheLibre.Lines.Text;
		synchroControls;
  except
  end;
  inherited;
  FQueryChanged := false;
end;

procedure TQueryPARDlg.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  with IniDlg do
  TRY  {Ecriture ds INI}
    {Taille et position fenêtre}
    WriteValueAsBoolean(PARSectionDlg,'QueryActive',QueryActive.Checked);
    WriteValueAsBoolean(PARSectionDlg,'Changed',FQueryChanged);
		WriteValue(PARSectionDlg,'Années',Annees.Text);
		WriteValue(PARSectionDlg,'recherchelibre',edtRechercheLibre.text);
  except
  end;
end;

procedure TQueryPARDlg.OKClick(Sender: TObject);
begin
  FQueryChanged := false;
  if (QueryActive.Checked <> FQueryActive) or
     (Annees.Text <> FAnnees) or
		 (edtRechercheLibre.Lines.Text <> fRechercheLibre) then
		 begin
			 FQueryChanged := true;
     end;
  inherited;
end;


procedure TQueryPARDlg.QueryActiveClick(Sender: TObject);
begin
  inherited;
  SynchroControls;
end;

procedure TQueryPARDlg.synchroControls;
begin
		FQueryActive := QueryActive.Checked;
		edtRechercheLibre.Enabled := QueryActive.Checked;
		Label1.Enabled := edtRechercheLibre.Enabled;
		Label2.Enabled := edtRechercheLibre.Enabled;
		Annees.Enabled := edtRechercheLibre.Enabled;
		if FqueryActive then activeControl:=edtRechercheLibre;
end;

end.
