{   PROJET : Objets containers
    unité HeCtnXml.pas
    Mise à jour le 15/08/2010
    Copyright (c) 85,2015 Hervé Escriou,  Ver 6.0   }
unit HeCtnXML;

interface

uses
  HeCtn,
{$ifndef android}
  HeCtnSession,
  MiddlexRTTI,
{$endif}
  Classes,DB,
  IdBaseComponent, IdComponent, IdTCPConnection, IdTCPClient,idhttp,
//  SOAPConsts,
{$ifndef LibCtnHEDesign}
//  SOAPOXParser,SOAPDispatcher,
{$endif}
  XMLDataset;

type
  TXMLCtnObject = class (TCollectionItem)
  private
    FAliasDatabasename : Ansistring;
    FCreateDataset : boolean;
    FCreateCtnLink : boolean;
    FCtnMasterFields : Ansistring;
    FLinkFieldByName : boolean;
    FMergeToMaster : boolean;
    FCtnObjectName : Ansistring;
    FPrepareDictionary : boolean;
    FReadWrite : boolean;
    FCtnObject : TCustomCtnObject;
    FCtnObjectClassName : Ansistring;
    FChildCtnObject : TCollection;
    function GetCreateDataset : boolean;
    procedure setCreateDataset (value : boolean);
    procedure setCtnObject (value : TCustomCtnObject);
    function GetCreateCtnLink : boolean;
    procedure setCreateCtnLink (value : boolean);
    function GetCtnMasterFields : Ansistring;
    procedure setCtnMasterFields (value : Ansistring);
    function GetCtnObjectName : Ansistring;
    procedure setCtnObjectName (value : Ansistring);
    function GetAliasDatabaseName : Ansistring;
    procedure setAliasDatabaseName (value : Ansistring);
    function GetCtnObjectClassName : Ansistring;
    procedure setCtnObjectClassName (value : Ansistring);
    function GetLinkFieldByName : boolean;
    procedure setLinkFieldByName (value : boolean);
    function GetMergeToMaster : boolean;
    procedure setMergeToMaster (value : boolean);
    function GetPrepareDictionary : boolean;
    procedure setPrepareDictionary (value : boolean);
    function GetReadWrite : boolean;
    procedure setReadWrite (value : boolean);
    function GetChildCtnObject : TCollection;
  public
    constructor Create (Collection: TCollection); override;
    destructor destroy; override;
    procedure Clear;
    property CtnObject : TCustomCtnObject write SetCtnObject;
    function CreateNewCtnObject (AOwner : TComponent; ACtnSession : TCtnSession; GetIPEvent : TCtnIPSessionEvent) : TCustomCtnObject;
    property MergeToMaster : boolean read GetMergeToMaster write SetMergeToMaster;
    property PrepareDictionary : boolean read GetPrepareDictionary write SetPrepareDictionary;
    property ReadWrite : boolean read GetReadWrite write SetReadWrite;
  published
    property AliasDatabaseName : Ansistring read GetAliasDatabaseName write SetAliasDatabaseName;
    property ClassnameObject : Ansistring read GetCtnObjectClassName write SetCtnObjectClassName;
    property CreateDataset : boolean read GetCreateDataset write SetCreateDataset;
    property CreateCtnLink : boolean read GetCreateCtnLink write SetCreateCtnLink;
    property CtnMasterFields : Ansistring read GetCtnMasterFields write SetCtnMasterFields;
    property LinkFieldByName : boolean read GetLinkFieldByName write SetLinkFieldByName;
    property CtnObjectName : Ansistring read GetCtnObjectName write SetCtnObjectName;
    property NodeChildCtnObject : TCollection read GetChildCtnObject;
  end;

  TXMLCtnObjectNode = class (TCollectionItem)
  private
    FCtnObjectDetail : TXMLCtnObject;
    FName : Ansistring;
    function GetCtnObjectDetail : TXMLCtnObject;
    procedure setCtnObjectDetail (value : TXMLCtnObject);
  protected
  public
    constructor Create (Collection: TCollection); override;
    destructor Destroy; override;
  published
    property CtnObjectDetail : TXMLCtnObject read GetCtnObjectDetail write SetCtnObjectDetail;
    property Name : Ansistring read FName write FName;
  end;

  TXMLCtnObjectList = class (TXMLCtnObjectNode)
  private
    FEnabledAddInsert : boolean;
    FReadWrite : boolean;
    FRenumIdObject : boolean;
    FRenumIncIDObject : integer;
    FSorted : boolean;
  protected
  public
    property EnabledAddInsert : boolean read FEnabledAddInsert write FEnabledAddInsert;
    property ReadWrite : boolean read FReadWrite write FReadWrite;
    property RenumIdObject : boolean read FRenumIdObject write FRenumIDObject;
    property RenumIncIDObject : integer read FRenumIncIDObject write FRenumIncIDObject;
    property Sorted : boolean read FSorted write FSorted;
  published
  end;

type
  TCtnQuickRTTI = class (TMiddlexQuickRTTI)
  private
    FOutputOnlyModified : boolean;
  protected
    function outputXML : Ansistring; override;
    procedure inputXML (sXML : Ansistring); override;
  public
    constructor Create; override;
    property OutputOnlyModified : boolean read FOutputOnlyModified write FOutputOnlyModified;
  end;

  TCtnQuickRTTI2 = class (TCtnQuickRTTI)
  private
  protected
    function outputXML : Ansistring; override;
  public
  end;


type
  TXMLSoapDataset = class (TXMLDataset)
  private
    FAliasDatabaseName : Ansistring;
    FSelectSQL : TStringList;
    FSQLParams : TParams;
    FActive : boolean;
    FSoapPort : integer;
    FSoapHost : Ansistring;
    FServer : Ansistring;
    FXML : Ansistring;
    procedure SetActive (value : boolean);
    procedure SetSelectSQL (value : TStringList);
    procedure LoadFromXML;
    procedure SetSQLParamsAsXML (value : Ansistring);
    function GetSQLParamsAsXML : Ansistring;
    procedure setAliasDatabaseName (value : Ansistring);
  protected
    procedure SetDataset(ADataSet: TDataSet); override;
  public
    constructor Create (AOwner : TComponent); override;
    destructor Destroy; override;
    property XML : AnsiString read FXML;
    property SQLParamsAsXML : AnsiString read GetSQLParamsAsXML write SetSQLParamsAsXML;
    procedure SaveToStreamAsXML (stream : TStream);
    procedure LoadWithSoap (dataOnly : boolean);
  published
    property Active : boolean read FActive write SetActive;
    property AliasDatabaseName : AnsiString read FAliasDatabaseName write SetAliasDatabaseName;
    property SelectSQL : TStringList read FSelectSQL write SetSelectSQL;
    property Server : AnsiString read FServer write FServer;
    property SoapHost : AnsiString read FSoapHost write FSoapHost;
    property SoapPort : integer read FSoapPort write FSoapPort;
    property SQLParams : TParams read FSQLParams write FSQlparams;
  end;

implementation

uses
  Windows,
{$ifdef fmx}
  fmx.Forms,
{$else}
  Forms,
{$endif}
  typinfo,Middlex,SysUtils,XMLDatasetUtils,HttpApp,Constantes,
//  ObjetsStatutLib,
  XMLTools,jclMime,
  SoapClient,SetString,
  CtnSysTools,
{$ifdef VER180}
  XDOMCore,
{$else}
{$ifdef ver185}
  XDOM_3_1,
{$else}
  dkaDomCore,
{$endif}
{$endif}
  CtnDbTools,CtnConsts, IDDictios;

{$R CURSOAP.RES}

const
  ApplicationServices = '/service_ctn/webctnsoapserver.dll';
  btag1 ='<';
  btag2 ='>';
  etag1='</';
  etag2='/>';

constructor TXMLSoapDataset.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  Encoding := ekISO_8859_1;
  StringFieldOption := sfAsCDATA;

  FSelectSQl := TStringList.Create;
  FSQlParams := TParams.Create(self);
end;

destructor TXMLSoapDataset.Destroy;
begin
  FSelectSQL.Free;
  FSQlParams.Free;
  inherited Destroy;
end;

procedure TXMLSoapDataset.LoadFromXML;
var
  Stream : TMemoryStream;

begin
  if FXML = '' then exit;
  if Dataset <> nil then
     begin
       Stream := TMemoryStream.Create;
       try
         Stream.Write(PAnsiChar(FXML)^, Length (FXML));
         Stream.Position := 0;
         LoadFromStream (stream);
       finally
         Stream.Free;
       end;
     end;
end;

procedure TXMLSoapDataset.SetDataset(ADataSet: TDataSet);
begin
  inherited SetDataset (ADataset);
  LoadFromXML;
end;

procedure TXMLSoapDataset.SetActive (value : boolean);
begin
  if FActive = value then exit;
  if Value then
     begin
       LoadWithSoap (false);
       LoadFromXML;
     end
   else
     begin
       FXml := '';
     end;
  if FXML = '' then
     FActive := false
   else
     FActive := value;
end;

procedure TXMLSoapDataset.SaveToStreamAsXML (stream : TStream);
begin
  if FXML = '' then exit;
  Stream.Write(PChar(FXML)^, Length (FXML));
  Stream.Position := 0;
end;

procedure TXMLSoapDataset.SetSQLParamsAsXML (value : Ansistring);
(*
var
  i : integer;
  p : TParam;
  fldt : TFieldType;
  XMLparser : TxmlToDomParser;
  XMLdocument : TDomDocument;
  XMLListe : TDomNodeList;
  Node : TDomNode;
  paramName : string;
  paramType : string;
*)

begin
  CtnDbTools.SetSQLParamsAsXML (FSQLParams,value);

(*
  FSQLParams.Clear;
  XMLparser := TxmlToDomParser.Create(nil);
  try
    XMLparser.DOMImpl := TDomImplementation.Create(XMLParser);
    XMLdocument := XMLparser.stringToDom(xmlversion+value);
    XMLliste := GetListeFromTagName(XMLdocument, stParams);
    for i := 0 to XMLListe.length-1 do
    begin
      Node := XMLliste.item(i);
      paramName := NodeToAttributeValue(Node,stName);
      paramtype := NodeToAttributeValue(Node,stDatatype);
      fldt := TFieldType(StringToOrd (TypeInfo(TFieldType),paramType));
      p := FSQLParams.CreateParam (fldt,paramname,ptUnknown);
      case p.datatype of
        ftdatetime,ftdate,fttime :
        p.AsDateTime := StrToDate(MimeDecodeString(Node.textContent));
      else
        p.AsString := MimeDecodeString(Node.textContent);
      end;
    end;

  finally
    XMLdocument.Free;
    XMLParser.Free;
  end;
*)
end;

function TXMLSoapDataset.GetSQLParamsAsXML : Ansistring;
(*
var
  i : integer;
  p : TParam;
*)

begin
  Result := CtnDbTools.GetSQLParamsAsXML (FSQLParams);

(*
  Result := BeginTag(stParams);
  for i := 0 to FSQLParams.Count - 1 do
  begin
    P := FSQLParams.Items [i];
    Result := Result + Begintag(stparam+' '+ stName+'="'+P.Name+'" '+stdatatype+'="'+
    OrdToString (TypeInfo(TFieldType), ord(P.DataType))+
    '"')+MimeEncodeString(P.AsString)+EndTag(stparam);
  end;
  Result := Result+EndTag(stParams);
*)
end;

procedure TXMLSoapDataset.setAliasDatabaseName (value : Ansistring);
begin
  FAliasDatabaseName := value;
  if FSoapHost = '' then
     FSoapHost := GetServerPathFromAlias (value,  RegistryKey);

end;

procedure TXMLSoapDataset.LoadWithSoap (dataOnly : boolean);
var
  MimeEncoded : boolean;
  compressed : boolean;
  Encrypt : boolean;
  Soap : TSoapClientRequest;

begin
  Compressed := true;
  mimeEncoded := true;
  Encrypt := true;
  Soap := TSoapClientRequest.CreateAndLoadSettings (nil,DatabaseName);
  try
    Soap.RequestName := stsqlselect;
    Soap.ClearRequest;
    Soap.Compress := compressed;
    Soap.MimeEncode := mimeEncoded;
    Soap.Encrypt := Encrypt;
    Soap.AddTag(stDataOnly,StrBoolean[dataonly]);
    Soap.AddAndMimeEncode(stAliasdatabase,self.AliasDatabaseName);
    Soap.AddAndCompress(stSelectClause,SelectSQL.Text);
    Soap.AddAndCompress(stSqlparams,SQLParamsAsXML);
    if FSoapHost <> '' then
       SOAP.Host := FSoapHost;
    if FServer <> '' then
       SOAP.Server := FServer;

    Soap.Execute;
    if SOAP.Success then
       begin
         if StrToBoolean(Soap.Values [stSelectResult]) then
            begin
              FXML := DecompressString (Compressed,MimeEncoded,Soap.Values [stResult],Encrypt);
            end;
       end;
  finally
    Soap.Free;
  end;
end;

procedure TXMLSoapDataset.SetSelectSQL (value : TStringList);
begin
  FselectSQL.Assign(Value);
  FSQLParams.ParseSQL (Value.Text,true);
end;

// TCtnQuickRTTI
constructor TCtnQuickRTTI.Create;
begin
  inherited Create;
  OnGetProperty := TCustomCtnObject.GetQuickRTTIProperty;
end;

procedure TCtnQuickRTTI.inputXML (sXML:AnsiString);
var
  max,i,j,k,cmax : integer;
  ftags,s : TStringlist;
  holdclassname,holdtags,thisprop,holdtag : AnsiString;
  Child,cnode,ChildDetail : TMiddlexNode;
  c : TCollection;
  ci : TCollectionItem;
  holdchildXML : AnsiString;
  idx : integer;
  compobj,compchild : TComponent;
  cidx : integer;
  ObjTmp,ObjDetail : TCustomCtnObject;
  dbFieldInfoStr : Ansistring;
  dbFieldInfo : TDbFieldInfoType; //TParamType
  ctnpropname : Ansistring;
  Attr : HeCtn.TAttribute;

begin
  if not Assigned(RTTIObject) then exit;
  ftags := TStringlist.Create;
  try
    Node.ShortTags := true;
    Node.XML := sXML;

    {find any properties that might be "intag"}
    if inTagProperties <> '' then
       begin
         holdtags := inTagProperties;
         while pos(',',holdtags)<>0 do
         begin
           ftags.add (trim(copy(holdtags,1,pos(',',holdtags)-1)));
           delete(holdtags,1,pos(',',holdtags));
         end;

         if holdtags<>'' then
            ftags.add(trim(holdtags));
       end;

    if RTTIObject is TCustomCtnObject then
       begin
         TCustomCtnObject(RTTIObject).Modified := StrToBoolean(Node.Properties.values[stModified]);
       end;
    {read through properties and pull appropriate values}
    max := propertyCount-1;
    for i:= 0 to max do
    begin
      thisprop := propertynames(i);

      idx := Node.IndexByName(thisprop);
      if idx > -1 then
         if Assigned(RTTIObject) then
            begin
              Child := Node.ChildNode(idx) ;
              if self.propertyTypes(i) <> tkClass then
                 begin
                   if RTTIObject is TCustomCtnObject then
                      begin
                        ctnPropName := PropertyFieldName(thisprop);
                        if CtnPropName <> '' then
                           begin
                             dbfieldInfoStr := Child.Properties.values[stdbfi];
                             if dbFieldInfoStr <> '' then
                                dbfieldInfo := TDbFieldInfoType(StringToOrd (TypeInfo(TDbFieldInfoType),dbFieldinfoStr))
                              else
                                dbFieldInfo := dbftInputOutput ;
                             TCustomCtnObject(RTTiObject).SetDBFieldInfo ([ctnpropname],dbfieldinfo);
                           end;
                      end;

                   if inTagProperties = '' then
                      SetValue(thisprop,Child.storedvalue )
                    else
                      begin
                        if ftags.indexof(thisprop)=-1 then
                           SetValue(thisprop,Child.storedvalue)
                         else
                           SetValue(thisprop,Child.Properties.Values[thisprop])
                      end;
                 end
               else
                 if Assigned(TPersistent(childobject(thisprop))) then
                    begin
                      if Childobject(thisprop) is TCtnBlobField then
                         begin
//                           TCtnBlobField(Childobject(thisprop)).AsString := Child.Properties.Values[thisprop];
                           TCtnBlobField(Childobject(thisprop)).AsString := MimeDecodeString(Child.Storedvalue);
                         end
                       else
                         begin
                          {class property}
                          Cache.RTTIObject := TPersistent(childobject(thisprop));
                          Cache.TagName := thisprop;
                          idx := Node.IndexByName(thisprop);
                          if Assigned(Cache.rttiobject) then
                             if idx>-1 then
                                begin
                                  Child := Node.childnode(idx);
                                  holdchildXML := Child.xml;
                                  TMiddleXQuickRTTI(Cache).xml:=holdchildxml;
                                end;
                         end;
                    end;
            end;
    end; {cycle thru properties}

  // Extended Attributes
  if RTTIObject is TCustomCtnObject then
     for i := 0 to TCustomCtnObject(RTTIObject).AttributesCount -1 do
     begin
       Attr := TCustomCtnObject(RTTIObject).Attributes[i];
       if Attr is TAttributeEx then
          begin
            thisProp := Attr.Name;
            idx := Node.IndexByName(ThisProp);
            if idx > -1 then
               begin
                 Child := Node.ChildNode(idx) ;

                 dbfieldInfoStr := Child.Properties.values[stdbfi];
                 if dbFieldInfoStr <> '' then
                    dbfieldInfo := TDbFieldInfoType(StringToOrd (TypeInfo(TDbFieldInfoType),dbFieldinfoStr))
                  else
                    dbFieldInfo := dbftInputOutput ;
                 TCustomCtnObject(RTTiObject).SetDBFieldInfo ([ThisProp],dbfieldinfo);

                 Attr.AsString := Child.StoredValue;
               end;
          end;
     end;

    if RTTIObject is TStrings then
       begin
         TStrings(RTTIObject).clear;
         s := Tstringlist.Create;
         try
           for j:= 0 to node.ChildNodeCount -1 do
            if Assigned(node.childnode(j)) then
               begin
                 s.add(node.childnode(j).body);
               end;
           TStrings(RTTIObject).assign (s);
         finally
           s.free;
         end;
       end;

    if RTTIObject is TCollection then
       begin
         c := TCollection(self.rttiobject);
         c.Clear;
         holdtag := c.itemclass.classname;
         delete(holdtag,1,1);
         cmax := node.childnodecount-1;
         for k:= 0 to cmax do
          if Assigned(node.childnode(k)) then
             if node.childnode(k).ChildNodeCount>0 then
                begin
                  try
                    Child := node.childnode(k);
                    holdclassname:=Child.properties.values[stTYPE];
                    //ci:= NewRegisteredCollectionItem(holdclassname,c);
                    ci := TCollectionItem(GetClass(holdclassname).newinstance).create(c);
                    cache.rttiobject := ci ;
                    cache.tagname := holdtag;
                    TMiddleXQuickRTTI(Cache).XML := node.childnode(k).xml ;
                  except
                    on E:Exception do
                       begin
                         E.message := 'Error Handling class ['+holdclassname+']';
                         raise(E);
                       end;
                  end;
                end;
       end;

    if self.RTTIObject is TCustomCtnObject then
       begin
         ObjTmp := self.RTTIObject as TCustomCtnObject;
         if Assigned(ObjTmp.CtnDetail) then
            begin
              idx := Node.IndexByName('CTNDETAILS');
              Child := Node.childnode(idx);
              holdtag := ObjTmp.CtnDetail.classname;
              delete(holdtag,1,1);
              cmax := Child.ChildNodeCount-1;
              for k:= 0 to cmax do
               if Assigned(Child.childnode(k)) then
                  begin
                    ObjDetail := ObjTmp.LCreateAndAddCtnObject;
                    ChildDetail := Child.childnode(k);
                    holdclassname := ChildDetail.properties.values[stTYPE];
                    cache.rttiobject := ObjDetail;
                    cache.tagname := holdtag;
                    TCtnQuickRTTI(Cache).XML := ChildDetail.xml ;
//                    ObjDetail.Modified := false;
                  end;

              idx := Node.IndexByName('CTNSUPPRESSDETAILS');
              if idx <> -1 then
                 begin
                   Child := Node.childnode(idx);
                   holdtag := ObjTmp.CtnDetail.classname;
                   delete(holdtag,1,1);
                   cmax := Child.ChildNodeCount-1;
                   for k:= 0 to cmax do
                    if Assigned(Child.childnode(k)) then
                       begin
                         ObjDetail := ObjTmp.LCreateAndAddCtnObject;
                         ObjTmp.CtnList.Suppress (objDetail);
                         ChildDetail := Child.childnode(k);
                         holdclassname := ChildDetail.properties.values[stTYPE];
                         cache.rttiobject := ObjDetail;
                         cache.tagname := holdtag;
                         TCtnQuickRTTI(Cache).XML := ChildDetail.xml ;
                       end;
                 end;
            end;

         if Assigned(ObjTmp.CtnObjectNodes) then
            begin
              idx := Node.IndexByName('CTNNODES');
              Child := Node.ChildNode(idx);
              for k := 0 to ObjTmp.CtnObjectNodes.Count -1 do
              begin
                Objdetail := ObjTmp.CtnObjectNodes[k];
                holdtag := Objdetail.classname;
                delete(holdtag,1,1);
//                idx := Child.IndexByName(Objdetail.Name);

                idx := Child.IndexByName(holdTag);
                if idx <> -1 then
                   begin
                     cache.rttiobject := TPersistent(Objdetail) ;
                     cache.tagname := holdtag;
                     TCtnQuickRTTI(Cache).XML := Child.ChildNode(idx).xml ;
//                     ObjDetail.Modified := false;
                   end;
              end;
            end;

       end;
  finally
    ftags.free;
  end;
end;

function TCtnQuickRTTI.outputXML :AnsiString;
var
  i,j,k,max:integer;
  typname:ttypekind;
  q,q2:TMiddleXQuickRTTI;
  holdstream:tmemorystream;
  s:TStrings;
  L:TList;
  C:TCollection;
  holdtags,cname,thisprop,outhold,holdtag:AnsiString;
  ftags:TStringlist;
  clname:AnsiString;
  compobj,compchild:TComponent;
  cnode:TMIddlexnode;
  ObjTmp : TCustomCtnObject;
  ObjDet : TCustomCtnObject;
  dbFieldInfoStr : AnsiString;
  dbFieldInfo : TDbFieldInfoType;
  ctnpropname : AnsiString;
  Attr : HeCtn.TAttribute;

const
  crlf = '';

begin
  outhold := '';
  uniqueString (outhold);
  {Thanks to for catching to error. I added a property "TagClassType" if the item is unassigned}

  if showtype then
     outhold := btag1+tagname+' '+stTYPE+'="'+TagClassType+'" '+'lastmodified="'+DateTimeToStr(Now)+'" '
   else
     outhold := btag1+tagname;

  if objectid <> '' then
     outhold := outhold+' ID="'+objectid+'"';

  if RTTIObject is TCustomCtnObject then
     begin
//       outhold := outhold+' name="'+TCustomCtnObject(RTTIObject).Name+'"';
       if TCustomCtnObject(RTTIObject).Modified then
          outhold := outhold+' '+stmodified+'="'+sttrue+'"';
     end;

  if inTagProperties <> '' then
     begin
       ftags := TStringList.Create;
       holdtags := intagproperties;
       while pos(',',holdtags) <> 0 do
       begin
         ftags.add (trim(copy(holdtags,1,pos(',',holdtags)-1)));
         delete (holdtags,1,pos(',',holdtags));
       end;
       if holdtags <> '' then
          ftags.add (trim(holdtags));

       for i := 0 to propertycount-1 do
        if ftags.indexof(propertynames(i))>-1 then
           begin
             thisprop := propertynames(i);
             typname :=  self.propertyTypes (i);
             if typname <> tkclass then
                outhold := outhold+' '+thisprop+'="'+GetValue(thisprop)+'" ';
           end;
     end;

  // The above line allows us to have collections of items.. like tlist
  outhold := outhold+btag2+crlf;
  for i:= 0 to propertycount-1 do
  begin
    thisprop := propertynames(i);
    typname := self.propertyTypes (i);
    if Typname <> tkclass then
       begin
         dbFieldInfoStr := '';
         if RTTIObject is TCustomCtnObject then
            begin
              ctnPropName := PropertyFieldName(thisprop);
              if CtnPropName <> '' then
                 begin
                   dbFieldInfo := TCustomCtnObject(RTTiObject).AttributeByName(ctnpropname).DBFieldinfo;
                   if dbFieldInfo <> dbftInputOutput then
                      dbFieldInfoStr := ' '+stdbfi+'="'+OrdToString (TypeInfo(TDbFieldInfoType), ord(dbFieldInfo))+'"';
                 end;
            end;

         if intagproperties='' then
            outhold:=outhold+beginTag(thisprop+dbFieldInfoStr)+GetValue(thisprop)+endTag(thisprop)+crlf
          else
            if ftags.indexof(propertynames(i))=-1 then
               outhold:=outhold+endTag(thisprop+dbFieldInfoStr)+GetValue(thisprop)+endTag(thisprop)+crlf
       end
     else
       begin
         if Childobject(thisprop) is TPersistent then
            if Childobject(thisprop) is TCtnBlobField then
               begin
                 outhold:=outhold+beginTag(thisprop)+
                      MimeEncodeString(TCtnBlobField(Childobject(thisprop)).AsString)+EndTag(thisprop)+crlf
               end
             else
               begin
                 try
                   Cache.rttiobject := TPersistent(Childobject(thisprop));
                   if Assigned(Cache.rttiObject) then
                      begin
                        Cache.TagName := thisprop;
                        outhold := outhold + TMiddleXQuickRTTI(Cache).XML;
                      end;
                 except
                   on E:Exception do
                      begin
                        E.message:='Error Outputting for property ['+thisprop+']';
                        raise(e);
                      end;
                 end;
               end;
       end;

  end;
  // Extended Attributes
  if RTTIObject is TCustomCtnObject then
     for i := 0 to TCustomCtnObject(RTTIObject).AttributesCount -1 do
     begin
       Attr := TCustomCtnObject(RTTIObject).Attributes[i];
       if Attr is TAttributeEx then
          begin
            dbFieldInfo := Attr.DBFieldinfo;
            if dbFieldInfo <> dbftInputOutput then
               dbFieldInfoStr := ' '+stdbfi+'="'+OrdToString (TypeInfo(TDbFieldInfoType), ord(dbFieldInfo))+'"';
            outhold:=outhold+beginTag(Attr.Name+dbFieldInfoStr)+Attr.AsString+endTag(Attr.Name)+crlf;
          end;
     end;

  if RTTIObject is TStrings then
     begin
       s:=TStrings(self.rttiobject);
       for k:= 0 to s.Count-1 do
         outhold:=outhold+BeginTag('LINE INDEX="'+inttostr(k)+'"') + s[k] + EndTag('LINE');
     end;

  if RTTIObject is TCollection then
     begin
       c := Tcollection(self.rttiobject);
       max:= c.count-1;
       holdtag:=c.itemclass.classname;
       delete(holdtag,1,1);
       for k:= 0 to max do
       begin
         {create and output any internal items}
         if C.Items[k] is TPersistent then
            begin
              cache.rttiobject:=TPersistent(C.Items[k]) ;
              cache.tagname:= holdtag;
              outhold:=outhold+ TMiddleXQuickRTTI(Cache).xml;
            end;
       end;
     end;

  if self.RTTIObject is TCustomCtnObject then
     begin
       ObjTmp := self.RTTIObject as TCustomCtnObject;
       if Assigned(ObjTmp.CtnDetail) then
          begin
            OutHold := OutHold+BeginTag('CTNDETAILS')+crlf;
            holdtag := ObjTmp.CtnDetail.classname;
            delete(holdtag,1,1);
            for k := 0 to ObjTmp.CountElement -1 do
            begin
              ObjDet := ObjTmp.ObjectItems [k];
              if FOutputOnlyModified and (not ObjDet.OneModified) then
                 ObjDet := nil;

              if ObjDet <> nil then
                 begin
                   cache.rttiobject := TPersistent(ObjDet) ;
                   cache.tagname := holdtag;
                   outhold := outhold+ TMiddleXQuickRTTI(Cache).xml;
                 end;
            end;
            OutHold := OutHold+endTag('CTNDETAILS')+crlf;
            OutHold := OutHold+beginTag('CTNSUPPRESSDETAILS')+crlf;
            holdtag := ObjTmp.CtnDetail.classname;
            delete(holdtag,1,1);
            for k := 0 to ObjTmp.CtnList.SuppressedItemsCount -1 do
            begin
              cache.rttiobject := TPersistent(ObjTmp.CtnList.SuppressedItems [k]) ;
              cache.tagname := holdtag;
              outhold := outhold+ TMiddleXQuickRTTI(Cache).xml;
            end;
            OutHold := OutHold+endTag('CTNSUPPRESSDETAILS')+crlf;
          end;
       if Assigned(ObjTmp.CtnObjectNodes) then
          begin
            OutHold := OutHold+beginTag('CTNNODES')+crlf;
            for k := 0 to ObjTmp.CtnObjectNodes.Count -1 do
            begin
              ObjDet := ObjTmp.CtnObjectNodes [k];
              if (not objDet.OneModified) and FOutputOnlyModified then
                 Objdet := nil;
              if objDet <> nil then
                 begin
                   holdtag := ObjDet.classname;
                   delete(holdtag,1,1);
                   cache.rttiobject := TPersistent(ObjDet);
                   cache.tagname := holdtag;
                   outhold := outhold+ TMiddleXQuickRTTI(Cache).xml;
                 end;
            end;
            OutHold := OutHold+endTag('CTNNODES')+crlf;
            OutHold := OutHold+beginTag('CTNSUPPRESSNODES')+crlf;

            if assigned(ObjTmp.CtnDetail) then
            begin
               holdtag := ObjTmp.CtnDetail.classname;
               delete(holdtag,1,1);
            end else

            for k := 0 to ObjTmp.SuppressedNodesCount -1 do
            begin
              ObjDet := ObjTmp.CtnObjectNodes.SuppressedItems [k];
              holdtag := ObjDet.classname;
              delete(holdtag,1,1);
              cache.rttiobject := TPersistent (Objdet) ;
              cache.tagname := holdtag;
              outhold := outhold+ TMiddleXQuickRTTI(Cache).xml;
            end;
            OutHold := OutHold+EndTag('CTNSUPPRESSNODES')+crlf;
          end;
     end;

 outhold := outhold+EndTag(tagname);
 result:= outhold;
end;

function TCtnQuickRTTI2.outputXML :AnsiString;
var
  i,j,k,max:integer;
  typname:ttypekind;
  q,q2:TMiddleXQuickRTTI;
  holdstream:tmemorystream;
  s:TStrings;
  L:TList;
  C:TCollection;
  holdtags,cname,thisprop,outhold,holdtag:AnsiString;
  ftags:TStringlist;
  clname:AnsiString;
  compobj,compchild:TComponent;
  cnode:TMIddlexnode;
  ObjTmp : TCustomCtnObject;
  ObjDet : TCustomCtnObject;
  dbFieldInfoIOStr : Ansistring;
  dbFieldInfoIO : TDbFieldInfoType;
  fieldInfo: TFieldInfo;
  ctnpropname : Ansistring;
  Attr : HeCtn.TAttribute;
  dbFieldInfo: Ansistring;
  strDic, strTypeSpecific: Ansistring;
const
  crlf = '';

begin
  outhold := '';
  uniqueString (outhold);
  {Thanks to for catching to error. I added a property "TagClassType" if the item is unassigned}

  //debut: balise et type de l'objet
  tagname := 'ctnobject';
  if showtype then
     outhold := btag1+tagname+' '+stTYPE+'="'+TagClassType+'"'
   else
     outhold := btag1+tagname;

  if objectid <> '' then
     outhold := outhold+' ID="'+objectid+'"';


  if RTTIObject is TCustomCtnObject then
     begin
//       outhold := outhold+' name="'+TCustomCtnObject(RTTIObject).Name+'"';
       if TCustomCtnObject(RTTIObject).Modified then
          outhold := outhold+' '+stmodified+'="'+sttrue+'"';
     end;


  if inTagProperties <> '' then
     begin
       ftags := TStringList.Create;
       holdtags := intagproperties;
       while pos(',',holdtags) <> 0 do
       begin
         ftags.add (trim(copy(holdtags,1,pos(',',holdtags)-1)));
         delete (holdtags,1,pos(',',holdtags));
       end;
       if holdtags <> '' then
          ftags.add (trim(holdtags));

       for i := 0 to propertycount-1 do
        if ftags.indexof(propertynames(i))>-1 then
           begin
             thisprop := propertynames(i);
             typname :=  self.propertyTypes (i);
             if typname <> tkclass then
                outhold := outhold+' '+thisprop+'="'+GetValue(thisprop)+'" ';
           end;
     end;

  // The above line allows us to have collections of items.. like tlist
  //liste les details
  outhold := outhold+btag2+crlf;
  //outhold := outhold + TCustomCtnObject(RTTiObject).AsEdiXML2;
  for i:= 0 to propertycount-1 do
  begin
    thisprop := propertynames(i);
    typname := self.propertyTypes (i);
    if Typname <> tkclass then
       begin
         dbFieldInfoIOStr := '';
         if RTTIObject is TCustomCtnObject then
            begin
              ctnPropName := PropertyFieldName(thisprop);
              if CtnPropName <> '' then
                 begin
                   attr := TCustomCtnObject(RTTiObject).AttributeByName(ctnpropname);
                   dbFieldInfoIO := attr.DBFieldinfo;
                   fieldInfo := attr.fieldInfo;
                   if dbFieldInfoIO <> dbftInputOutput then
                      dbFieldInfoIOStr := ' '+stdbfi+'="'+OrdToString (TypeInfo(TDbFieldInfoType), ord(dbFieldInfoIO))+'"';
                   dbFieldInfo := '';
                   dbFieldInfo := ' type="'+OrdToString (TypeInfo(DbiBPFieldType), ord(attr.FieldInfo.RealType))+'" ';
                   case ord(attr.FieldInfo.RealType) of
                   	ord(fldRDate): strTypeSpecific := DateAsEDIStr(attr.AsDate);
                   else
                   	strTypeSpecific := '';
                   end;
                   strDic := '';
                   //attribut se rapporte a un dico
                   if attr.FieldInfo.Dictionary <> diDicVide then
                   		strDic := ' dicValue="'+ utf8encode(attr.AsDictioItem) +'" ';

                   //date
                 end;
            end;

         if intagproperties='' then
           begin
           	attr := TCustomCtnObject(RTTiObject).AttributeByName(ctnpropname);
            outhold := outhold + '<field name="'+CtnPropName+'" '+dbFieldInfo+' value="'+GetValue(thisprop)+'"'+strTypeSpecific+strDic+' />'
         	 end
         else
            if ftags.indexof(propertynames(i))=-1 then
               outhold:=outhold+endTag(thisprop+dbFieldInfoIOStr)+GetValue(thisprop)+endTag(thisprop)+crlf
       end
     else
       begin
         if Childobject(thisprop) is TPersistent then
            if Childobject(thisprop) is TCtnBlobField then
               begin
                 outhold:=outhold+beginTag(thisprop)+
                      MimeEncodeString(TCtnBlobField(Childobject(thisprop)).AsString)+EndTag(thisprop)+crlf
               end
             else
               begin
                 try
                   Cache.rttiobject := TPersistent(Childobject(thisprop));
                   if Assigned(Cache.rttiObject) then
                      begin
                        Cache.TagName := thisprop;
                        outhold := outhold + TMiddleXQuickRTTI(Cache).XML;
                      end;
                 except
                   on E:Exception do
                      begin
                        E.message:='Error Outputting for property ['+thisprop+']';
                        raise(e);
                      end;
                 end;
               end;
       end;

  end;

  // Extended Attributes
  if RTTIObject is TCustomCtnObject then
     for i := 0 to TCustomCtnObject(RTTIObject).AttributesCount -1 do
     begin
       Attr := TCustomCtnObject(RTTIObject).Attributes[i];
       if Attr is TAttributeEx then
          begin
            dbFieldInfoIO := Attr.DBFieldinfo;
            if dbFieldInfoIO <> dbftInputOutput then
               dbFieldInfoIOStr := ' '+stdbfi+'="'+OrdToString (TypeInfo(TDbFieldInfoType), ord(dbFieldInfoIO))+'"';
            outhold:=outhold+beginTag(Attr.Name+dbFieldInfoIOStr)+Attr.AsString+endTag(Attr.Name)+crlf;
          end;
     end;

  if RTTIObject is TStrings then
     begin
       s:=TStrings(self.rttiobject);
       for k:= 0 to s.Count-1 do
         outhold:=outhold+BeginTag('LINE INDEX="'+inttostr(k)+'"') + s[k] + EndTag('LINE');
     end;

  if RTTIObject is TCollection then
     begin
       c := Tcollection(self.rttiobject);
       max:= c.count-1;
       holdtag:=c.itemclass.classname;
       delete(holdtag,1,1);
       for k:= 0 to max do
       begin
         {create and output any internal items}
         if C.Items[k] is TPersistent then
            begin
              cache.rttiobject:=TPersistent(C.Items[k]) ;
              cache.tagname:= holdtag;
              outhold:=outhold+ TMiddleXQuickRTTI(Cache).xml;
            end;
       end;
     end;

  if self.RTTIObject is TCustomCtnObject then
     begin
       ObjTmp := self.RTTIObject as TCustomCtnObject;
       if Assigned(ObjTmp.CtnDetail) then
          begin
            OutHold := OutHold+BeginTag('ctndetails')+crlf;
            holdtag := ObjTmp.CtnDetail.classname;
            delete(holdtag,1,1);
            for k := 0 to ObjTmp.CountElement -1 do
            begin
              ObjDet := ObjTmp.ObjectItems [k];
              if FOutputOnlyModified and (not ObjDet.OneModified) then
                 ObjDet := nil;

              if ObjDet <> nil then
                 begin
                   cache.rttiobject := TPersistent(ObjDet) ;
                   cache.tagname := holdtag;
                   outhold := outhold+ TMiddleXQuickRTTI(Cache).xml;
                 end;
            end;
            OutHold := OutHold+endTag('ctndetails')+crlf;
            (*
            OutHold := OutHold+beginTag('CTNSUPPRESSDETAILS')+crlf;
            holdtag := ObjTmp.CtnDetail.classname;
            delete(holdtag,1,1);
            for k := 0 to ObjTmp.CtnList.SuppressedItemsCount -1 do
            begin
              cache.rttiobject := TPersistent(ObjTmp.CtnList.SuppressedItems [k]) ;
              cache.tagname := holdtag;
              outhold := outhold+ TMiddleXQuickRTTI(Cache).xml;
            end;
            OutHold := OutHold+endTag('CTNSUPPRESSDETAILS')+crlf;
            *)
          end;
       if Assigned(ObjTmp.CtnObjectNodes) then
          begin
            OutHold := OutHold+beginTag('ctnnodes')+crlf;
            for k := 0 to ObjTmp.CtnObjectNodes.Count -1 do
            begin
              ObjDet := ObjTmp.CtnObjectNodes [k];
              if (not objDet.OneModified) and FOutputOnlyModified then
                 Objdet := nil;
              if objDet <> nil then
                 begin
                   holdtag := ObjDet.classname;
                   delete(holdtag,1,1);
                   cache.rttiobject := TPersistent(ObjDet);
                   cache.tagname := holdtag;
                   outhold := outhold+ TMiddleXQuickRTTI(Cache).xml;
                 end;
            end;
            OutHold := OutHold+endTag('ctnnodes')+crlf;
            (*
            OutHold := OutHold+beginTag('CTNSUPPRESSNODES')+crlf;
            holdtag := ObjTmp.CtnDetail.classname;
            delete(holdtag,1,1);
            for k := 0 to ObjTmp.SuppressedNodesCount -1 do
            begin
              ObjDet := ObjTmp.CtnObjectNodes.SuppressedItems [k];
              holdtag := ObjDet.classname;
              delete(holdtag,1,1);
              cache.rttiobject := TPersistent (Objdet) ;
              cache.tagname := holdtag;
              outhold := outhold+ TMiddleXQuickRTTI(Cache).xml;
            end;
            OutHold := OutHold+EndTag('CTNSUPPRESSNODES')+crlf;
            *)
          end;
     end;

 outhold := outhold+EndTag(tagname);
 result:= outhold;
end;

constructor TXMLCtnObject.Create (Collection: TCollection);
begin
  inherited Create (Collection);
  FChildCtnObject := TCollection.Create (TXMLCtnObjectNode);
end;

destructor TXMLCtnObject.Destroy;
begin
  FCtnObject := nil;
  FChildCtnObject.Free;
  inherited Destroy;
end;

procedure TXMLCtnObject.Clear;
begin
  FChildCtnObject.Clear;
end;

function TXMLCtnObject.GetCreateDataset : boolean;
begin
  if FCtnObject <> nil then
     Result := FCtnObject.CreateDataset
   else
     Result := FCreateDataset;
end;

procedure TXMLCtnObject.setCreateDataset (value : boolean);
begin
  if FCtnObject <> nil then
     FCtnObject.CreateDataset := Value;
  FCreateDataset := Value;
end;

function TXMLCtnObject.CreateNewCtnObject (AOwner : TComponent; ACtnSession : TCtnSession; GetIPEvent : TCtnIPSessionEvent) : TCustomCtnObject;
var
  Reference : TCtnClass;
  ObjTmp : TCustomCtnObject;
  i : integer;
  Obj : TCollectionItem;

begin
  result := nil;
  Reference := TCtnClass(GetClass(FCtnObjectClassName));
  if Assigned(Reference) then
     ObjTmp := GetInstanceCtnObject (AOwner,Reference,false)
   else
     begin
       exit;
     end;

  if ObjTmp = nil then exit;

  ObjTmp.AliasDatabase := AliasDatabaseName;
  ObjTmp.CtnSession := ACtnSession;
  ObjTmp.OnGetIPSession := GetIPEvent;
  ObjTmp.CreateDataset := CreateDataset;
  ObjTmp.CtnMasterFields := CtnMasterFields;
  ObjTmp.LinkFieldByName := LinkFieldByName;
  ObjTmp.Name := CtnObjectName;
  ObjTmp.PrepareDictionary := PrepareDictionary;
//  ObjTmp.ReadWrite := ReadWrite;
  ObjTmp.ReadWrite := true;
  ObjTmp.MergeToMaster := MergeToMaster;
  ObjTmp.CreateCtnLink := CreateCtnLink;
  ObjTmp.LoadExtendedAttributes;

  if not ObjTmp.CreateCtnLink then
     for i := 0 to NodeChildCtnObject.Count -1 do
     begin
       obj := NodeChildCtnObject.Items[i];
       if obj is TXMLCtnObjectList then
          begin
            ObjTmp.CtnList := TCtnObjectlist.Create (ObjTmp);
            ObjTmp.CtnMaster := ObjTmp;
            ObjTmp.CtnList.EnabledAddInsert := TXMLCtnObjectList(Obj).EnabledAddinsert;
//           ObjTmp.CtnList.ReadWrite := TXMLCtnObjectList(Obj).ReadWrite;
            ObjTmp.CtnList.ReadWrite := true;
            ObjTmp.CtnList.RenumIdObject := TXMLCtnObjectList(Obj).RenumIdObject;
            ObjTmp.CtnList.RenumIncIdObject := TXMLCtnObjectList(Obj).RenumIncIdObject;
            ObjTmp.CtnList.Sorted := TXMLCtnObjectList(Obj).Sorted;
            ObjTmp.CtnList.Name := TXMLCtnObjectList(Obj).Name;
            ObjTmp.CtnDetail := TXMLCtnObjectList(Obj).CtnObjectDetail.CreateNewCtnObject (ObjTmp,ACtnSession,GetIPEvent);
          end
        else
          if obj is TXMLCtnObjectNode then
             begin
               ObjTmp.InsertNode (TXMLCtnObjectNode(Obj).CtnObjectDetail.CreateNewCtnObject (ObjTmp,ACtnSession,getIPEvent));
             end;
     end;

  Result := ObjTmp;
end;

procedure TXMLCtnObject.setCtnObject (value : TCustomCtnObject);
var
  i : integer;
  ObjCtnList : TXMLCtnObjectList;
  ObjCtnNode : TXMLCtnObjectNode;

begin
  if FCtnObject <> value then
     begin
       Clear;
       FCtnObject := value;
       if FCtnObject.CtnList <> nil then
          begin
            ObjCtnList := TXMLCtnObjectList.Create (FChildCtnObject);

            with ObjCtnList do
            begin
              EnabledAddInsert := FCtnObject.CtnList.EnabledAddInsert;
              ReadWrite := FCtnObject.CtnList.ReadWrite;
              RenumIdObject := FCtnObject.CtnList.RenumIdObject;
              RenumIncIdObject := FCtnObject.CtnList.RenumIncIdObject;
              Sorted := FCtnObject.CtnList.Sorted;
              Name := FCtnObject.CtnList.Name;
              CtnObjectdetail.CtnObject := FCtnObject.CtnList.CtnDetail;
            end;

          end;

       if FCtnObject.CtnObjectNodes <> nil then
          begin
            for i := 0 to FCtnObject.CtnObjectNodes.count -1 do
            begin
              ObjCtnNode := TXMLCtnObjectNode.Create (FChildCtnObject);
              ObjCtnNode.CtnObjectdetail.CtnObject := FCtnObject.CtnObjectNodes [i];
            end;
          end;
     end;
end;

function TXMLCtnObject.GetCreateCtnLink : boolean;
begin
  if FCtnObject <> nil then
     Result := FCtnObject.CreateCtnLink
   else
     Result := false;
end;

procedure TXMLCtnObject.setCreateCtnLink (value : boolean);
begin
  if FCtnObject <> nil then
     FCtnObject.CreateCtnLink := value;
  FCreateCtnLink := value;
end;


constructor TXMLCtnObjectNode.Create (Collection: TCollection);
begin
  inherited Create (collection);
  FCtnObjectDetail := TXMLCtnObject.Create (nil);

end;

destructor TXMLCtnObjectNode.Destroy;
begin
  FCtnObjectDetail.Free;
  inherited Destroy;
end;

function TXMLCtnObject.GetCtnMasterFields: AnsiString;
begin
  if FCtnObject <> nil then
     Result := FCtnObject.CtnMasterFields
   else
     Result := FCtnMasterFields;
end;

function TXMLCtnObject.GetCtnObjectClassName: AnsiString;
begin
  if FCtnObject <> nil then
     Result := FCtnObject.Classname
   else
     Result := FCtnObjectClassName;
end;

function TXMLCtnObject.GetChildCtnObject: TCollection;
begin
  Result := FChildCtnObject;
end;

function TXMLCtnObject.GetCtnObjectName: AnsiString;
begin
  if FCtnObject <> nil then
     Result := FCtnObject.Name
   else
     Result := FCtnObjectName;
end;

function TXMLCtnObject.GetLinkFieldByName: boolean;
begin
  if FCtnObject <> nil then
     Result := FCtnObject.LinkFieldByName
   else
     Result := FLinkFieldByName;
end;

function TXMLCtnObject.GetMergeToMaster: boolean;
begin
  if FCtnObject <> nil then
     Result := FCtnObject.MergeToMaster
   else
     Result := FMergeToMaster;
end;

function TXMLCtnObject.GetPrepareDictionary: boolean;
begin
  if FCtnObject <> nil then
     Result := FCtnObject.PrepareDictionary
   else
     Result := FPrepareDictionary;
end;

function TXMLCtnObject.GetReadWrite: boolean;
begin
  if FCtnObject <> nil then
     Result := FCtnObject.ReadWrite
   else
     Result := FReadWrite;
end;

procedure TXMLCtnObject.setCtnMasterFields(value: AnsiString);
begin
  if FCtnObject <> nil then
     FCtnObject.CtnMasterFields := value;
  FCtnMasterFields := value;
end;

procedure TXMLCtnObject.setCtnObjectClassName(value: AnsiString);
begin
  FCtnObjectClassName := value;
end;

function TXMLCtnObject.GetAliasDatabaseName : AnsiString;
begin
  if FCtnObject <> nil then
     Result := FCtnObject.AliasDatabase
   else
     Result := FAliasDatabaseName;
end;

procedure TXMLCtnObject.setAliasDatabaseName (value : AnsiString);
begin
  if FCtnObject <> nil then
     FCtnObject.AliasDatabase := value;
  FAliasDatabaseName := value;
end;

procedure TXMLCtnObject.setCtnObjectName(value: AnsiString);
begin
  if FCtnObject <> nil then
     FCtnObject.Name := value;
  FCtnObjectName := value;
end;

procedure TXMLCtnObject.setLinkFieldByName(value: boolean);
begin
  if FCtnObject <> nil then
     FCtnObject.LinkFieldByName := value;
  FLinkFieldByName := value;
end;

procedure TXMLCtnObject.setMergeToMaster(value: boolean);
begin
  if FCtnObject <> nil then
     FCtnObject.MergeToMaster := value;
  FMergeToMaster := value;
end;

procedure TXMLCtnObject.setPrepareDictionary(value: boolean);
begin
  if FCtnObject <> nil then
     FCtnObject.PrepareDictionary := value;
  FPrepareDictionary := value;
end;

procedure TXMLCtnObject.setReadWrite(value: boolean);
begin
  if FCtnObject <> nil then
     FCtnObject.ReadWrite := value;
  FReadWrite := value;
end;

function TXMLCtnObjectNode.GetCtnObjectDetail: TXMLCtnObject;
begin
  Result := FCtnObjectDetail;
end;

procedure TXMLCtnObjectNode.setCtnObjectDetail(value: TXMLCtnObject);
begin
  FCtnObjectDetail := Value;
end;


Initialization
{$ifdef fmx}
(*
  if Application <> nil then
     Application.Cursors[crCursorSoap] := LoadCursor(HInstance, 'CURSOAP');
*)
{$else}
  if Screen <> nil then
     Screen.Cursors[crCursorSoap] := LoadCursor(HInstance, 'CURSOAP');
{$endif}
end.
