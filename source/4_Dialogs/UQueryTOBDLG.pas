{ 04/02/2015 09:38:02 (GMT+1:00) > [escriou2] checked in   }
{ 16/02/2005 17:30:10 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 03/08/2004 16:30:20 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit UQueryTOBDLG;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UADLGFORM, ComCtrls, ToolWin, StdCtrls, Wizard, ExtCtrls, DictiosCtrls,
  ImgList, IniManager, AdvCombo, Lucombo, HistoryCombo;

type
  TQueryTOBDlg = class(TADlgForm)
    lbObtenteur: TDicComboBox;
    Label13: TLabel;
    Label15: TLabel;
    lbDistributeur: TDicComboBox;
    QueryActive: TCheckBox;
    chkInscrite: TCheckBox;
    Annees: THistoryComboBox;
    Label2: TLabel;
    Label1: TLabel;
    procedure OKClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Déclarations privées}
  public
    { Déclarations publiques}
    FQueryActive : boolean;
    FQueryChanged : boolean;
    FIdObtenteur : integer;
    FIdDistributeur : integer;
    FInscrite : boolean;
    FAnnees : string;
  end;

const
  TOBSectiondlg = 'QUERYTOB';

implementation

{$R *.DFM}

uses
  ControlTools,UMADTOB,IniFiles,CtnSysTools;

procedure TQueryTOBDlg.OKClick(Sender: TObject);
begin
  FQueryChanged := false;
  if (QueryActive.Checked <> FQueryActive) or
     (lbObtenteur.ItemID <> FIdObtenteur) or
     (chkInscrite.Checked <> FInscrite) or
     (Annees.Text <> FAnnees) or
     (lbDistributeur.ItemID <> FIdDistributeur) then
     begin
       FQueryChanged := true;
     end;

  inherited;
end;

procedure TQueryTOBDlg.FormShow(Sender: TObject);
begin
  with IniDlg do
  TRY  {Lecture ds INI}
    QueryActive.checked :=readValueAsBoolean(TOBSectiondlg,'QueryActive',fQueryActive);
    FQueryChanged:=ReadValueAsBoolean(TOBSectiondlg,'Changed',FQueryChanged);

    lbObtenteur.ItemID := ReadValueAsInteger(TOBSectiondlg,'Obtenteur',lbObtenteur.ItemId);
    lbDistributeur.ItemID := ReadValueAsInteger(TOBSectiondlg,'distributeur',lbDistributeur.ItemID);
    chkInscrite.Checked := ReadValueAsBoolean(TOBSectiondlg,'inscrite',chkInscrite.checked);
    Annees.Text := ReadValue(TOBSectiondlg,'Années',Annees.Text);
    FIdObtenteur := lbObtenteur.ItemID;
    FIdDistributeur := lbDistributeur.ItemID;
    FInscrite := chkInscrite.Checked;
    FAnnees := Annees.Text;
  except
  end;
  inherited;
end;

procedure TQueryTOBDlg.FormClose(Sender: TObject;  var Action: TCloseAction);
begin
  inherited;
  with IniDlg do
  TRY  {Ecriture ds INI}
    writeValueAsInteger(TOBSectiondlg,'obtenteur',lbObtenteur.ItemId);
    WriteValueAsInteger(TOBSectiondlg,'Distributeur',lbDistributeur.ItemID);
    WriteValueAsBoolean(TOBSectiondlg,'inscrite',chkInscrite.Checked);
    WriteValueAsBoolean(TOBSectiondlg,'QueryActive',QueryActive.Checked);
    WriteValueAsBoolean(TOBSectiondlg,'Changed',FQueryChanged);
    WriteValue(TOBSectiondlg,'Années',Annees.Text);
  except
  end;
end;

procedure TQueryTOBDlg.FormKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
//
end;

end.
