{ 20/12/2011 19:34:50 (GMT+1:00) > [escriou2] checked in   }
unit uMadLoginQuestor;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UMADLOGIN, JvDebugHandler,
  IdBaseComponent, IdAntiFreezeBase, Vcl.IdAntiFreeze, mxWebUpdate, fisNTElog,
  HeCtn, CtnHecRam50Lib;

type
  TMADLoginQuestor = class(TMADLogin)
    procedure DataModuleCreate(Sender: TObject);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
    procedure DoWebUpdateAndRegister (IsWebUpdate : Boolean; const AppliTitle,AppliVersion,UrlUpdate : string; SoapVersion : boolean); override;
  end;

(*
var
  MADLoginQuestor: TMADLoginQuestor;
*)

implementation

{$R *.dfm}
procedure TMADLoginQuestor.DataModuleCreate(Sender: TObject);
begin
  inherited;
//

end;

procedure TMADLoginQuestor.DoWebUpdateAndRegister (IsWebUpdate : Boolean; const AppliTitle,AppliVersion,UrlUpdate : string; SoapVersion : boolean);
var
  s2 : string;

begin

// mise à jour
  inherited DoWebUpdateAndRegister (IsWebUpdate ,AppliTitle,AppliVersion,UrlUpdate,SoapVersion);
end;

end.
