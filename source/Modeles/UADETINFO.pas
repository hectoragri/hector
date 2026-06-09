{ 17/05/2004 10:57:29 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit UADetInfo;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UADETFORM, ComCtrls, ToolWin, DBCtrls, StdCtrls,
  Wizard, ExtCtrls,CtnHecLoc50Lib,
  IniManager;

type
  TDetailInfoClass = class of TADetInfo;
  TADetInfo = class (TADetSimple)//Hérite donc de TAform
    procedure VoirTexteClick(Sender: TObject);
    procedure OKClick(Sender: TObject);
  private
    { Déclarations privées }
    FLocInfo : TCustCtnHecLoc50;
    procedure SetLocInformation (value : TCustCtnHecLoc50);
  protected
    procedure SetLectureSeule (Value : boolean); override;
  public
    { Déclarations publiques }
    property LocInformation : TCustCtnHecLoc50 read FLocInfo write SetLocInformation;
    procedure Reset;
  end;


implementation

uses
  Constantes,Dictios,IDDIctios,DbGridPlus,DbGridVertPlus,
  Informations,UModalEditeur,UMessages;
  
{$R *.DFM}

procedure TADetInfo.SetLocInformation (value : TCustCtnHecLoc50);
begin
  if value = nil then exit;
  FLocInfo := Value;
  if Assigned (FLocInfo) then
     Indic.Caption := Dictionnaires.IdToLibelle (IdDic[DidicTypeInformation],FLocInfo.IdInformation,'')
                +' - '+FLocInfo.Proprietaire+' - '
                +FLocInfo.Description+ ' - '
                +IntToStr(FLocInfo.IdObjLoc);
     Caption:=Indic.Caption;
end;


procedure TADetInfo.VoirTexteClick(Sender: TObject);
begin
  if not (Parent is TTabsheet) then
     inherited //cas où on ne demande pas une info éditée
   else //Cas demande fenêtre info<=>Forcément posée sur DetLOC
    begin
      //l'Editeur d'infos texte est Géré par DetLOC
      //Une Fenêtre éditeur va recouvrir L'info en cours
      //Message pour DetLOC transmis par Main
      SendMessage (Application.MainForm.Handle,WM_TODETFORM,WpShowInfoPlus,0);
    end;
end;

procedure TADetInfo.OKClick(Sender: TObject);
begin
  inherited;
  //RAPPEL:Pour les infos, ce bouton ne sert pas
  //VOIR DetLOC pour ce qui ccerne les validations (Btn OK de DetLOC)
end;

procedure TADetInfo.Reset;
begin
  ResetInformationLocForm (self,FLocInfo);
end;

procedure TADetInfo.SetLectureSeule (value: boolean);
begin
  inherited SetLectureSeule (value);
  ShowOkNoButton (false);
end;

end.
