unit ExtrTxt;

interface

uses
  {$IFDEF WIN32}Windows, {$ELSE} WinProcs, WinTypes, {$ENDIF}
  Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  WPrteDefs, WPTbar, Menus, Buttons, WPPanel, ExtCtrls,
  WPRuler, WPCTRRich, WPCTRMemo;

type
  TEdExtraText = class(TForm)
    ExtraEditor: TWPRichText;
    WPToolBar1: TWPToolBar;
    WPRuler1: TWPRuler;
    WPToolButton1: TWPToolButton;
    PopupMenu1: TPopupMenu;
    Pagenumber1: TMenuItem;
    NextPage1: TMenuItem;
    PriorPage1: TMenuItem;
    Date1: TMenuItem;
    Time1: TMenuItem;
    WPVertRuler1: TWPVertRuler;
    PageCount1: TMenuItem;
    procedure WPToolButton1Click(Sender: TObject);
    procedure Time1Click(Sender: TObject);
  private
    { Private-Deklarationen }
  public
    { Public-Deklarationen }
  end;

var
  EdExtraText: TEdExtraText;

implementation

{$R *.DFM}

procedure TEdExtraText.WPToolButton1Click(Sender: TObject);
var
  p : TPoint;
begin
  p.x := 0;
  p.y := WPToolButton1.Height;
  p := WPToolButton1.ClientToScreen(p);
  PopupMenu1.PopUp( p.x, p.y );
end;

procedure TEdExtraText.Time1Click(Sender: TObject);
var
  obj : TWPObjectField;
begin
  obj := TWPObjectField.Create( ExtraEditor );
  case (Sender as TMenuItem).Tag of
    1 : obj.FieldName := 'PAGE';
    2 : obj.FieldName := 'NEXTPAGE';
    3 : obj.FieldName := 'PRIORPAGE';
    4 : obj.FieldName := 'DATE';
    5 : obj.FieldName := 'TIME';
    6 : obj.FieldName := 'NUMPAGES';
  end;
  ExtraEditor.TextObjects.Insert(obj);
end;

end.
