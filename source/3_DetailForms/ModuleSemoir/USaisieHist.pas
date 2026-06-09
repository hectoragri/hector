{ 13/05/2005 14:07:00 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 31/01/2005 11:43:00 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 17/05/2004 11:56:09 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit USaisieHist;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, Grids, Ctngrids,
  UCapsule, Spin,umad, Db,
  CtnSysTools,Dictios,IdDictios, HeCtn, CtnHecOir50Lib;

type
  TSaisieHist = class(TForm)
    Panel1: TPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    gr: TCtnStringGrid;
    SpeedButton1: TSpeedButton;
    SpeedButton2: TSpeedButton;
    SpinEdit1: TSpinEdit;
    BitBtn3: TBitBtn;
    OpenDialog1: TOpenDialog;
    Label1: TLabel;
    Label2: TLabel;
    CodeEssai: TEdit;
    procedure SpeedButton1Click(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
    procedure SpinEdit1Change(Sender: TObject);
    procedure SpinEdit1KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
  private
    { Déclarations privées }
    Procedure NuGrid;
    procedure ReadHistFromTxtFile(Filename: STRING);
   public
    { Déclarations publiques }
      OirPtr:TctnHECOIR50;
      auxilliaire:TCapsVector;
  end;


implementation

{$R *.DFM}

Function Question(Const St:String):BOOLEAN;
Begin
   Result:=false;
   If messageDlg(st,MtConfirmation,[MbYes,MbNo],0)<>MrYes then exit;
   Result:=True;
End;


procedure TSaisieHist.SpeedButton1Click(Sender: TObject);
begin
   Gr.RowCount:=Gr.RowCount+1;
   NuGrid;
end;

procedure TSaisieHist.SpeedButton2Click(Sender: TObject);
begin
   AuXilliaire:=TCapsVector.Create(Gr.RowCount-1);
   auxilliaire.ReadFromGridCols(Gr,1,-1);
   auxilliaire.DeleteAt(gr.Row-Gr.FixedRows,1);
   auxilliaire.WriteToGridCols( Gr,1,-1);
   auxilliaire.Free;
   Auxilliaire:=Nil;
end;

procedure TSaisieHist.SpinEdit1Change(Sender: TObject);
begin
   Gr.rowCount:=SpinEdit1.Value+Gr.FixedRows;
   NuGrid;
end;

procedure TSaisieHist.SpinEdit1KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   Gr.rowCount:=SpinEdit1.Value+Gr.FixedRows;
   NUGrid;
end;

procedure TSaisieHist.FormShow(Sender: TObject);
var
  i:integer;
begin
   IF not Assigned(Auxilliaire) then
   Gr.rowCount:=SpinEdit1.Value+Gr.FixedRows
   else
   Begin
     Gr.rowCount:=Auxilliaire.Dim+Gr.fixedRows;
     SpinEdit1.Value:=auxilliaire.Dim;
      For i:=0 TO Auxilliaire.Dim DO
      Gr.Cells[1,i+1]:=FloatTostr(Auxilliaire.V[i]);
     auxilliaire.Free;
     auxilliaire:=Nil;
   End;
   Nugrid;
   CodeEssai.Text:=Mad.BBIB.FieldByName('IdentObj').asString;

end;

procedure TSaisieHist.NuGrid;
var
  i:Integer;
begin
  If Gr.RowCount<=1 then Gr.RowCount:=2;
  Gr.FixedRows:=1;
  With Gr Do
  Begin
    Cells[0,0]:='DIST';
    Cells[1,0]:='Fréq';
    For i:=1 TO GR.RowCount-1 DO
    Cells[0,i]:=IntTostr(i-1)+' cm';
   End;
end;

procedure TSaisieHist.BitBtn1Click(Sender: TObject);
begin
   Auxilliaire:=TCapsVector.Create(GR.RowCount-GR.FixedRows);
   Auxilliaire.readFromGridCols(Gr,1,-1);
   modalResult:=MrOK;
end;

procedure TSaisieHist.FormDestroy(Sender: TObject);
begin
   OirPtr:=Nil;
   If assigned (Auxilliaire) then auxilliaire.Free;
   auxilliaire:=nil;
end;

procedure TSaisieHist.ReadHistFromTxtFile(Filename: STRING);
Const
  ChrSep:Char=#34;
  Vrgl:CHAR=#44;
var
   Canal:TextFile;
   nomessai,hlp:String;
   ligne:String;
   Lst:TstringList;
   i:integer;
   err:integer;
   qst:String;

    Function Token(VAr entree:string):string;
    var
      aux:string;
      Pe:Integer;
    Begin
        result:='';
        PE:=Pos(ChrSep,entree);
        If ((pe<>0) and (PE<3))
        then
        begin
          entree:=Copy(entree,PE+1,255);
          If Pos(ChrSep,entree)=0 then Exit;//erreur fichier
          aux:=Copy(Entree,1,Pos(ChrSep,Entree)-1);
          Entree:=Copy(Entree,Pos(ChrSep,Entree)+1,255);
        end
          Else
          Begin
            If pos(Vrgl,entree)=0 Then
            BEGIN
              exit;//Erreur fichier
            END;
             entree:=Copy(Entree,Pos(Vrgl,Entree)+1,255);
             Aux:=Copy(Entree,1,pos(Vrgl,Entree)-1);
             Entree:=Copy(Entree,Pos(Vrgl,Entree)+1,255);
          END;
        Result:=aux;
    end;

begin
   TRY
   System.Assign(Canal,FileName);
   Reset(canal);
   REPEAT
      ReadLn(Canal,ligne);
   UNTIL ((TRIM(Ligne)<>'') OR EOF(Canal));
   Hlp:=Trim(ligne);
   If hlp<>'' then
   chrSep:=Hlp[1];
  
   Nomessai:=Token(ligne);
   If Length(Nomessai)<1 then
   Begin
     Showmessage(Format('Attention : Fichier non conforme : %s',[Nomessai]));
     exit;
   End;

   If NomEssai<>OIRPtr.IDENTOBJ THEN
   Qst:=('Attention : Vous chargez un essai manuellement nommé : '+NomEssai+#10+
         'pour stocker dans l''essai HECTOR : '+OIRPTR.IDENTOBJ+#10+
         'Continuer en adoptant le nom : '+OIRPtr.IDENTOBJ+' ?');
   If Not Question(Qst) then exit;


    With OIRPtr DO
    Begin
        IdentOBJ:=NomEssai;
        Token(Ligne);//type semoir (Supprimé)
        IdSemoir:=Dictionnaires.LibelleToId(idDic[DiDicOutilsSemisBetterave],Token(Ligne),'');
        OptionSemoir:=Token(Ligne);
        Vitesse:=_str2Real(token(Ligne));
        Semence:=Token(Ligne);
        DistSemis:=strToFloat(Token(ligne));
        DateSemis:=StrToDate(Token(Ligne));
        DateComptage:=StrToDate(Token(Ligne));
    END;

    Lst:=TstringList.Create;
    Lst.Clear;
    REPEAT
       ReadLn(Canal,ligne);
       Lst.Add(Ligne);
    Until EOF(canal);
     GR.rowCount:=Gr.Fixedrows+Lst.count;
     Spinedit1.Value:=Lst.Count;
     for i:=0 To Lst.count-1 DO Gr.Cells[1,i+Gr.fixedRows]:=Lst.Strings[i];
     lst.Free;
     Auxilliaire:=TCapsVector.Create(GR.RowCount-GR.FixedRows);
     Auxilliaire.readFromGridCols(Gr,1,-1);
      Except
     ShowMessage('Echec : Format Fichier incorrect.');
   End;
   System.CloseFile(canal);
   OirPtr.STORE;
end;

procedure TSaisieHist.BitBtn3Click(Sender: TObject);
begin
   If OpenDialog1.Execute then
   Begin
      If (OpenDialog1.Filename='') then exit;
      TRY
        readHistFromTxtFile(OpenDialog1.Filename);
      Except
     End;
   End;
end;

end.
