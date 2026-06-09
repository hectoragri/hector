{ 02/12/2016 19:44:14 (GMT+1:00) > [escriou3] checked in \\(Checked out to 10.188.171.236)  }
{ 14/07/2015 23:16:32 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.62.22)  }
{ 10/07/2015 23:22:38 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.62.22)  }
{ 08/07/2015 22:55:14 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.63.46)  }
{ 02/07/2015 23:11:59 (GMT+2:00) > [escriou2] checked in   }
{ 26/10/2010 00:06:17 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 13/06/2010 00:43:54 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{$include Directives.pas}
unit UExpertDic_items;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UAEXPERT, ComCtrls, Buttons, ToolWin, Wizard, ExtCtrls, Db, HeCtn,
  CtnDept_betteraveLib, Grids, dbgridsVert, dbGridVertPlus, StdCtrls,CtnDBTools,
  IniManager, FIBDataSet, pFIBDataSet, Vcl.DBGrids;

type
  TExpertDic_items = class(TAexpert)
    Label1: TLabel;
    ref: TCtnDept_betterave;
    Memo: TMemo;
    det: TCtnDept_betterave_detail;
    procedure btn_okClick(Sender: TObject);
  private
		{ Déclarations privées}
	public
    { Déclarations publiques}
  end;


implementation

{$R *.DFM}

uses
	 UMADLookup,UMadLogin, constantes,
   Dictios,IDDictios,uMadDepartements,
   CtnSysTools,CtnMathTools;

procedure TExpertDic_items.btn_okClick(Sender: TObject);
var
  i,j : Integer;
  s : string;
  lc : TStringList;

  function CreateCode : string;
  begin
    ref.LoadResult := True;
    while ref.LoadResult do
    begin
      ref.Departement := RandomStr (2);
      Result := ref.Departement;
      ref.Locate('departement');
    end;
  end;


begin
  lc := TStringList.Create;
  try
    lc.Delimiter := #9;
    lc.StrictDelimiter := True;
    lc.DelimitedText := Memo.Lines[0];
//    if AnsiSameStr(lc[0],'departement') then
    if lc.Count=1 then
       begin
          for i := 1 to Memo.Lines.count-1 do
          begin
            s := Memo.Lines[i];
            if s <> '' then
               begin
                 ref.Nom := s;
                 ref.Locate ('nom');
                 if not ref.LoadResult then
                    begin
                      ref.Departement := CreateCode;
                      ref.Nom := s;
                      ref.Store;
                    end;
               end;
          end;
       end
     else
       begin
          MadDepartements.Importer (Memo.Lines.Text,true,nil,#9,false);

       end;
  finally
    lc.Free;
  end;
	inherited;
end;


end.
