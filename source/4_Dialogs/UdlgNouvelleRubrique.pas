{ 01/06/2004 17:36:32 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 01/06/2004 17:35:52 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 01/06/2004 17:35:14 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit UdlgNouvelleRubrique;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UADLGFORM, ComCtrls, ToolWin, StdCtrls, Wizard, ExtCtrls, DblListBox,
  IniManager, ImgList;

type
  TdlgNouvelleRubrique = class(TADlgForm)
    SourceRubrique: TDoubleListBox;
    procedure FormShow(Sender: TObject);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;


implementation

{$R *.DFM}

uses
  CtnConsts,Dictios,IdDictios;

procedure TdlgNouvelleRubrique.FormShow(Sender: TObject);
begin
  inherited;
  SourceRubrique.ItemsLeft := Dictionnaires.Dictionnaire (idDic[diDicPublicationRubrique],stAliasHector_base);
end;

end.
