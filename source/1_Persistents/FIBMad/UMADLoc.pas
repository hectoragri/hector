{ 07/12/2014 15:56:41 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.63.34)  }
{ 18/08/2013 16:18:51 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.100.11)  }
{ 06/08/2013 23:06:18 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.100.11)  }
{ 24/07/2013 23:02:16 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.20)  }
{ 11/02/2011 23:54:21 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.118)  }
{ 02/01/2011 00:50:50 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.62.10)  }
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
		function ContainsLocBIB : Boolean;
  end;

var
  MADLoc: TMADLoc;

implementation

{$R *.DFM}
uses
  UMessages,ctnconsts,
  UMAd,
	UMAdExp;

procedure TMADLoc.Prepare;
begin
end;


//Retourne True si au moins un des loc est lié à l'essai
function TMADLoc.ContainsLocBIB : Boolean;
var i : integer;
begin
	Result := False;
	for i := 0 to LLOC.Count-1 do
	 begin
		 if (LLOC.ObjectItems[i] as TCustCtnHecloc50).IdProprietaire = 3100318 then  //Proprietaire=ESSAI
		 result := True;
	 end;
end;


//Définit la Requête LOC selon qu'on est sur PAR ou sur BIB
procedure TMADLoc.SetIDMasterLOC(Value: string);
var
  st:String;
  Needload : Boolean;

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


       NeedLoad := LLOC.CtnMaster=nil;
       LLOC.CtnMaster := MadExp.ParcelleEnCours;
       St := TVStrInfosParcelles;
      end
    else
  if FMasterLOC = 'EXP' then
     begin   //Infos Exploitation
       NeedLoad := LLOC.CtnMaster=nil;
       LLOC.CtnMaster := MadExp.EXPLoc;
       St := TVStrInfosExploitation;
      end
   else
  if FMasterLOC = 'PAREXP' then
     begin   //Infos Exploitation
       NeedLoad := LLOC.CtnMaster=nil;
       LLOC.CtnMaster := MadExp.ParLoc;
       St := TVStrInfosParcelles;
      end
   else
  if FMasterLOC = 'BIB' Then
     begin
       NeedLoad := LLOC.CtnMaster=nil;
       LLOC.CtnMaster := Mad.BIB;
       St:= ' Informations Essai';
    end
   else
  if FMasterLOC = 'TOC' Then
     begin
       NeedLoad := LLOC.CtnMaster=nil;
       LLOC.CtnMaster := Mad.TOC;
       St:=TVStrInfosProtocole;
    end
    else
      begin
        LLOC.CtnMaster := nil;
        exit;
      end;

   if needLoad then
      LLOC.Load;

  SendMessage(Application.mainform.handle,WM_TOBRFORM,WpSetTitle,Longint(st));
end;

{
procedure TMadLOC.ListeErreursPossibles(no:integr);
begin

  'select a.identobjex,a.identobjpar,a.nom,a.commune, e.experimentateur,d.commune,'
  'd.denomination from hecpar50 a,hecExp50 e,hecadr50 d where'
  'e.identObj=a.identobjex and e.idadresse=d.idadresse and '
  'a.identobjpar in (select p.identobjpar from hecPAR50 p  group by p.identobjpar having count(*)>1)';

  'select a.identobjex,a.identobjpar,a.nom,a.commune, e.experimentateur,d.commune,d.denomination from hecpar50 a,hecExp50 e,hecadr50 d where'
  'e.identObj=a.identobjex and e.idadresse=d.idadresse and '
  'a.commune<>d.commune and '
  'a.identobjpar in (select p.identobjpar from hecPAR50 p  group by p.identobjpar having count(*)>1)'

  'select a.identobjex,a.identobjpar,a.nom,a.commune, e.experimentateur,'
  ' d.commune,d.denomination from hecpar50 a,hecExp50 e,hecadr50 d where'
  'e.identObj=a.identobjex and e.idadresse=d.idadresse and '
  'a.commune=d.commune and '
  'a.identobjpar in (select p.identobjpar from hecPAR50 p  group by p.identobjpar having count(*)>1)';


  'select distinct a.identobjex,a.identobjpar, l.idinformation from hecpar50 a,hecloc50 l'
  ' where '
  'l.identobj=a.identobjpar and'
  'a.identobjpar in ( select p.identobjpar from hecPAR50 p  group by p.identobjpar having count(*)>1)'

end;  }


end.
