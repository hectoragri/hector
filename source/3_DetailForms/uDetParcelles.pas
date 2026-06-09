unit uDetParcelles;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, UADETFORM, IniManager, ComCtrls, ToolWin, DBCtrls, StdCtrls, Wizard,
  ExtCtrls, PageControlEx, Grids, dbgridsVert, dbGridVertPlus;

type
  TdetParcelles = class(TADetSimple)
    Panel1: TPanel;
    PageControlEx1: TPageControlEx;
    TSParcelle: TTabSheet;
    TSGeoReferencement: TTabSheet;
    TSObservations: TTabSheet;
    grParcelle: TDBControlGridVert;
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;


implementation

{$R *.dfm}
uses
  uMadExp;
  
end.
