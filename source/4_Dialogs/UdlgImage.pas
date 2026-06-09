{ 21/05/2003 16:54:15 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
unit UdlgImage;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls,
  CtnHecPho50Lib;

type
  TdlgImage = class(TForm)
    Image: TImage;
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;

procedure ShowImage (CtnPhoto : TCustCtnParamHecPho50);
procedure ShowVignette (CtnPhoto : TCustCtnParamHecPho50);

implementation

{$R *.DFM}
uses
  ImageEn,JpegConv;

procedure ShowImage (CtnPhoto : TCustCtnParamHecPho50);
var
  GraphicImage : TImageEn;

begin
  with TDlgImage.Create (nil) do
  try
    CtnPhoto.Image.Position := 0;
    GraphicImage := TImageEn.Create(nil);
//    Image.Picture.Graphic := GraphicImage;
//    Image.Picture.Graphic.LoadFromStream (CtnPhoto.Image.Memory);
    ShowModal;
  finally
    GraphicImage.Free;
    Free;
  end;
end;

procedure ShowVignette (CtnPhoto : TCustCtnParamHecPho50);
var
  GraphicImage : TGraphic;

begin
  with TDlgImage.Create (nil) do
  try
    CtnPhoto.Vignette.Position := 0;
  //  GraphicImage := CreateGraphicEx(CtnPhoto.Format);
    Image.Picture.Graphic := GraphicImage;
    Image.Picture.Graphic.LoadFromStream (CtnPhoto.Vignette.Memory);
    ShowModal;
  finally
    GraphicImage.Free;
    Free;
  end;
end;

end.
