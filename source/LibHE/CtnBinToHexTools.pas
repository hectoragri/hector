{ 15/01/2017 17:01:57 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.100.44)  }
{ 25/09/2016 21:11:05 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 20/03/2016 22:47:47 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 15/03/2016 23:01:52 (GMT+1:00) > [escriou3] checked in   }
unit CtnBinToHexTools;

interface

uses
  Classes;

Function  CtnBinToHex(const aBin: TStream): String;   //alString.pas
Function  CtnHexToBin(const aHex: String; aBin : TStream): String;

implementation

{$ifndef design}
  uses
    SynCommons;
{$endif }

(*
function Base64Decode(const EncodedText: string): TBytes;
var
  DecodedStm: TBytesStream;
  Decoder: TIdDecoderMIME;
begin
  Decoder := TIdDecoderMIME.Create(nil);
  try
    DecodedStm := TBytesStream.Create;
    try
      Decoder.DecodeBegin(DecodedStm);
      Decoder.Decode(EncodedText);
      Decoder.DecodeEnd;
      Result := DecodedStm.Bytes;
    finally
      DecodedStm.Free;
    end;
  finally
    Decoder.Free;
  end;
end;
*)

function StreamToString(aStream: TStream): string;
var
  SS: TStringStream;
begin
  if aStream <> nil then
  begin
    SS := TStringStream.Create('');
    try
      SS.CopyFrom(aStream, 0);  // No need to position at 0 nor provide size
      Result := SS.DataString;
    finally
      SS.Free;
    end;
  end else
  begin
    Result := '';
  end;
end;

Function CtnBinToHex(const aBin: TStream): String;
var
  Bin : String;

begin
  if aBin = nil then
     begin
       Result := '';
       exit;
     end;
//     raise Exception.Create('Bad binary value');
  setlength(result,aBin.Size * 2);
//  aBin.Read(Bin[1], aBin.Size);
//  SetString(Bin, PAnsiChar(aBin.Memory), ABin.Size);
  Bin := StreamToString(aBin);
//  BinToHex(PAnsiChar(Bin), PAnsiChar(Result), length(Result));

{$ifndef design}
  Result := SynCommons.BinToHex(Bin);
{$endif}
end;

{*******************************************************}
Function  CtnHexToBin(const aHex: String; aBin : TStream): String;
begin
  Result := '';
  if (aHex = '') or (length(aHex) mod 2 <> 0) then
     exit;
//     raise Exception.Create('Bad hex value');
  setlength(result,length(aHex) div 2);
  if HexToBin(PChar(aHex),pChar(result),length(result)) <> length(result) then
     exit;
//     raise Exception.Create('Bad hex value');
  aBin.Write (result[1],length(result));
end;


end.
