{ 04/05/2016 23:07:14 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 01/05/2016 22:50:08 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 29/03/2016 14:46:09 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 18/02/2016 22:04:15 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 16/08/2014 21:35:18 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.100.30)  }
{ 18/06/2014 15:47:47 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.160)  }
{ 18/06/2014 13:03:31 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.160)  }
{ 04/06/2014 16:03:32 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.160)  }
{ 30/05/2014 00:19:36 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 24/07/2010 18:06:16 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.61.6)  }
{ 09/05/2010 21:09:01 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 05/05/2010 22:45:47 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 04/05/2010 22:37:38 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 09/04/2010 22:16:49 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 08/04/2010 00:04:14 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 07/04/2010 23:54:05 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
unit uFrrameGoogleMap;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB,OleCtrls, SHDocVw, ToolWin, ComCtrls, StdCtrls, AdvCombo, Lucombo,
  HistoryCombo;

type
  TframeGoogleMap = class(TFrame)
    WebGoogleMap: TWebBrowser;
    ToolBarGM: TToolBar;
    btnGMClearPolygone: TToolButton;
    ToolButton4: TToolButton;
    btnGMSearch: TToolButton;
    edtGMAdresse: THistoryComboBox;
    btnCopierGoogleMapLink: TToolButton;
    btnGoogleMapKml: TToolButton;
    btnAddPoints: TToolButton;
    procedure edtGMAdresseKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnGMSearchClick(Sender: TObject);
    procedure btnCopierGoogleMapLinkClick(Sender: TObject);
    procedure btnGoogleMapKmlClick(Sender: TObject);
  private
    { Déclarations privées }
    fLatitude : double;
    fLongitude : double;
    fAdresse : string;
    fCodeinsee : string;
    fZoom : integer;
    fPolygones : string;
    fNom : string;
    procedure setCodeInsee(const Value: string);
    procedure setLatitude(const Value: double);
    procedure setLongitude(const Value: double);
    procedure setZoom(const Value: integer);
    procedure setAdresse(const Value: string);
    procedure setPolygones(const Value: string);
  public
    { Déclarations publiques }
    Dataset : TDataset;
    procedure addGMAdresse (aAdresse,aTitle : string);
    procedure setActiveGMDragging (value : boolean);
    procedure ChangeLatLongParcelle(ADataset : TDataset; Onlymodifed : boolean=true);
    procedure ChargeGoogleMap (ADataset : TDataSet; alat,aLong : Double; aZoom : Integer; aCommune,ACodeInsee,ANom : AnsiString; Dragging : boolean = false; DrawPolygon : boolean = true); overload;
    procedure ChargeGoogleMap(aWidth,aHeight : integer; Dragging : boolean = false; DrawPolygon : boolean = true); overload;
    procedure ChargeGoogleMap (aText : string; Dragging : boolean = false; DrawPolygon : boolean = true); overload;
    procedure GMSearch (aText, aTitle : string);
    function isModified : boolean;
    property Latitude : double read fLatitude write setLatitude;
    property Longitude : double read fLongitude write setLongitude;
    property Adresse : string read fAdresse write setAdresse;
    property CodeInsee : string read fCodeInsee write setCodeInsee;
    property Zoom : integer read fZoom write setZoom;
    property Polygones : string read fPolygones write setPolygones;
    property Nom : string read fnom write fnom;
  end;

implementation

uses
  clipbrd, Ctnsystools,
  JvXmlTree, //jclSimplXml
  InternetTools;

{$R *.dfm}

(*
uses
UGetGeoCode

procedure TForm1.btn1Click(Sender: TObject);
const
  STR_WEB = 'http://maps.google.com/maps/geo?q=';
  STR_OUT = '&output=csv';    // formato de salida
var
  Stream: TStringStream;
  Str, res:string;
begin
  // ini
  Stream := TStringStream.Create('');
  // proteccion para liberar
  try
    Str := STR_WEB + edt1.Text + STR_OUT;
    idhttp2.Get(Str, Stream);
    edt2.Text := Stream.DataString;
  finally
    FreeAndNil(Stream);
  end;
end;
*)


procedure TframeGoogleMap.setActiveGMDragging (value : boolean);
begin
  if value then
   WBExecuteJavascript(WebGoogleMap,'enableGMDragging();')
 else
   WBExecuteJavascript(WebGoogleMap,'disableGMDragging();');
end;

procedure TframeGoogleMap.setAdresse(const Value: string);
begin
  fAdresse := Value;
end;

procedure TframeGoogleMap.setCodeInsee(const Value: string);
begin
  fCodeInsee := Value;
end;

procedure TframeGoogleMap.setLatitude(const Value: double);
begin
  fLatitude := Value;
end;

procedure TframeGoogleMap.setLongitude(const Value: double);
begin
  fLongitude := Value;
end;

procedure TframeGoogleMap.setPolygones(const Value: string);
begin
  fPolygones := Value;
end;

procedure TframeGoogleMap.setZoom(const Value: integer);
begin
  fZoom := Value;
end;

function TframeGoogleMap.isModified : boolean;
var
  s : string;

begin
  Result := true;
  try
    s := GetWBFormFieldValue(WebGoogleMap,'0','gps_changed');
  except
    s := '0';
  end;
  if (s='0') or (s='') then
     Result := false;
end;


procedure TframeGoogleMap.ChangeLatLongParcelle (ADataset : TDataset; Onlymodifed : boolean=true);
var
  s : string;
  d : double;
  f : TFormatSettings;

begin
  if adataset = nil then adataset := dataset;

  if Onlymodifed then
     begin
       if not ismodified then exit;
     end;

  f.DecimalSeparator := '.';
  s := GetWBFormFieldValue(WebGoogleMap,'0','gps_lat');
  try
    if (s <> '') and (s<> 'undefined') then
       begin
         d := strtoFloat(s,f);
         if assigned (adataset) then
            adataset.fieldbyname('Latitude').AsFloat := d;
         fLatitude := d;
    end;
  except
  end;
  s := GetWBFormFieldValue(WebGoogleMap,'0','gps_long');
  try
    if (s <> '') and (s<> 'undefined') then
       begin
         d := strtoFloat(s,f);
         if assigned (adataset) then
            adataset.fieldByName('Longitude').AsFloat :=d;
         fLongitude :=d;
       end;
  except
  end;
  s := GetWBFormFieldValue(WebGoogleMap,'0','gps_zoom');
  try
    if (s <> '')  and (s<> 'undefined') then
       begin
         if assigned (adataset) then
            if adataset.findField('zoom') <> nil then
               begin
                 d := strtoFloat(s,f);
                 adataset.fieldByName('zoom').Asinteger :=trunc(d);
                 fzoom :=trunc(d);
               end;
       end;
  except
  end;
  s := GetWBFormFieldValue(WebGoogleMap,'0','gm_poly_kml');
  try
    if (s <> '') and (s<> 'undefined') then
       begin
         if assigned (adataset) then
            if adataset.FindField('polygones')<> nil then
               begin
                 adataset.fieldByName('polygones').AsString :=s;
                 fPolygones :=s;
               end;
       end;
  except
  end;
  SetWBFormFieldValue (WebGoogleMap,'0','gps_changed','0');
end;

procedure TframeGoogleMap.ChargeGoogleMap(aText: string; Dragging : boolean = false; DrawPolygon : boolean = true);
begin
  Adresse := aText;
  ChargeGoogleMap(0,0,dragging,DrawPolygon);
end;

procedure TframeGoogleMap.ChargeGoogleMap (ADataset : TDataSet; alat,aLong : Double; aZoom : Integer; aCommune,ACodeInsee,ANom : AnsiString; Dragging : boolean = false; DrawPolygon : boolean = true);
begin
  Latitude := aLat;
  Longitude := aLong;
  Zoom := aZoom;
  Adresse := aCommune;
  CodeInsee := aCodeInsee;
  Nom := aNom;
  ChargeGoogleMap(0,0,dragging,drawPolygon);
end;

procedure TframeGoogleMap.ChargeGoogleMap(aWidth,aHeight : integer; Dragging : boolean = false; DrawPolygon : boolean = true);
var
  s1 : string;
  f : TFormatSettings;
  drag : string;
  drawPl : string;

begin
  aWidth := webGoogleMap.Width;
  aHeight := webGoogleMap.Height;
  f.DecimalSeparator := '.';
  if Dragging then
     drag:='dragging'
   else
     Drag := 'nodragging';

  if DrawPolygon then
     drawpl:='drawpolygon'
   else
     DrawPL := 'nodrawpolygon';

  s1 := 'http://services.itbfr.org/apps/hector/googlemap.asp?adresse='+
      HtmlEncode(ReplaceStrStr(fadresse,'''',' '));
       if fCodeInsee<> '' then
          s1 := s1+','+ fCodeInsee;
       s1:= s1+
       '&lat='+floattostr(fLatitude,f)+
       '&long='+floattostr(fLongitude,f)+
       '&width='+inttostr(aWidth-50)+
       '&height='+intToStr(aHeight-40)+
       '&zoom='+IntToStr(fzoom)+
       '&dragging='+drag+
       '&drawpolygon='+drawPl;

  if AnsiCompareText (s1 , WebGoogleMap.locationUrl) <> 0 then
     WebGoogleMap.Navigate(s1);
//    url := 'http://whatismyuseragent.dotdoh.com/';
//    flags:=0;
//    targetframe:=varnull;
//    postdata:=varnull;
//    headers:='User-Agent:Mozilla/5.0 (iPhone; U; CPU iPhone OS 2_2 like Mac OS X; en) AppleWebKit/525.18.1 (KHTML, like Gecko) Version/3.1.1 Mobile/5G77 Safari/525.20'+ #13#10;
//    WebBrowser.navigate(url, flags, targetframe, PostData, headers);

  // Dessine les polygones

//  SetWBFormFieldValue(WebGoogleMap,'0','gm_poly_kml',fPolygones);
//  WBExecuteJavascript(WebGoogleMap,'drawGMPolygon('+fPolygones+');')
end;

procedure TframeGoogleMap.edtGMAdresseKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if key=vk_return then
     begin
       // envoi le contenu de la saisie à gm pour afficher la carte
       btnGMSearchClick(Sender);
     end;
end;

procedure TframeGoogleMap.addGMAdresse(aAdresse,aTitle: string);
begin
  WBExecuteJavascript(WebGoogleMap,'addGMAdress('''+aAdresse+','+aTitle+''');');
end;

procedure TframeGoogleMap.btnCopierGoogleMapLinkClick(Sender: TObject);
var
  f : TFormatSettings;

begin
  f.DecimalSeparator := '.';
  if fzoom = 0 then
     begin
       ChangeLatLongParcelle (dataset);
       fzoom := 12;
     end;

  clipboard.AsText := 'https://maps.googleapis.com/maps/api/staticmap?center='+floattostr(fLatitude,f)+','+floattostr(fLongitude,f)+'&zoom='+IntToStr(fzoom)+'&maptype=hybrid&size=640x640&format=png32&scale=2';
(*
function updateImage() {
   var baseUrl = "http://maps.google.com/maps/api/staticmap?";

   var params = [];

   if (!document.getElementById("mapFitCHECKBOX").checked) {
     params.push("center=" + map.getCenter().lat().toFixed(6) + "," + map.getCenter().lng().toFixed(6));
     params.push("zoom=" + map.getZoom());
   }

   var markerSize = document.getElementById("markerSizeSELECT").value;
   var markerColor = document.getElementById("markerColorSELECT").value;
   var markerLetter = document.getElementById("markerLetterSELECT").value;
   var markerParams = [];
   if (markerSize != "") markerParams.push(markerSize);
   if (markerColor != "") markerParams.push(markerColor);
   if (markerLetter != "") markerParams.push(markerLetter);

   var markersArray = [];
   for (var i = 0; i < markers.length; i++) {
     if (document.getElementById("markerTypeCHECKBOX").checked) {
       markersArray.push(markers[i].getTitle().replace(" ", "+", "g"));
     } else {
       markersArray.push(markers[i].getLatLng().lat().toFixed(6) + "," + markers[i].getLatLng().lng().toFixed(6));
     }
   }
   if (markersArray.length) {
     var markersString = markerParams.join("|");
     if (markerParams.length) markersString += "|";
     markersString += markersArray.join("|");
     params.push("markers=" + markersString);
   }

   var polyColor = "color:0x" + document.getElementById("polyColorSELECT").value + document.getElementById("polyAlphaSELECT").value;
   var polyWeight = "weight:" + document.getElementById("polyWeightSELECT").value;
   var polyParams = polyColor + "|" + polyWeight;
   for (var i = 0; i < polys.length; i++) {
     var poly = polys[i];
     var polyLatLngs = [];
     for (var j = 0; j < poly.getVertexCount(); j++) {
       polyLatLngs.push(poly.getVertex(j).lat().toFixed(5) + "," + poly.getVertex(j).lng().toFixed(5));
     }
     params.push("path=" + polyParams + "|" + polyLatLngs.join("|"));
   }
   if (map.getCurrentMapType() == G_SATELLITE_MAP) {
     params.push("maptype=satellite");
   }
   if (map.getCurrentMapType() == G_HYBRID_MAP) {
     params.push("maptype=hybrid");
   }
   if (map.getCurrentMapType() == G_PHYSICAL_MAP) {
     params.push("maptype=terrain");
   }

   params.push("size=" + document.getElementById("mapWidthTEXT").value + "x" + document.getElementById("mapHeightTEXT").value);
   var img = document.createElement("img");
   //img.src = baseUrl + params.join("&") + "&sensor=false&key=ABQIAAAA-O3c-Om9OcvXMOJXreXHAxSsTL4WIgxhMZ0ZK_kHjwHeQuOD4xSbZqVZW2U_OWOxMp3YPfzZl2GavQ";
   img.src = baseUrl + params.join("&") + "&sensor=false&key=ABQIAAAAjU0EJWnWPMv7oQ-jjS7dYxSPW5CJgpdgO_s4yyMovOaVh_KvvhSfpvagV18eOyDWu7VytS6Bi1CWxw";
   document.getElementById("staticMapIMG").innerHTML = "";
   document.getElementById("staticMapIMG").appendChild(img);

   document.getElementById("staticMapURL").innerHTML = baseUrl + params.join("&") + "&sensor=TRUE_OR_FALSE&key=YOUR_KEY_HERE";
}

    GEvent.addListener(map, "moveend", function(marker, point) {
      updateImage();
    });
    GEvent.addListener(map, "maptypechanged", function(marker, point) {
      updateImage();
    });
    GEvent.addListener(map, "click", function(overlay, latlng) {
      if (latlng && !editingNow) {
        createPolyAt(latlng);
      }
      updateImage();
     });
    geocoder = new GClientGeocoder();
    updateImage();


  GEvent.addListener(marker, 'dragend', function() {
    updateImage();
  });
    

*)
(*
var
  IdHTTP1:Tidhttp;
  MyStreamt:TMemoryStream;
  jp:TJpegImage;
begin
  MyStreamt:=TMemoryStream.Create; { ou tout autre TStream }
  Try
    IdHTTP1:=Tidhttp.Create(nil);
    Try
      IdHTTP1.Get('http://www.developpez.biz/images/logo.jpg',Mystreamt);
    except
      ShowMessage('Fichier indisponible');
      Exit;
    End;
    Mystreamt.Seek(0, soFromBeginning);  { on rembobine le stream }
    jp:=TJpegImage.Create;
    Try
      jp.LoadFromStream(MyStreamt);
      Image1.Picture.Assign(jp);
    Finally
      jp.free;
    End;
  Finally
    IdHTTP1.Free;
    MyStreamt.Free;
  End;
end;
*)

end;

procedure TframeGoogleMap.btnGMSearchClick(Sender: TObject);
begin
  GMSearch (edtGMAdresse.text,'');
end;

procedure TframeGoogleMap.GMSearch (aText,aTitle : string);
begin
  WBExecuteJavascript(WebGoogleMap,'searchGMAdress('''+atext+''');');
  SetWBFormFieldValue (WebGoogleMap,'0','gps_changed','1');
end;

procedure TframeGoogleMap.btnGoogleMapKmlClick(Sender: TObject);
var
  s : string;
  n: TJvXMLTree;
  m : TJvXMLNode;

begin
   s := GetWBFormFieldValue(WebGoogleMap,'','gm_poly_kml');
// ajouter le nom de la parcelle dans la balise <Placemark><name></name>
  n := TJvXMLTree.Create ('','',nil);
  try
    n.Text := s;
    m := n.FindNamedNode('Placemark');
    m.AddNode('name',fnom);
    s := n.AsText;
  finally
    n.free;
  end;
  clipboard.AsText := s;
end;

end.
