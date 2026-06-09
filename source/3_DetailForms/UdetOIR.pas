{ 13/08/2010 22:14:39 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 30/08/2005 11:25:19 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 01/06/2005 15:40:41 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 28/01/2005 10:38:40 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
unit UdetOIR;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UADETFORM, IniManager, ComCtrls, ToolWin, DBCtrls, StdCtrls, Wizard,
  ExtCtrls, Grids, DBGrids, dbGridPlus,
  Db, HeCtn, CtnHecOir50Lib,UrecepOIR,UMessages,
  JvDBControls,
  JPSplitr,
  dbgridsVert, dbGridVertPlus, JvExDBGrids, JvDBGrid;

type
  TDetOIR = class(TADetSimple)
    MOIR: TMasterCtnHECOIR50;
    LOIR: TCtnObjectList;
    OIR: TCtnHECOIR50;
    SetOIR: TCtnDataSet;
    SOIR: TDataSource;
    Panel1: TPanel;
    Navy: TDBNavigator;
    GrCaract: TDBControlGrid;
    Gr1: TDBControlGridVert;
    JPSplitter1: TJPSplitter;
    procedure VoirTexteClick(Sender: TObject);
    procedure OKClick(Sender: TObject);
    procedure NavyBeforeAction(Sender: TObject; Button: TNavigateBtn);
  private
    { Déclarations privées }
    recepOIR : TRecepOir;
  protected
    procedure InterpreteMessage(WParam,Lparam:Longint); override;
    function GetModified : boolean; override;
  public
    { Déclarations publiques }
  end;


implementation

uses
  UMAD,UExpertOIR;

const
  DefaultRowCount : Integer = 50;//Nb lignes pour la grille...

{$R *.DFM}

procedure TDetOIR.InterpreteMessage(WParam, Lparam: Integer);
begin
  MOIR.ClearContent;
  case Wparam of
   wpDetruitRecepOIR :
     begin
       if Assigned(RecepOIR) Then
          recepOIR.Close;
       MOIR.IdentObj := MAD.BIB.IdentOBj;
       MOIR.ObjectItems[SetOIR.RecNO-1].CopyContentfrom(recepOIR.OIRTmp);
     end;

   WpChargeBlocDefEssai:
     begin
       MOIR.IdentObj := MAD.BIB.IdentOBj;
       try
         Moir.LOAD;
       except;
         Showmessage('Pas de modalités semis pour cet essai.');
         exit;
       end;
     end;
   end; //case of
end;


procedure TDetOIR.VoirTexteClick(Sender: TObject);
var
  nbCol,nblig:Integer;

begin
  nblig := DEFAULTROWCOUNT;
  if (self.Oir.IdentObj<>'') then
     begin
       if not Assigned (recepOIR) then
          RecepOIR := TRecepOir.Create(self);
       recepOIR.oirTmp.CopyContentFrom (MOIR.ObjectItems[SetOIR.RecNO-1] as TCustCtnHecoir50);
       nbCol:=(MOIR.ObjectItems[SetOIR.RecNO-1] as TCustCtnHecoir50).NBREPETITIONS+1;
       nbLig:=(MOIR.ObjectItems[SetOIR.RecNO-1] as TCustCtnHecoir50).NBPLANTES+1;
       if (nbCol<1) then
          begin
            ShowMessage('Vous n''avez pas précisé le nombre de répétitions.');
            exit;
          end;
       recepOir.gr.Colcount := NbCol;
       recepOIR.gr.fixedCols := 1;
       recepOIR.FormStyle := fsStayOntop;
       Recepoir.BorderStyle := bsnone;
       RecepOIR.Parent := Application.MainForm;
       RecepOir.Align := alClient;
       RecepOir.show;
       RecepOIR.Gr.Align := alClient;
     end;
end;

procedure TDetOIR.OKClick(Sender: TObject);
begin
  inherited;
  Moir.Store;
end;

function TdetOIR.GetModified : boolean;
begin
  Result := MOIR.OneModified;
end;

procedure TDetOIR.NavyBeforeAction(Sender: TObject; Button: TNavigateBtn);
var
  Expert : TExpertOIR;
  Obj : TCustCtnHecoir50;

begin
  inherited;
  case Button of
    Nbdelete :
      begin
        try
          TDBNavigator(sender).Datasource.Dataset.Delete;
        except
        end;
        abort;
      end;
     NbInsert :
      begin
        try
          GrCaract.UnselectAll;
          Expert := TExpertOIR.Create (self);
          try
            with Expert do
            begin
              OIR.DateSemis := Now;
              OIR.DateComptage := Now;
              OIR.NBPLANTES := DEFAULTROWCOUNT;
            end;
            Expert.ShowModal;
            if Expert.ModalResult = mrOk then
               begin
                 TDBNavigator(sender).Datasource.Dataset.Append;
                 if setOIR.State = dsInsert then
                    Obj := setOIR.InsertedObject as TCustCtnHecOIR50
                  else
                    Obj := (LOIR.ObjectItems[SetOIR.RecNo-1] As TCustCtnHecOIR50);
                 with Expert.OIR do
                 begin
                   Obj.IDSEMOIR := IDSEMOIR;
                   Obj.OPTIONSEMOIR := OPTIONSEMOIR;
                   Obj.SEMENCE := SEMENCE;
                   Obj.VITESSE := VITESSE;
                   Obj.DISTSEMIS := DISTSEMIS;
                   Obj.DATESEMIS := DateSemis;
                   Obj.DATECOMPTAGE := DATECOMPTAGE;
                   Obj.NBREPETITIONS := NBREPETITIONS;
                   Obj.NBPLANTES := NBPLANTES;
                 end;
                 TDBNavigator(sender).Datasource.Dataset.Post;
               end;
          finally
            Expert.Free;
          end;
        except
        end;
       Abort;
     end;
  end;
end;

end.
