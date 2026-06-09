{ 21/04/2018 21:34:42 (GMT+2:00) > [herve.escriou] checked in   }
unit dkLangTools;

interface

function LangIdToCultureCode (aLcId : integer) : string;

implementation

uses
  DKL_LanguageCodes,
  dkLang;

function LangIdToCultureCode (aLcId : integer) : string;
begin
  Result := GetCultureNameFromLangId(aLCID);
end;

end.
