{ 27/06/2003 14:33:54 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.134)  }
{ 27/06/2003 14:33:38 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.134)  }
unit UMADLoc;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, HeCtn, CtnHecLoc50Lib;

type
  TMADLoc = class(TDataModule)
    LOC: TCtnHecloc50;
    SLOC: TDataSource;
    LLOC: TCtnObjectList;
    SetLOC: TCtnDataSet;
  private
    FMasterLOC:String;
    Procedure SetIdMasterLOC(Value:string);
    { Déclarations privées }
  public
    { Déclarations publiques }
    procedure Prepare;
    property IdMasterLOC: String Read FmasterLoc Write SetIdMasterLOC;
  end;

var
  MADLoc: TMADLoc;

implementation

{$R *.DFM}
uses
  UMessages,UMAd,UMAdExp;

procedure TMADLoc.Prepare;
begin
end;

//Définit la Requête LOC selon qu'on est sur PAR ou sur BIB
procedure TMADLoc.SetIDMasterLOC(Value: string);
var
  st:String;

begin
  if Value = FMasterLoc then exit;
  FMasterLOC := Value;
  if FMasterLOC = 'PAR' Then
     begin   {  L1=CtnParentList de LOC }
//       LLOC.CtnMaster := MadExp.PARLoc; //Parcelles exploitant
       if MadExp.ParcelleEnCours = nil then
          begin
            FMasterLOC := '';
            exit;
          end;
       LLOC.CtnMaster := MadExp.ParcelleEnCours;
       St := ' Informations Parcelles';
      end
    else
  if FMasterLOC = 'EXP' then
     begin   //Infos Exploitation
       LLOC.CtnMaster := MadExp.EXPLoc;
       St := ' Informations Exploitation';
      end
   else
  if FMasterLOC = 'BIB' Then
     begin
       LLOC.CtnMaster := Mad.BIB;
       St:=' Informations Essai';
    end
    else
      begin
        LLOC.CtnMaster := nil;
        exit;
      end;
  SendMessage(Application.mainform.handle,WM_TOBRFORM,WpSetTitle,Longint(st));
end;

end.
