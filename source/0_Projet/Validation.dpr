program Validation;

uses
  Forms,
  MainValidation in '..\1_Persistents\MainValidation.pas' {Form1};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
