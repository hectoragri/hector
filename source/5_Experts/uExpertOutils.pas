{ 27/03/2014 22:52:36 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 11/02/2014 21:31:25 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 11/02/2014 21:18:10 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 31/01/2014 20:00:51 (GMT+1:00) > [escriou2] checked in   }
{ 09/06/2013 16:29:26 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 31/01/2010 23:03:43 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.1.101)  }
unit uExpertOutils;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, UAEXPERT, IniManager, ComCtrls, Buttons, ToolWin, Wizard, ExtCtrls,
  Grids, dbgridsVert, dbGridVertPlus, DB, HeCtn, Dictios, Informations,
  CtnHecOUTIL50Lib;

type
  TExpertOutils = class(TAexpert)
    grOUT: TDBControlGridVert;
    setOUT: TCtnDataSet;
    sOUT: TDataSource;
    OUTIL: TCtnHECOUT50;
    DUT: TCtnHECDUT50;
    LOUT: TCtnObjectList;
    setDUT: TCtnDataSet;
    sDUT: TDataSource;
    procedure FormCreate(Sender: TObject);
    procedure btn_okClick(Sender: TObject);
    procedure grOUTCloseUp(Sender: TObject; FieldName: string);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;


implementation

{$R *.dfm}
uses
  CtnDBTools,uMadOutils,IdDictios;

procedure TExpertOutils.btn_okClick(Sender: TObject);
var
 idDico : longint;
 rn:integer;

begin
  inherited;
  OUTIL.post;
  OUTIL.IdentObj := 'REFERENC';
  OUTIL.IdObjLoc := OUTIL.GetNewId;
  OUTIL.IdObj := OUTIL.IdObjLoc;
  OUTIL.Store;
  try
      MadOutils.BOUTils.close;
      MadOutils.BOUTils.Open;
      MadOutils.BOUTils.locate('IDENTOBJ;IDOBJLOC',VarArrayOf([OUTIL.IdentObj,OUTIL.IdObjLoc]),[]);
      MadOutils.OUTILS.IdentObj := OUTIL.IdentObj;
      MadOutils.OUTILS.Load;
  except
  end;

end;

procedure TExpertOutils.FormCreate(Sender: TObject);
begin
  inherited;
  ConfirmCancel := false;
end;

procedure TExpertOutils.grOUTCloseUp(Sender: TObject; FieldName: string);
begin
  inherited;
(*
  if (DID.Famille <> '') then
     Btn_OK.Enabled := true
   else
     Btn_OK.Enabled := false;
*)
  if OUTIL.IDTYPEOUTIL<>0 then
     btn_ok.Enabled := True;
end;

end.
