{ 20/08/2015 18:37:45 (GMT+2:00) > [escriou2] checked in   }
{ 19/08/2015 11:39:12 (GMT+2:00) > [escriou2] checked in   }
{ 15/08/2015 16:05:46 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.63.46)  }
{ 12/08/2004 11:14:12 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 10/08/2004 12:04:46 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 10/08/2004 10:08:11 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit UDlgCreePhoto;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, UADLGFORM, ExtCtrls, dfsSplitter, ieview, imageenview, ievect,
  dbimageenvect, Grids, dbgridsVert, dbGridVertPlus, IniManager, ImgList,
  ComCtrls, ToolWin, StdCtrls, Wizard, DB,HeCtn,CtnHecPho50Lib, JvExExtCtrls,
  JvNetscapeSplitter;

type
  TdlgCreePhoto = class(TADlgForm)
    Panel1: TPanel;
    GR: TDBControlGridVert;
    Panel2: TPanel;
    ScrollBox1: TScrollBox;
    ImageEnDBVect1: TImageEnDBVect;
    dfsSplitter1: TdfsSplitter;
    DataSource: TDataSource;
    procedure OKClick(Sender: TObject);
  private
    { Déclarations privées }
  //  FScale : TJPEGScale;
  public
    { Déclarations publiques }
    PHODataset : TCtnDataset;
    PHO: TCtnParamHECPHO50;
  end;


implementation

{$R *.dfm}



procedure TdlgCreePhoto.OKClick(Sender: TObject);
begin
  inherited;
  Perform (WM_NEXTDLGCTL,0,0);
  if PHODataset.State in [dsInsert,dsEdit] then
     PHODataset.Post;
end;

end.
