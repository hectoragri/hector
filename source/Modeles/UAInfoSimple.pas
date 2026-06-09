unit UAInfoSimple;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UADETFORM, Grids, dbgridsVert, dbGridVertPlus, ComCtrls, ToolWin,
  DBCtrls, StdCtrls, Wizard, ExtCtrls;

type
  TAinfoForm = class(TAdetSimple)
    Gr: TDBControlGridVert;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Déclarations privées}
  public
    { Déclarations publiques}
  end;

var
  AinfoForm: TAinfoForm;

implementation

{$R *.DFM}

procedure TAinfoForm.FormShow(Sender: TObject);
begin
  inherited;
  IF parent<>NIL THEN gr.ReadOnly:=FALSE;
end;

procedure TAinfoForm.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  GR.ReadOnly:=TRUE;
end;

end.
