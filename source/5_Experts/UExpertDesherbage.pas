{ 08/01/2004 19:00:01 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 07/01/2004 15:11:18 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{$include directives.pas}
unit UExpertDesherbage;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UAEXPERT, IniManager, ComCtrls, Buttons, ToolWin, Wizard, ExtCtrls,
  Grids, dbgridsVert, dbGridVertPlus, Db, HeCtn, CtnHecBetDes50Lib;

type
  TExpertDESH = class(TAexpert)
    BETDES: TCtnHECBETDES50;
    setBETDES: TCtnDataSet;
    SBETDES: TDataSource;
    grTraitement: TDBControlGridVert;
    procedure btn_okClick(Sender: TObject);
    procedure grTraitementCloseUp(Sender: TObject; FieldName: String);
    procedure FormShow(Sender: TObject);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;


implementation

uses
  UMADLogin,uMadLoginHector,
  UMADDesh,DictiosCtrls,CtnSysTools,CtnDbTools;

{$R *.DFM}

procedure TExpertDESH.btn_okClick(Sender: TObject);
begin
  inherited;
//  BETDES.IdentObj := PadChRightStr(intToStr (CreateIdCtnObject(BETDES)),'0',8);
  BETDES.IdentObj := PadChRightStr(intToStr (_CreateAutoIncIdRecord (BETDES.UseSoapAccess, 'HECPRO50')),'0',8);
  BETDES.IDAUTEUR := MADLogin.IdUtilisateur;
  BETDES.IDOBJLOC := 333;
  BETDES.IDQUESTIONNAIRE := 333;
  BETDES.CodeRegion := (MADLogin as TMadLoginHector).CodeRegion;
  if BETDES.CodeRegion ='X' then
     BETDES.CodeRegion := 'P';

  TransactionActive( MADDesh.BDESH.Transaction);
  MADDesh.BDESH.Insert;
  BETDES.TransferToDataSet(MADDesh.BDESH);
{$ifdef UseFIBFibPlus}
  try
    try
//      MADDesh.BDESH.ApplyUpdates;
    except
      TransactionRollback (MADDesh.BDESH.Transaction);
      TransactionActive(MADDesh.BDESH.Transaction);
      Abort
    end;
//    MADDesh.BDESH.Transaction.CommitRetaining;
  except
  end;
{$endif}

  BETDES.Store;
end;

procedure TExpertDESH.grTraitementCloseUp(Sender: TObject; FieldName: String);
begin
  inherited;
  if (AnsiComparetext (FieldName,'Idtribu') = 0) or
     (AnsiComparetext (FieldName,'IdTraitement') = 0) then
     begin
       if Sender is TDBDicComboBox then
          TDBDicComboBox(Sender).UpdateData(Sender);
       if (BETDES.IdTribu <> 0) and (BETDES.IdTraitement <> 0) then
          btn_ok.Enabled := true;
     end;
end;

procedure TExpertDESH.FormShow(Sender: TObject);
begin
  inherited;
  BETDES.DateCreation := date;
end;

end.
