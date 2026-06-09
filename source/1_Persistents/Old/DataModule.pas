unit DataModule;

interface

uses
  Db,Windows, Messages, SysUtils, Classes,
{$ifdef vcl}
  Graphics, Controls, Forms, Dialogs,
{$else}
  fmx.Controls, fmx.Forms, fmx.Dialogs,
{$endif}
  DBTables;

type
  TDM = class(TDataModule)
    procedure DMCreate(Sender: TObject);
    procedure DMDestroy(Sender: TObject);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;

var                  
  DM: TDM;

implementation

uses
  Dictios,HeCtn;

{$R *.DFM}

procedure TDM.DMCreate(Sender: TObject);
begin
  CreateDictionnary (self);
  CreateInternalDBAutoInc (self);
end;

procedure TDM.DMDestroy(Sender: TObject);
begin
  DestroyDictionnary;
  DestroyInternalDBAutoInc;
end;

end.
