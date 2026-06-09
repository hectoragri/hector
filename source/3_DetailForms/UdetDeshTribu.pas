{ 13/08/2010 22:13:11 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 28/01/2005 10:37:03 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 09/01/2004 16:08:34 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 08/01/2004 18:59:59 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 07/01/2004 15:11:26 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit UdetDeshTribu;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UADETFORM, IniManager, ComCtrls, ToolWin, DBCtrls, StdCtrls, Wizard,
  ExtCtrls, Grids, DBGrids,
  JvDBControls,
  dbGridPlus, dfsSplitter,
  PageControlEx, JPSplitr, dbgridsVert, dbGridVertPlus, JvExDBGrids,
  JvDBGrid;

type
  TDetDeshTribu = class(TADetSimple)
    PC1: TPageControlEx;
    TSListeTraitement: TTabSheet;
    PupMain: TPanel;
    Panel5: TPanel;
    PdownMain: TPanel;
    Panel6: TPanel;
    GrSelMelParis: TDBControlGrid;
    JPSplitter3: TJPSplitter;
    TSOneTraitement: TTabSheet;
    Panel2: TPanel;
    grBETDESH: TDBControlGridVert;
    JPSplitter1: TJPSplitter;
    Panel3: TPanel;
    DBNavigPRO: TDBNavigator;
    grPRO: TDBControlGrid;
    grSelMelRegion: TDBControlGrid;
    procedure OKClick(Sender: TObject);
    procedure PC1Change(Sender: TObject);
    procedure PC1Changing(Sender: TObject; var AllowChange: Boolean);
    procedure FormShow(Sender: TObject);
  private
    { Déclarations privées }
  protected
    procedure InterpreteMessage(WParam,Lparam:Longint); override;
  public
    { Déclarations publiques }
  end;

implementation

uses
  UMADDesh,Dictios,Umessages;

{$R *.DFM}

procedure TDetDeshTribu.InterpreteMessage(WParam,Lparam:Longint);
begin
  case WParam of
    // interprétation des message reçu du Browse :
    // retours sur la page des liste de traitement si on select une nouvelle tribu
    wpBeforeScrollDeshIBU : PC1.ActivePage := TSListeTraitement;
  end;
end;

procedure TDetDeshTribu.OKClick(Sender: TObject);
begin
  inherited;
  If PC1.ActivePage = TSListeTraitement then begin
    MadDesh.MSelMelRegion.Store;
    MadDesh.MSelMelParis.Store;
  end;
  if PC1.ActivePage = TSOneTraitement then
     MadDesh.BETDes.Store;
end;

// gestion changement onglets
procedure TDetDeshTribu.PC1Change(Sender: TObject);
var
  oldKeyFieldCount : integer;
begin
  inherited;
  if PC1.ActivePage = TSOneTraitement then //attention si ouverture directe sur cette page
     begin
       //MadDesh.BETDES.IDENTOBJ := MadDesh.FIdentObj_melange;
       OldKeyFieldCount := Maddesh.BETDES.KeyFieldCount;
       MadDesh.BETDES.IDENTOBJ := MadDesh.FIdentObj_melange;
       try
       // identobj est suffisant pour identifier un mélange
         Maddesh.BETDES.KeyFieldCount := 1;
         MadDesh.BETDES.Load;
       finally
         Maddesh.BETDES.KeyFieldCount := OldKeyFieldCount;
       end;

       if MadDesh.FMelange_Region then  //droit de modif uniquement des mel de ma region
          skRiv.Enabled := true
       else
          skRiv.Enabled := false;
     end
   else
     skRiv.Enabled := true;
end;

procedure TDetDeshTribu.PC1Changing(Sender: TObject;  var AllowChange: Boolean);
begin
  inherited;
  if PC1.ActivePage = TSOneTraitement then
     begin
       if Ok.Enabled then
          begin
            if MadDesh.BETDes.OneModified then
               begin
                 ShowMessage ('Modifications non validées');
                 AllowChange := false;
               end;
          end;
     end
   else
  if PC1.ActivePage = TSListeTraitement then
     begin
       if Ok.Enabled then
          begin
            if MadDesh.MSelMelRegion.OneModified or
               MadDesh.MSelMelParis.OneModified then
               begin
                 ShowMessage ('Modifications non validées');
                 AllowChange := false;
               end;
          end;
     end;
end;

procedure TDetDeshTribu.FormShow(Sender: TObject);
begin
  inherited;
  Pc1.ActivePage :=  TSListeTraitement;
end;

end.
