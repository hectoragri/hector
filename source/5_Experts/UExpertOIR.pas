{ 01/06/2005 15:40:25 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
unit UExpertOIR;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UAEXPERT, IniManager, ComCtrls, Buttons, ToolWin, Wizard, ExtCtrls, Db,
  HeCtn, CtnHecOir50Lib, Grids, dbgridsVert, dbGridVertPlus;

type
  TExpertOIR = class(TAexpert)
    GR: TDBControlGridVert;
    OIR: TCtnHECOIR50;
    setOIR: TCtnDataSet;
    SOIR: TDataSource;
    procedure FormShow(Sender: TObject);
    procedure btn_okClick(Sender: TObject);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;

implementation

{$R *.DFM}

procedure TExpertOIR.FormShow(Sender: TObject);
begin
  inherited;
  btn_ok.Enabled := true;
end;

procedure TExpertOIR.btn_okClick(Sender: TObject);
begin
  if setOIR.state in [dsedit] then
     setOIR.Post;
  if OIR.NBREPETITIONS = 0 then
     begin
       ShowMessage ('Vous n''avez pas mentionné les répétitions');
       exit;
     end;

  inherited;
end;

end.
