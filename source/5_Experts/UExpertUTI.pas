{ 14/09/2016 22:40:57 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 14/09/2016 20:37:59 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 16/03/2014 20:07:26 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 16/03/2014 19:39:47 (GMT+1:00) > [escriou2] checked in   }
{ 03/09/2013 11:02:42 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.190.140)  }
{ 07/04/2010 20:55:25 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 13/06/2003 13:23:44 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
{ 22/05/2003 15:19:03 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
{$include Directives.pas}
unit UExpertUTI;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UAEXPERT, ComCtrls, Buttons, ToolWin, Wizard, ExtCtrls, HeCtn,
  Db, Grids, dbgridsVert, dbGridVertPlus, StdCtrls,
  IniManager, CtnHecRam50Lib;

type
  TExpertUTI = class(TAexpert)
    SetUTI: TCtnDataSet;
    SUTI: TDataSource;
    gr: TDBControlGridVert;
    UTI: TCtnHecUti50;
    procedure grExit(Sender: TObject);
    procedure btn_okClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Déclarations privées }
    function CanValidate : boolean;
  public
    { Déclarations publiques }
  end;


implementation

{$R *.DFM}

Uses
  UMADUtilisateur,
  dictios,CtnDbTools,IdDictios;

{ TExpertSTM }

function TExpertUTI.CanValidate: Boolean;
begin
  result := false;

  result := true;
end;

procedure TExpertUTI.grExit(Sender: TObject);
begin
  inherited;
  Btn_OK.enabled := CanValidate;
end;

procedure TExpertUTI.btn_okClick(Sender: TObject);
var
  utiTmp : TCtnHecUti50;

begin
  UTI.Application := 'HECTOR';
  UTI.IdUtilisateur := Dictios.CreateNewItem (IdDic[diDicListeUtilisateursHector],0,UTI.Utilisateur,'');
  UTI.IdUser := UTI.IdUtilisateur;

  // verifie si existe
  utiTmp := TCtnHecUti50.CreateWithDataset(self);
  try
    utiTmp.CopyContentFrom(uti);
    utiTmp.Locate('utilisateur;appli');
    if utiTmp.LoadResult then
         ShowMessage ('l''Utilisateur existe déjà !')
       else
         begin
           uti.IdUtilisateur := CreateIdCtnObject (uti);
           uti.IdUser := uti.IdUtilisateur;
           UTI.Store;
         end;
  finally
    utiTmp.Free;
  end;


 TransactionActive(MADUtilisateur.BUTI.Transaction);

  MADUtilisateur.BUTI.Insert;
  UTI.TransferToDataSet(MADUtilisateur.BUTI);
  try
//    MADTEO.BSTM.ApplyUpdates;
  except
     Exit;
  end;
  MADUtilisateur.BUTI.Transaction.CommitRetaining;
  inherited;
end;

procedure TExpertUTI.FormCreate(Sender: TObject);
begin
  inherited;
  ConfirmCancel := false;
end;

procedure TExpertUTI.FormShow(Sender: TObject);
begin
  inherited;
  // active les champs readonly
  gr.ColumnReadOnly['utilisateur'] :=false;
end;

end.
