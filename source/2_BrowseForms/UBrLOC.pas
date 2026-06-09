{ 13/11/2011 21:02:54 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 13/02/2007 18:37:57 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 16/03/2006 18:50:46 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 18/02/2005 10:47:03 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 28/01/2005 10:33:07 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 17/05/2004 10:54:27 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit UBrLOC;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UABRFORM, ComCtrls, ToolWin, StdCtrls, Wizard, ExtCtrls, Grids, DBGrids,
  dbGridPlus,UMAD,UMessages, HeCtn, CtnHecLoc50Lib, CtnTreeView,
  IniManager,
  JvDBControls,
  PageControlEx, JvExDBGrids, JvDBGrid, slstbox, Menus;

type
  TBrLOC = class(TAbrForm)
    InfoLB: TSectionListBox;
    procedure PlusClick(Sender: TObject);
    procedure MoinsClick(Sender: TObject);
    procedure InfoLBSubItemClick(Sender: TObject; sectionidx,
      subitemidx: Integer);
    procedure FormShow(Sender: TObject);
  protected
    procedure InterpreteMessage(wparam,Lparam:Longint); override;
  private
    { Déclarations privées}
    fSectionIdx : integer;
    Fsubitemidx : integer;
  public
    { Déclarations publiques}
  end;


implementation

{$R *.DFM}

uses
  Constantes,CtnSysTools,Dictios,IdDictios, UMADLoginHector, UMADLoc, ControlTools,
  CtnHecExp50Lib, UMADExp;

 //sendmessage(Brform.Handle,WM_TOBRFORM,Wparam,Lparam) traité ici
procedure TbrLOC.InterpreteMessage(wparam,Lparam:Longint);
var
  ObjTmp : TCustCtnHecLoc50;

begin //Maitre du loc : BIB ou EXP->PAR et maintenant EXP (Enquêtes)
  //Voir fenetre DetLOC créée en premier
  case wparam of
    WpSetTitle :
      begin
        Caption := string(Lparam);
        Indic.caption := string(Lparam);
      end;
    WpActualiseBrowse :
      begin
        ObjTmp := MADLoc.LOC.ObjectDetails[MADLoc.setLoc.Recno-1] as TCustCtnHecLoc50;
        InfoLB.Sections.Items [fsectionidx].SubItems [fsubitemidx] := ObjTmp.AsListItem;
        InfoLB.SetSelection (fsectionidx,fsubitemidx);
      end;
  end;
end;

procedure TBrLOC.PlusClick(Sender: TObject);
var
  i,j : integer;
  Rec : longint;

begin
  Rec := MADLoc.setLoc.RecordCount;
  inherited;
  if Rec = MADLoc.setLoc.RecordCount then exit;
  FormShow(sender);//rafraichit le ttreeview

  for i := 0 to InfoLB.Sections.Count-1 do
    for j := 0 to InfoLB.Sections.items[i].SubItems.Count -1 do
      if MADLoc.setLoc.RecordCount = InfoLB.Sections.Items [i].SubItemImageIdx [j] then
         begin
           FSectionIdx := i;
           FSubitemidx := j;
           InfoLB.SetSelection (fsectionidx,fsubitemidx);
           Break;
         end;
  InfoLBSubItemClick(Sender,fsectionidx,fsubitemidx);
end;

procedure TBrLOC.MoinsClick(Sender: TObject);
var
  Utilisateur : longint;
  ObjTmp : TCustCtnHecLoc50;

begin
  inherited;
  ObjTmp := MADLoc.LLOC.ObjectItems[MADLoc.SetLOC.RecNo-1] as TCustCtnHecLoc50;
  if MADLoginHector.Param.IsAdministrateur then
     Utilisateur := 0
   else
     Utilisateur := MADLoginHector.Param.IdUtilisateur;
   if (Utilisateur <> 0) and (ObjTmp.IdAuteur <> 0) and (ObjTmp.IdAuteur <> Utilisateur) then
      with Dictionnaires do
         ShowMessage ('Vous n''êtes pas propriétaire de l''information '+
             IdToLibelle (IDToIdSousDictio (IDDic[DiDicProprietaireMesure],ObjTmp.IDProprietaire,''),ObjTmp.IdInformation,'')+' '+
             Trim (ObjTmp.Description + '  ' + DateToDateString (FDATE,ObjTmp.DateModification)+'. Impossible de la détruire.'))
      else
        if MessageDLg('Retirer l''information sélectionnée ?',MtConfirmation,[Mbyes,MbNo],0)=mrYes then
           Begin
             MadLoc.LLOC.Suppress(ObjTmp);
             MadLoc.Loc.CtnParentList.CtnMaster.STORE;
             InfoLB.Sections.Items [fsectionidx].SubItems.Delete (fsubitemidx);
{$ifdef DELPHI7_UP}
             if InfoLB.Sections.Items [fsectionidx].SubItems.Count = 0 then
                MADLoc.LOC.AsListItems(InfoLB) //Remplit le TreeView
              else
                begin
                  if fSubItemidx > 0 then
                     fsubItemidx := fSubItemidx-1;
                  InfoLB.SetSelection (fsectionidx,fsubitemidx);
                  InfoLBSubItemClick (Sender,fsectionidx, fsubitemidx);
                end;
{$endif}
           end;
end;

procedure TBrLOC.InfoLBSubItemClick(Sender: TObject; sectionidx,subitemidx: Integer);
var
  L : longint;

begin
  inherited;
  FSectionIdx := 0;
  FSubitemidx := 0;
  if MadLoc.LLOC.count= 0 then exit;
  FSectionIdx := sectionIdx;
  FSubitemidx := subItemIdx;

  L := InfoLB.Sections.Items [sectionidx].SubItemImageIdx [SubItemidx];
  if L <= 0 then exit;
  MadLoc.setLoc.RecNo := L;//choix infoForm
  SendMessage(Application.MainForm.Handle,WM_TODETFORM,WpOnChangeInfo,0);
end;

procedure TBrLOC.FormShow(Sender: TObject);
var
  ObjTmp : TCustCtnHecLoc50;
  u : string;

begin
  Brgrid.DataSource := nil;
  if MadLoc.Loc.CountDetail <> 0 then
     begin
{$ifdef DELPHI7_UP}
       MADLoc.LOC.AsListItems(InfoLB); //Remplit le TreeView
{$endif}
     end;
  ObjTmp := MADLoc.LLOC.ObjectItems[MADLoc.SetLOC.RecNo-1] as TCustCtnHecLoc50;
  if objtmp=nil then
     begin
       u := MadExp.EXPBaseExp.CodeRegion;
     end
   else
  if objtmp.CtnMasterSource =  Mad.BIB then
     u := Mad.BIB.CodeRegion
   else
  if objtmp.CtnMasterSource =  Madexp.EXPBaseExp then
     u := MadExp.EXPBaseExp.CodeRegion
   else
  if objtmp.CtnMasterSource =  MadExp.PARLoc then
     u := MadExp.EXPBaseExp.CodeRegion;

//  EnableControls ([moins,plus],MadLoginHector.param.HaveRight(u));
  EnableControls ([plus],true);
  EnableControls ([moins], MadLoginHector.param.HaveRight(u) and (Madloc.loc.CountDetail<>0));

  inherited;
end;

end.
