{ 13/11/2012 20:42:45 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 05/12/2003 12:36:14 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 05/12/2003 11:53:25 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit QRDBDicText;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls,IDDictios,Dictios,DbGridPlus,DictiosCtrls;

type
  TQRDBDicText = class(TQRDBText)
  private
    { Déclarations privées }
    FTypeLibelle : eTlLibelle;
    FIDDico : dicIdType;
    FChildQRDBDicText : TQRDBDicText;
    FMasterBox     : TQRDBDicText;
    FStoreID : boolean;
    procedure SetDictionnaire (value : dicIdType);
    procedure SetChildQRDBDicText (value : TQRDBDicText);
    procedure SetIDDictionnaire (value : longint);
    function GetIDDictionnaire : longint;
  protected
    { Déclarations protégées }
    procedure Print(OfsX, OfsY : integer); override;
    function _GetTextFromID (value : longint): string;
    function GetIDSousDicFromID (ID : longint) : longint;
    function GetIDSousDicFromLibelle (Libelle : string) : longint;
    function GetTextFromID (value : longint): string;
    function DisplayValue : string;
    procedure InternalOnPrint (sender: TObject; var Value: String);
  public
    { Déclarations publiques }
    constructor Create(AOwner: TComponent); override;
    property IDDictionnaire : longint read GetIDDictionnaire write SetIDDictionnaire;
  published
    { Déclarations publiées }
    property Dictionnaire : dicIdType read FIDDico write SetDictionnaire;
    property StoreID : boolean read FStoreID write FStoreID;
    property MasterDicBox : TQRDBDicText read FMasterBox;
    property ChildQRDBDicText : TQRDBDicText read FChildQRDBDicText write SetChildQRDBDicText;
    property TypeLibelle : etlLibelle read FTypeLibelle write FTypeLibelle;
  end;

procedure register;

implementation

uses
  Constantes;

procedure Register;
begin
  RegisterComponents('ContrôleHE',[TQRDBDicText]);
end;

constructor TQRDBDicText.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FStoreID := true;
  OnPrint := InternalOnPrint;
end;

procedure TQRDBDicText.InternalOnPrint (sender: TObject; var Value: String);
begin
  Value := DisplayValue;
end;

procedure TQRDBDicText.Print(OfsX, OfsY : integer);
var
  CalcLeft,
  CalcTop : Longint;
  Value : string;
  ARect : TRect;

begin
  inherited Print (OfsX,OfsY);
  exit;
  Value := DisplayValue;
  with ParentReport.QRPrinter do
  begin
    CalcLeft := XPos(OfsX + Size.Left);
    CalcTop := YPos(OfsY + Size.Top);
    ARect.Bottom := ARect.Top + self.Height;
    ARect.Right := ARect.Left + self.Width;;
    case Alignment of
      taLeftJustify:
        ARect.Left := CalcLeft;
      taRightJustify:
        ARect.Left := ARect.Right - Canvas.TextWidth(Value) - 3;
    else { taCenter }
      ARect.Left := ARect.Left + (ARect.Right - ARect.Left) shr 1
        - (Canvas.TextWidth(Value) shr 1);
    end;

    Canvas.TextOut (ARect.Left+Canvas.TextWidth (Value),CalcTop+(Height div 2),Value);
  end;
end;

function TQRDBDicText.DisplayValue : string;
var
  ID : longint;
  IEPrev : TQRDBDicText;
  IDMasterDic : longint;
  IDLibelle : longint;
  Libelle : string;

begin
  Result := '';
  if not StoreID then
     begin
       Result := Dataset.FieldByName (DataField).AsString;
       exit;
     end;

  ID := 0;
  try
  ID := Dataset.FieldByName (DataField).AsInteger;
  except
  end;
  IDMasterDic := 0;

  if Assigned (MasterDicBox) then
     begin
       Result := _GetTextFromID (ID);
       //Rafraichir le sous dictionnaire

       if Result = 'INCONNU' then
          begin
            IEPrev := MasterDicBox;
            if Assigned (IEPrev) then
               begin
                 try
                 begin
                   if StoreID then
                      begin
                        IDLibelle := IEPrev.Dataset.FieldByName (IEPrev.DataField).AsInteger;
                        IDMasterDic := GetIDSousDicFromID (IDLibelle);
                      end
                    else
                      begin
                        Libelle := Dataset.FieldByName (DataField).AsString;
                        IDMasterDic := GetIDSousDicFromLibelle (Libelle);
                      end;
                 end;
                 except
                 end;
               end;
            IDDictionnaire := IDMasterDic;
          end;
       Result := _GetTextFromID (ID);
     end
  else
    Result := GetTextFromID (ID);
end;

procedure TQRDBDicText.SetDictionnaire (value : dicIdType);
begin
  if FIDDico = value then exit;
  FIDDico := value;
  if Dictionnaires <> nil then
     begin
       Dictionnaires.Prepare (IdDic [FIDDico],cLangage,0,'');
     end;
end;

procedure TQRDBDicText.SetChildQRDBDicText (value : TQRDBDicText);
begin
  if value = self then exit;
  if Assigned (FChildQRDBDicText) then
     begin
       if Assigned (FChildQRDBDicText.FMasterBox) then
          FChildQRDBDicText.FMasterBox.FChildQRDBDicText := nil;
     end;

  FChildQRDBDicText := value;
  if Assigned (Value) then
     Value.FMasterBox := self;
end;

function TQRDBDicText._GetTextFromID (value : longint): string;
begin
  if Dictionnaires <> nil then
     begin
       if FTypeLibelle = tlLibelle then
          Result := Dictionnaires.GetLibelleFromID (Value,cLangage,0,'')
        else
//          Result := Dictionnaires.GetLibelleReduitFromID (Value);
     end
   else
     Result := '';
end;

function TQRDBDicText.GetIDSousDicFromID (ID : longint) : longint;
begin
  Result := 0;
  if Dictionnaires <> nil then
     begin
       Result := Dictionnaires.GetIDSousDicFromID (ID,cLangage,0,'')
     end;
end;

function TQRDBDicText.GetIDSousDicFromLibelle (Libelle : string) : longint;
begin
  Result := 0;
  if Dictionnaires <> nil then
     begin
       if FTypeLibelle = tlLibelle then
          Result := Dictionnaires.GetIDSousDicFromLibelle (cLangage,0,Libelle,'')
        else
          Result := Dictionnaires.GetIDSousDicFromLibelleReduit (cLangage,0,Libelle,'');
     end;
end;

procedure TQRDBDicText.SetIDDictionnaire (value : longint);
begin
  if FIDDico = GetdicIDType (value) then exit;
  SetDictionnaire (GetdicIDType (value));
end;

function TQRDBDicText.GetIDDictionnaire : longint;
begin
  Result := idDic [FIDDico];
end;

function TQRDBDictext.GetTextFromID (value : longint): string;
begin
  if Dictionnaires <> nil then
     begin
       if FTypeLibelle = tlLibelle then
          Result := Dictionnaires.IDToLibelle (IDDic [FIDDico],cLangage,0,Value,'')
        else
          Result := Dictionnaires.IDToLibelleReduit (IDDic [FIDDico],cLangage,0,Value,'');
     end
   else
     Result := ''
end;

end.
