{ 20/04/2013 10:11:58 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.100.11)  }
{ 17/04/2013 19:08:01 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.190.147)  }
{ 03/08/2004 16:25:00 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit UQueryEXPDlg;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UADLGFORM, ComCtrls, ToolWin, StdCtrls, Wizard, ExtCtrls,
  IniManager, ImgList, AdvCombo, Lucombo, HistoryCombo;

type
  // {$DEFINE PROVISOIRE}

  TQueryEXPDlg = class(TADlgForm)
    QueryActive: TCheckBox;
    edtRechercheLibre: TMemo;
    Label2: TLabel;
    rgTypeQuery: TRadioGroup;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure OKClick(Sender: TObject);
    procedure RequeteActiveClick(Sender: TObject);
		procedure QueryActiveClick(Sender: TObject);
    procedure edtRechercheLibreKeyPress(Sender: TObject; var Key: Char);
    procedure rgTypeQueryClick(Sender: TObject);
  private
		{ Déclarations privées }
		procedure synchrocontrols;
	public
		{ Déclarations publiques }
		FQueryActive  : boolean;
		FQueryChanged : boolean;
	end;

const
  EXPSectiondlg = 'QUERYEXP';

implementation

{$R *.DFM}

uses
  ControlTools,CtnSysTools;


procedure TQueryEXPDlg.FormShow(Sender: TObject);
begin
  with IniDlg do
  TRY  {Lecture ds INI}
		QueryActive.checked :=readValueAsBoolean(EXPSectiondlg,'QueryActive',fQueryActive);
		FqueryActive:=QueryActive.checked;
    FQueryChanged:=ReadValueAsBoolean(EXPSectiondlg,'Changed',FQueryChanged);
    edtRechercheLibre.Text:=readValue(EXPSectiondlg,'edtRechercheLibre',edtRechercheLibre.Text);
		rgTypeQuery.ItemIndex:= ReadValueAsInteger(EXPSectiondlg,'rgTypeQuery',rgTypeQuery.ItemIndex);
		synchrocontrols;
	except
  end;
  inherited;
end;


procedure TQueryEXPDlg.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  with IniDlg do
  TRY  {Ecriture ds INI}
    WriteValueAsBoolean(EXPSectiondlg,'QueryActive',fQueryActive);
    WriteValueAsBoolean(EXPSectiondlg,'Changed',FQueryChanged);
		WriteValue(EXPSectiondlg,'edtRechercheLibre',edtRechercheLibre.Text);
    WriteValueAsInteger(EXPSectiondlg,'rgTypeQuery',rgTypeQuery.ItemIndex);
  except
  end;
end;


procedure TQueryEXPDlg.edtRechercheLibreKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  FQueryChanged:=true;
end;


procedure TQueryEXPDlg.OKClick(Sender: TObject);
begin
  if (QueryActive.Checked <> FQueryActive) then FQueryChanged := true;
	inherited;
end;


procedure TQueryEXPDlg.QueryActiveClick(Sender: TObject);
begin
  inherited;
	FQueryActive:=Queryactive.Checked;
	synchrocontrols;
  FQueryChanged:=true;
end;

procedure TQueryEXPDlg.RequeteActiveClick(Sender: TObject);
begin
  inherited;
  synchrocontrols;
	FQueryChanged:=true;
end;

procedure TQueryEXPDlg.rgTypeQueryClick(Sender: TObject);
begin
  inherited;
  FQueryChanged:=true;
end;

procedure TQueryEXPDlg.synchrocontrols;
begin
	edtRechercheLibre.Enabled := QueryActive.checked;
	label2.enabled := QueryActive.checked;
end;


end.
