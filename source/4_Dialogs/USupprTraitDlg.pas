{ 03/08/2004 15:34:47 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit USupprTraitDlg;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UADLGFORM, StdCtrls, DragDropListBox, ComCtrls, ToolWin, Wizard, ExtCtrls,Menus,
  IniManager, ImgList;

type
  TSupprTraitDlg = class(TADlgForm)
    ListTraitement: TDragDropListBox;
    DragDropListBox1: TDragDropListBox;
    procedure FormShow(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure OKClick(Sender: TObject);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
    L : TStringList;
    MenuTmp: TPopupMenu;
    nomSection : string;
  end;

implementation

{$R *.DFM}
uses
  ControlTools,
  CtnSysTools,IniFiles;

procedure TSupprTraitDlg.FormShow(Sender: TObject);
var
  FIniSettings : TIniFile;
  NB,NB1 : integer;
  i : integer;
  S : string;
  S1 : string;

begin
  inherited;
  L := TStringList.Create;
  FIniSettings := TIniFile.Create (IniFileName);
  try
    NB := FIniSettings.ReadInteger(nomSection,'NOMBRE',0);
    for i :=1 to NB do
    begin
      try
        S := FIniSettings.ReadString(nomSection,IntToStr (i),'');
      except
      end;
      NB1 := 0;
      if S <> '' then
         try
           S1 := ReplaceChStr (S,' ','_')+'_'+IntToStr (i);
           NB1 := FIniSettings.ReadInteger(S1,'NOMBRE',0)
         except
         end;
      if Nb1 <> 0 then
         begin
           L.Add (S);
           ListTraitement.Items.Add (S);
         end;
    end;
  finally
    FIniSettings.Free;
  end;
end;

procedure TSupprTraitDlg.FormDestroy(Sender: TObject);
begin
  L.Free;
  inherited;
end;

procedure TSupprTraitDlg.OKClick(Sender: TObject);
var
  i,j : integer;
  s,s1,s2 : string;
  NB : integer;
  Suppr : boolean;
  FIniSettings : TIniFile;
  NewItem : TMenuItem;

begin
  inherited;
  FIniSettings := TIniFile.Create (IniFileName);
  try
    for i := 0 to L.Count -1 do
    begin
      s := L [i];
      Suppr := true;
      for j := 0 to ListTraitement.Items.Count -1 do
      begin
        if S = ListTraitement.Items [j] then
           begin
             Suppr := false;
             Break;
           end;
      end;
      if Suppr then
         with FIniSettings do
         begin
           try
             NB := FIniSettings.ReadInteger(NomSection,'NOMBRE',0);
             Suppr := false;
             for j := 1 to nb do
             begin
               S1 := FIniSettings.ReadString(NomSection,IntToStr (j),'');
               if S1 = S then
                  begin
                    Suppr := true;
                    S2 := ReplaceChStr (S,' ','_')+'_'+IntToStr (j);
                    Break;
                  end;
             end;
             if Suppr then
                begin
                  DeleteKey(nomSection,intToStr(j));
                  EraseSection(S2);
                  NewItem := MenuTmp.Items.Find (S);
                  MenuTmp.Items.Remove (NewItem);
//                  TraitTmp.Items.Delete (j-1);
                end;
           except
           end;
//           NB := FIniSettings.ReadInteger('TRAITEMENTS','NOMBRE',0);
//           FIniSettings.WriteInteger('TRAITEMENTS','NOMBRE',NB-1);
         end;
    end;
  finally
    FIniSettings.Free;
  end;
end;

end.
