{ 08/05/2018 22:32:05 (GMT+2:00) > [herve.escriou] checked in   }
{ 26/03/2018 21:55:30 (GMT+2:00) > [sysdba] checked in   }
{ 14/10/2015 18:42:37 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.62.34)  }
{ 19/09/2013 22:59:08 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 03/09/2013 23:57:17 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 30/08/2013 09:38:32 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.190.140)  }
{ 25/06/2013 22:58:46 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 25/06/2013 00:04:39 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 23/06/2013 22:58:01 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 12/06/2013 21:17:21 (GMT+2:00) > [lemaire] checked in \\(Checked out to 192.168.1.28)  }
{ 11/06/2013 23:28:26 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 11/06/2013 23:27:52 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 09/06/2013 16:29:22 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 24/05/2013 23:04:05 (GMT+2:00) > [escriou2] checked in   }
unit CtnCommunesLib;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
{$ifdef AppliHector}
  DB,
  DbCtrls,StdCtrls, CtnDBCtrls,
{$endif}
  HeCtn;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnCommunes = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FCodeInsee : integer;
    FCodePostal : Ansistring;
    FNom : Ansistring;
    fnompra : Ansistring;
    flatitude : Double;
    flongitude :Double;
    fidStation_pluvio : Integer;
    fidStation_etp : Integer;
    fRegion_itb : AnsiString;
    fBetterave : Boolean;
    fInsee : AnsiString;
    fCanton :Integer;
    fCodeRegion : Integer;
    fIdCodeRegion : Integer;
    fZoom : Integer;
    fIdCodeRegionITB : Integer;
    procedure SetcodeInsee (value : integer);
    procedure setLatitude (value : double);
    procedure setLongitude (value : double);
    procedure setAltitude (value : double);
    function GetRegion_itb: AnsiString;
    procedure Setregion_itb(const Value: AnsiString);
    function getIdCodeRegionITB: Integer;
    procedure setIdcoderegionITB(const Value: Integer);
  public
    { Déclarations publiques }
   constructor Create (AOwner : TComponent); override;
   class procedure SetupFieldsProperties; override;
   procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
   Property CodeInsee : integer read Fcodeinsee write SetcodeInsee;
   Property Nom : Ansistring read FNom write FNom;
   Property codePostal : Ansistring read FCodePostal write FCodePostal;
   property nompra : Ansistring read fnompra write fnompra;
   property Latitude : Double read flatitude write setlatitude;
   property Longitude : Double read flongitude write setlongitude;
   property idStation_pluvio : Integer read fIdStation_pluvio write fIdStation_pluvio;
   property idStation_etp : Integer read fIdStation_etp write fIdStation_etp;
   property Region_itb : AnsiString read GetRegion_itb write Setregion_itb;
   property Betterave : Boolean read fbetterave write fbetterave;
   property Insee : AnsiString read fInsee write fInsee;
   property Canton :Integer read fCanton write fcanton;
   property CodeRegion : Integer read fCodeRegion write fcoderegion;
   property IdCodeRegion : Integer read fIdCodeRegion write fIdcoderegion;
   property Zoom : Integer read fZoom write fZoom;
   property IdCodeRegionITB : Integer read getIdCodeRegionITB write setIdcoderegionITB;
  published
    { Déclarations publiées }
   property CtnDataSet;
   property CtnParentList;
   property CtnList;
   property LoadResult;
   property ReadWrite;
   PROPERTY OnAfterLoad;
   Property _00_CodeInsee : integer read Fcodeinsee write SetcodeInsee;
   Property _10_Nom : Ansistring read FNom write FNom;
   Property _20_codePostal : Ansistring read FCodePostal write FCodePostal;
   property _25_nompra : Ansistring read fnompra write fnompra;
   property _30_Latitude : Double read flatitude write setlatitude;
   property _35_Longitude : Double read flongitude write setlongitude;
   property _40_idStation_pluvio : Integer read fIdStation_pluvio write fIdStation_pluvio;
   property _45_idStation_etp : Integer read fIdStation_etp write fIdStation_etp;
   property _50_Region_itb : AnsiString read getRegion_itb write setregion_itb;
   property _55_Betterave : Boolean read fbetterave write fbetterave;
   property _60_Insee : AnsiString read fInsee write fInsee;
   property _65_Canton :Integer read fCanton write fcanton;
//   property _70_CodeRegion : Integer read fCodeRegion write fcoderegion;
   property _75_IdCodeRegion : Integer read fIdCodeRegion write fIdcoderegion;
   property _80_Zoom : Integer read fZoom write fZoom;
   property _100_IdCodeRegionITB : Integer read getIdCodeRegionITB write setIdcoderegionITB;
  end;


  (* Classe composant *)
type
  TCtnCommunes = class(TCustCtnCommunes)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    function GetTableName : string; override;
    function GetAliasDatabase : string; override;
    function GetChildCtnClass : TCtnClass; override;
  public
    { Déclarations publiques }
  published
    { Déclarations publiées }
    property PrepareDictionary;
    property CtnMasterSource;
    property CtnMasterFields;
  end;

function GetInfoCommune (lat,long : Double; aCommune : TCustCtnCommunes): Boolean; overload;
function GetInfoCommune (anom : string; aCommune : TCustCtnCommunes): Boolean; overload;
function GetInfoCommune (Insee : integer; aCommune : TCustCtnCommunes): Boolean; overload;

procedure Register;

implementation

uses
  CtnDBTools,CtnConsts,IDDictios,CtnSysTools,
  Dictios,Constantes,
  GMGeoCode,GMConstants,GMMap,
  IdHTTP,IdUri,
//  superobject,
  MSXML;

(*
procedure response(const This, Params: ISuperObject; var Result: ISuperObject);
var
  obj: ISuperObject;
begin
  with SearchForm.ResultList.Items do
  begin
    BeginUpdate;
    try
      Clear;
      case Params.I['responseStatus'] of
        200:
          for obj in Params['responseData.results'] do
            Add(obj.Format('%visibleUrl% - (%unescapedUrl%)'));
        else
          Add(Params.S['responseDetails']);
      end;
    finally
      EndUpdate;
    end;
  end;
end;

procedure TSearchForm.goClick(Sender: TObject);
var
  req: IXMLHttpRequest;
  o: ISuperObject;
begin
  req := {$IFDEF VER230}CoXMLHTTP{$ELSE}CoXMLHTTPRequest{$ENDIF}.Create;
  req.open('GET', 'http://www.google.com/uds/GwebSearch?callback=response&rsz=large&v=1.0&q='+ UTF8Encode(GSearch.Text), false, EmptyParam, EmptyParam);
  req.send(EmptyParam);
  o := so;
  o.M['response'] := response;
  o[req.responseText];
end;
*)

function GetInfoCommune (lat,long : Double; aCommune : TCustCtnCommunes): Boolean; overload;
var
  geoc : TGMGeoCode;
  i :integer;
  IdHTTP: TIdHTTP;
  strResponse: string;
  Comm : TCustCtnCommunes;

function lectureParam(geo: TGeoResult; aParam : string) : string;
var
  j : Integer;

begin
  for j := 0 to geo.AddrCompList.Count-1 do
  begin
    if geo.AddrComplist[j].AddrCompTypeList.CommaText=aParam then
       begin
         result := Geo.AddrCompList[j].LongName;
         Exit;
       end;
  end;
end;

begin
  IdHTTP := TIdHTTP.Create(nil);
  try
    try
      strResponse := IdHTTP.Get( TIDUri.UrlEncode(
          'http://maps.googleapis.com/maps/api/geocode/xml?latlng=' +
          FloatToStr(lat)+','+floatToStr(long) + '&sensor=true')); //'&key=' + googleMapKey));
    except
    end;
  finally
    IdHTTP.Free;
  end;
  if strResponse= '' then Exit;
  
  geoc := TGMGeoCode.Create(nil);
  try
    geoc.Language := French;
//    geoc.Geocode(lat,long);
    geoc.XMLData.Text := strResponse;
    //geoc.ParseData;

//    if Geoc.GeoStatus = gsWithoutState then Exit;
    for i := 0 to GeoC.Count - 1 do
    begin
      if GeoC[i].TypeList.CommaText='locality,political' then
         aCommune.Nom := lectureParam(GeoC[i],'locality,political')
       else
      if GeoC[i].TypeList.CommaText='postal_code' then
         aCommune.codePostal := lectureParam(GeoC[i],'postal_code');

    end;
  finally
    geoc.Free;
  end;

  Comm := TCtnCommunes.CreateWithDataset(nil);
  try
    Comm.codePostal := aCommune.codePostal;
    Comm.Nom := aCommune.Nom;
    Comm.Locate('codepostal;nom');
    if Comm.CodeInsee <> 0 then
       begin
         aCommune.CodeInsee := Comm.CodeInsee;
         aCommune.idStation_pluvio := Comm.idStation_pluvio;
         aCommune.idStation_etp := Comm.idStation_etp;
       end;
  finally
    Comm.Free;
  end;

end;

(*
function _GetInfoCommune (lat,long : Double; aCommune : TCustCtnCommunes): Boolean; overload;
var
  IdHTTP: TIdHTTP;
  strResponse, str1, str2: string;
  googleMapKey: string;
  o,o2 : ISuperObject;
  item: TSuperAvlEntry;

begin
  IdHTTP := TIdHTTP.Create(nil);
  googleMapKey := 'ABQIAAAAwC9su3esiD51KRzlsf_8lhSxujWPZsO_lQ8KBr_DKpYHR3RvVxRsH2H9mP6iPvRG7ZCp59Xk_Jg2hg';
  try
    strResponse := IdHTTP.Get( TIDUri.UrlEncode(
          'http://maps.googleapis.com/maps/api/geocode/xml?latlng=' +
          FloatToStr(lat)+','+floatToStr(long) + '&sensor=true')); //'&key=' + googleMapKey));

    o := so (strResponse);
    if o['status'].AsString ='OK' then
       begin
        o2:= o['results'];
        o2 := O2.AsArray[0]['address_components'];

        for item in o2.AsArray [1].AsObject do
        begin
          str1 :=item.Name;
          str2 :=item.Value.AsString;
        end;
//"types" : [ "locality","political" ] 1
//"types" : [ "postal_code" ]
//"types" : [ "administrative_area_level_2", "political" ]

        str1 := o2.AsArray[1]['long_name'].asstring;
       end;

    aCommune.Nom := str1;

  finally
    IdHTTP.Free;
  end;


//https://developers.google.com/maps/documentation/geocoding/?hl=fr#ReverseGeocoding
//'http://maps.googleapis.com/maps/api/geocode/json?latlng=40.714224,-73.961452&sensor=true_or_false'

end;
*)


function GetInfoCommune (anom : string; aCommune : TCustCtnCommunes): Boolean; overload;
var
  IdHTTP: TIdHTTP;
  strResponse, str1, str2: string;
  sList:TStringList;
  googleMapKey: string;

begin
  IdHTTP := TIdHTTP.Create(nil);
  sList := TStringList.Create;
  googleMapKey := 'ABQIAAAAwC9su3esiD51KRzlsf_8lhSxujWPZsO_lQ8KBr_DKpYHR3RvVxRsH2H9mP6iPvRG7ZCp59Xk_Jg2hg';
  try
    strResponse := IdHTTP.Get( TIDUri.UrlEncode(
          'http://maps.google.com/maps/geo?q=' +
          (aNom) + '&output=csv&key=' + googleMapKey));
      sList.LineBreak := ',';
      sList.Text := strResponse;

    str1:= sList[2];
    str2 := sList[3];
    aCommune.Nom := aNom;
    aCommune.Latitude := StrToFloat (str1);
    aCommune.Longitude := StrToFloat (str2);
  finally
    IdHTTP.Free;
    sList.Free;
  end;
end;

function GetInfoCommune (Insee : integer; aCommune : TCustCtnCommunes): Boolean; overload;
begin
  aCommune.FCodeInsee := Insee;
  aCommune.Load;
end;



constructor TCustCtnCommunes.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := 'IdRecord';
  KeyFieldCount := 1;
end;

function TCustCtnCommunes.getIdCodeRegionITB: Integer;
begin
  Result := fIdCodeRegionITB;
  if Result = 0 then
  if Dictionnaires <> nil then
     Result := Dictionnaires.LibelleReduitToID(iddic[diDicDelegation],cLangage,0,fRegion_itb,Self.AliasDatabase);
end;

function TCustCtnCommunes.GetRegion_itb: AnsiString;
begin
  Result := fRegion_itb;
end;

procedure TCustCtnCommunes.setAltitude(value: double);
begin
(*
  if Value <> FAltitude then Modified := true;
  fAltitude := Value;
*)
end;

procedure TCustCtnCommunes.SetCodeInsee (value : integer);
begin
  if Value <> FCodeInsee then Modified := true;
  FCodeInsee := Value;
  fInsee := PadChleftStr(IntToStr(fCodeInsee),'0',5);
end;

procedure TCustCtnCommunes.setIdcoderegionITB(const Value: Integer);
begin
  if Dictionnaires <> nil then
     fRegion_itb := Dictionnaires.IDToLibelleReduit(iddic[diDicDelegation],cLangage,0,Value,Self.AliasDatabase);
end;

procedure TCustCtnCommunes.setLatitude(value: double);
begin
  if Value <> FLatitude then Modified := true;
  flatitude := Value;
end;

procedure TCustCtnCommunes.setLongitude(value: double);
begin
  if Value <> FLongitude then Modified := true;
  flongitude := Value;
end;

class procedure TCustCtnCommunes.SetupFieldsProperties;
begin
   with FieldInfoByName ('codeinsee') do
   begin
     ReadOnly := false;
     Required := true;
     Visible := true;
     DisplayLabel := 'Code Insee';
   end;
   with FieldInfoByName ('codepostal') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Code postal';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
     Size := 5;
   end;
   with FieldInfoByName ('nom') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Nom';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
     Size := 60;
   end;
   with FieldInfoByName ('nompra') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Petite région agricole';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
     Size := 60;
   end;
   with FieldInfoByName ('latitude') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Latitude';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('longitude') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Longitude';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('idStation_pluvio') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Station météo pluvio';
     EditMask := '';
     Visible := true;
     Dictionary := diDicStationMeteo;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('idStation_etp') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Station météo etp';
     EditMask := '';
     Visible := true;
     Dictionary := diDicStationMeteo;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('region_itb') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Région ITB';
     EditMask := '';
     Visible := false;
     Dictionary := diDicDelegation;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('idCodeRegionitb') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Région ITB';
     EditMask := '';
     Visible := true;
     Dictionary := diDicDelegation;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('betterave') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Betterave présente';
     EditMask := '';
     Visible := true;
     Dictionary := diDicListePRA;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('canton') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Canton';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('idcoderegion') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Région';
     EditMask := '';
     Visible := true;
     Dictionary := diDicListeRegions;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
end;

procedure TCustCtnCommunes.Setregion_itb(const Value: AnsiString);
begin
  fRegion_itb := Value;
end;

procedure TCustCtnCommunes.SetupChildCtnObject (Owner : TCtnObjectList);
begin
end;

function TCtnCommunes.GetTableName : string;
begin
  Result := 'COMMUNES';
end;

function TCtnCommunes.GetAliasDatabase : string;
begin
  Result := stAliasHector_Base;
end;

function TCtnCommunes.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnCommunes;
end;



procedure Register;
begin
  RegisterComponents('Heobject',[TCtnCommunes]);
end;

Initialization
  try
    RegisterClasses([TCustCtnCommunes,TCtnCommunes]);
  except
  end;
end.
