{ 13/11/2011 18:30:07 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.26)  }
{ 17/09/2004 13:31:55 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 17/09/2004 13:31:02 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 17/03/2004 18:24:24 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 02/05/2003 10:10:24 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
unit UPlageDates;
// Collection de plages de dates
// savoir si 1 date est dans la plage ou hors plage
// 
interface

uses Classes,Controls,XmlTools;

type
  TPlageDateItem = class(TCollectionItem)
  private
    FDateDebut : TDate;
    FDateFin : TDate;
    Procedure SetAsXML(value : String);
    Function  GetAsXml : String;
  protected
    function GetDisplayName: string; override;
  public
  published
    property DateDebut : TDate read FDateDebut write FDateDebut;
    property DateFin : TDate read FDateFin write FDateFin;
  public
    property asXML : String read GetAsXML write SetAsXML;
    function DateDansPlage(aDate : TDate) : boolean;
    function DateHorsPlage(aDate : TDate) : boolean;
  end;

  TPlageDateCollection = class (TCollection)
  private
    FPlageDateItem: TPlageDateItem;
    function GetItem(Index: Integer): TPlageDateItem;
    procedure SetItem(Index: Integer; Value: TPlageDateItem);
    Procedure SetAsXML(value : string);
    Function  GetAsXml : String;
  protected
//    function GetOwner: TPersistent; override;
  public
    constructor Create;
    function Add: TPlageDateItem;
    property Items[Index: Integer]: TPlageDateItem read GetItem write SetItem; default;
    function DateDansPlage(aDate : TDate) : boolean;
    function DateHorsPlage(aDate : TDate) : boolean;
    property asXML : String read GetAsXML write SetAsXML;
  end;

implementation

uses
   CtnSysTools,SysUtils,
{$ifdef VER180}
  XDOMCore,
{$else}
{$ifdef ver185}
  XDOM_3_1,
{$else}
  dkaDomCore,
{$endif}
{$endif}
   CtnConsts;

function TPlageDateItem.GetDisplayName: string;
begin
  Result := 'plage '+IntToStr(self.id);
end;

Procedure TPlageDateItem.SetAsXML(value : string);
begin
  FDateFin := _XmlTagToDate(value, stPlageDateFin);
  FDateDebut := _XmlTagToDate(value, stPlageDateDebut);
end;

Function  TPlageDateItem.GetAsXml : String;
begin
  result := DateAsXmlTag(stPlageDateDebut,FDateDebut) + DateAsXmlTag(stPlageDateFin,FDateFin);
end;

function TPlageDateItem.DateDansPlage(aDate : TDate) : boolean;
begin
  Result := Not(DAteHorsPlage(aDate));
end;

function TPlageDateItem.DateHorsPlage(aDate : TDate) : boolean;
begin
  Result := False;
  // -inf - +inf
  If ((FDateDebut = 0) and  (FDateFin = 0)) then Exit;
  // -inf - Date - dateFin
  If ((FDateDebut = 0) and (DateFin >= aDate)) then Exit;
  // dateDebut - Date - -inf
  If ((DateDebut <= aDate) and (FDateFin = 0)) then Exit;
  // dateDebut- date - dateFin
  If ((DateDebut <= aDate) and (DateFin >= aDate)) then Exit;
  // aDate n'est pas dans la plage
  Result := True;
end;

constructor TPlageDateCollection.Create;
begin
  inherited Create (TPlageDateItem);
end;

function TPlageDateCollection.GetItem (index : integer) : TPlageDateItem;
begin
  Result := TPlageDateItem(inherited GetItem(Index));
end;

procedure TPlageDateCollection.SetItem (index : integer; value : TPlageDateItem);
begin
  inherited SetItem(Index, Value);
end;

function TPlageDateCollection.Add: TPlageDateItem;
begin
  Result := TPlageDateItem(inherited Add);
end;

function TPlageDateCollection.DateDansPlage(aDate : TDate) : boolean;
var
 I : Integer;
 Obj : TPlageDateItem;
begin
  Result := False;
  For I:=0 to Count-1 do
    begin
      Obj := items[I] As TPlageDateItem;
      Result := Obj.DateDansPlage(aDate);
      If Result then Break;
    end;
end;

function TPlageDateCollection.DateHorsPlage(aDate : TDate) : boolean;
begin
  Result := Not(DateDansPlage(aDate));
end;

Procedure TPlageDateCollection.SetAsXML(value : string);
var
  XMLparser : TxmlToDomParser;
  XMLdocument : TDomDocument;
  aListe, dliste : TDomNodeList;
  I,J : Integer;
  aItem : TPlageDateItem;
  aItemXml : String;
begin
  XMLparser := TxmlToDomParser.Create(nil);
  try
    XMLparser.DOMImpl := TDomImplementation.Create(XMLParser);
    // ajout noeud racine du xml
{$ifdef VER180}
    XMLDocument := XMLParser.Parse (TXmlInputSource.create(xmlVersion + '<rootNode>' + value + '</rootNode>','','',1000,nil, true, 0, 0, 0, 0, 1)); //ParseStream(SOAPQuery,'','',nil) as TdomDocument;
{$else}
{$ifdef ver185}
    XMLdocument := XMLparser.ParseString(xmlVersion + '<rootNode>' + value + '</rootNode>','','',nil) as TDomDocument;
{$else}
    XMLDocument := XMLParser.Parse (TXmlInputSource.create(xmlVersion + '<rootNode>' + value + '</rootNode>','','',1000, true, 0, 0, 0, 0, 1)); //ParseStream(SOAPQuery,'','',nil) as TdomDocument;
{$endif}
{$endif}

    try
       Clear; 
       // balayage des noeuds PlageDate
       aListe := GetListeFromTagName(XmlDocument,stPlageDate);
       For I:= 0 to aliste.length-1 do
         begin
           dListe := aListe.item(I).Childnodes;
           If (dListe = nil) then break;
           //aItem :=  TPlageDateItem.Create(nil);
           aItem := add;
           aItemXml := '';
           for J:= 0 to dListe.length-1 do
             begin
               // balayage dateDebut, dateFin 
                aItemXml := aItemXml +_NodeToCodeContent(dliste.item(J));
             end;
           aItem.SetAsXML(aItemXml);
           //aItem.Free;
         end;
    finally
    end;
  finally
    XMLParser.Free;
  end;
end;

Function  TPlageDateCollection.GetAsXml : String;
var
 I : Integer;
 Obj : TPlageDateItem;
begin
  result := '';
  For I:=0 to Count-1 do
    begin
      Obj := items[I] As TPlageDateItem;
      Result := Result + Obj.AsXml;
    end;
  If (result = '') then
    Exit
  else
    result := TagStr(stPlageDate,result);
end;

end.
