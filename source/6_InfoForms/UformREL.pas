{ 24/08/2005 15:16:43 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 13/04/2005 18:28:29 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
unit UformREL;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  uaForm,UADetInfo,ComCtrls, ToolWin, DBCtrls, StdCtrls, Wizard, ExtCtrls, Db,
  HeCtn, CtnHecRel50Lib, Grids, dbgridsVert, dbGridVertPlus,umessages,
  Constantes,IniManager, Informations;

type
  TFormREL = class(TADetInfo)
    Gr: TDBControlGridVert;
    REL: TCtnHECREL50;
    setREL: TCtnDataSet;
    SREL: TDataSource;
  Protected
    Procedure SetLectureSeule(Value:Boolean);Override;
  private
    { Déclarations privées}
  public
    { Déclarations publiques}
  end;


implementation

{$R *.DFM}
 USES
    UMAP;
 { TFormREL }

procedure TFormREL.SetLectureSeule(Value: Boolean);
begin
  Inherited;
  Gr.ReadOnly:=Value;
end;



initialization
  RegisterInformationForm (IdInfoReliquatAzote,TFormREL,tfpetit,'REL',TCtnHecREL50);
finalization
  UnRegisterInformationForm (IDInfoReliquatAzote);
end.
