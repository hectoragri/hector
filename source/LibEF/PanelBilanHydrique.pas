unit PanelBilanHydrique;
 // Composant Panel Bilan hydrique 
interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls;

type
  TPanelBilanHydrique = class(TPanel)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
  public
    { Déclarations publiques }
  published
    { Déclarations publiées }
  end;

procedure Register;

implementation
// implementer la creation du panel
// a la main ... creation dimensionnement, ..;
procedure Register;
begin
  RegisterComponents('ContrôleHE', [TPanelBilanHydrique]);
end;

end.
