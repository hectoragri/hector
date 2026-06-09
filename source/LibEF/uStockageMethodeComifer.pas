{ 25/05/2005 10:19:23 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
unit UStockageMethodeComifer;

interface

uses
  classes,Collection;

// pas vesion pour l'instant

Type

  TStockage = class (TObject)
  private
  public
    constructor Create;
    destructor Destroy;
  end;

implementation

uses
  SysUtils,CtnSysTools;

{ TStockage }

constructor TStockage.Create;
begin
  // Création
end;

destructor TStockage.Destroy;
begin
  //  Libération
end;

end.
