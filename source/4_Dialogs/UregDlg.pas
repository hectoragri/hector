{$include Directives.pas}
unit UregDlg;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UADLGFORM, ComCtrls, ToolWin, StdCtrls, Wizard, ExtCtrls, Db, HeCtn,
  UMADTemp,CtnHecBib50Lib, DBCtrls, CtnHecIde50Lib, Grids, DBGrids,
  IniManager, ImgList;

type
  TRegDLG = class(TADlgForm)
    setBIB: TCtnDataSet;
    SBIB: TDataSource;
    ide: TCtnHECIDE50;
    look: TDBLookupComboBox;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure OKClick(Sender: TObject);
    procedure NOClick(Sender: TObject);
    procedure SBIBDataChange(Sender: TObject; Field: TField);
    procedure ideModify(Sender: TObject; Status: Byte);
    procedure FormShow(Sender: TObject);
  private
    { Déclarations privées}
   MADTemp : TMADTemp;
  public
    { Déclarations publiques}
     ValToc:Integer;
  end;


implementation

{$R *.DFM}

Uses UMADREG;

procedure TRegDLG.FormCreate(Sender: TObject);
begin
  inherited;
  MADTemp := TMADTemp.Create (self);
  MadTemp.BibREG.Active := true;
  setBIB.Active := true;
  Look.ListSource := MadTemp.SbiBREG;
end;

procedure TRegDLG.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  MADtemp.free;
end;

procedure TRegDLG.OKClick(Sender: TObject);
begin
  inherited;
  With ide do
  begin
    Annee := inttostr (MADTemp.Bibreg.fieldbyname('annee').asinteger);
    Identobj := madREG.reg.IdentObj;
  end;
  modalresult:=MrOK;
end;

procedure TRegDLG.NOClick(Sender: TObject);
begin
  inherited;
  modalResult:=MrCancel;
end;

procedure TRegDLG.SBIBDataChange(Sender: TObject; Field: TField);
begin
  inherited;
  if Ide.Idobjessai <> '' then
     OK.enabled := true
   else
     OK.Enabled := false;
end;

procedure TRegDLG.ideModify(Sender: TObject; Status: Byte);
begin
  inherited;
  OK.Enabled := true;
end;

procedure TRegDLG.FormShow(Sender: TObject);
begin
  inherited;
  with MadTemp.BibREG do
  begin
    close;
{$ifdef UseFIBFibPlus}
    Params.ByName['codeProtocole'].AsString := intToStr(ValToc);
    Params.ByName['Annee'].AsString := MadREG.Reg.Annee;
{$endif}
    Open;
  end;
end;

end.
