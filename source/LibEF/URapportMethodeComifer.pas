unit URapportMethodeComifer;

interface

uses classes, sysutils, uObjMethodeComifer;

implementation

function RapportP2O5 (MethodeP2O5 : TObjMethodeComifer) : TStringList;
var
  t : TStringList;
begin
  t := TStringList.Create;
  t.Add('FertilisationMineraleFromYear année : ' + floattostr(methodeP2O5.PasseFertilisationP2O5) + ' Kg de P2O5 / ha');
  t.Add('FertilisationP2O5OrganiqueFromYear année :' + floattostr(methodeP2O5.PasseFertilisationP2O5) + ' Kg de P2O5 / ha');
  t.Add('FertilisationP2O5EcumeFromYear année :' + floattostr(methodeP2O5.PasseFertilisationP2O5) + ' Kg de P2O5 / ha');
  t.Add('DoseApportMineralPreconiseP2O5 :' + floattostr(methodeP2O5.PasseFertilisationP2O5) + ' Kg de P2O5 / ha');
  t.Add('getFertilisationOrganique_AnneeN :'+ floattostr(methodeP2O5.PasseFertilisationP2O5) + ' Kg de P2O5 / ha');
  t.Add('DoseApportP2O5 :' + floattostr(methodeP2O5.PasseFertilisationP2O5) + ' Kg de P2O5 / ha');
  t.Add('COEF :' + floattostr(methodeP2O5.PasseFertilisationP2O5) + ' Kg de P2O5 / ha');
  t.Add('PF :' + floattostr(methodeP2O5.PasseFertilisationP2O5) + ' Kg de P2O5 / ha');
  t.Add('BilanP2O5_Annees1et2 :' + floattostr(methodeP2O5.PasseFertilisationP2O5) + ' Kg de P2O5 / ha');
  t.Add('ilanP2O5_Annee1 :' + floattostr(methodeP2O5.PasseFertilisationP2O5) + ' Kg de P2O5 / ha');
  t.Add('BilanP2O5_Annee2 :' + floattostr(methodeP2O5.PasseFertilisationP2O5) + ' Kg de P2O5 / ha');
  t.Add('FertilisationP2O5_Annee1 :' + floattostr(methodeP2O5.PasseFertilisationP2O5) + ' Kg de P2O5 / ha');
  t.Add('Exigences de la culture :' + floattostr(methodeP2O5.PasseFertilisationP2O5) + ' Kg de P2O5 / ha');
  t.Add('ExportationP2O5_Annee1 :' + floattostr(methodeP2O5.PasseFertilisationP2O5) + ' Kg de P2O5 / ha');
  t.Add('ExportationP2O5_Annee2 :' + floattostr(methodeP2O5.PasseFertilisationP2O5) + ' Kg de P2O5 / ha');
  t.Add('ExportationP2O5_AnneeN :' + floattostr(methodeP2O5.PasseFertilisationP2O5) + ' Kg de P2O5 / ha');
  t.Add('FertilisationP2O5_Annee2 :' + floattostr(methodeP2O5.PasseFertilisationP2O5) + ' Kg de P2O5 / ha');
  t.Add('FertilisationP2O5_ecumes_Annee1 :' + floattostr(methodeP2O5.PasseFertilisationP2O5) + ' Kg de P2O5 / ha');
  t.Add('FertilisationP2O5_ecumes_Annee2 :' + floattostr(methodeP2O5.PasseFertilisationP2O5) + ' Kg de P2O5 / ha');
  t.Add('FertilisationP2O5_minerale_Annee1 :' + floattostr(methodeP2O5.PasseFertilisationP2O5) + ' Kg de P2O5 / ha');
  t.Add('getFertilisationP2O5_minerale_Annee2 :' + floattostr(methodeP2O5.PasseFertilisationP2O5) + ' Kg de P2O5 / ha');
  t.Add('FertilisationP2O5_organique_Annee1 :' + floattostr(methodeP2O5.PasseFertilisationP2O5) + ' Kg de P2O5 / ha');
  t.Add('FertilisationP2O5_organique_Annee2 :'+ floattostr(methodeP2O5.PasseFertilisationP2O5) + ' Kg de P2O5 / ha');
  t.Add('SS :' + floattostr(methodeP2O5.PasseFertilisationP2O5) + ' Kg de P2O5 / ha');
  t.Add('Timpasse :' + floattostr(methodeP2O5.PasseFertilisationP2O5) + ' Kg de P2O5 / ha');
  t.Add('Trenforce :' + floattostr(methodeP2O5.PasseFertilisationP2O5) + ' Kg de P2O5 / ha');
  t.Add('TypeSol :' + floattostr(methodeP2O5.PasseFertilisationP2O5) + ' Kg de P2O5 / ha');
  t.Add('TeneurActuelleP2O5 :' + floattostr(methodeP2O5.PasseFertilisationP2O5) + ' Kg de P2O5 / ha');
  t.Add('ExportationP2O5 :' + floattostr(methodeP2O5.PasseFertilisationP2O5) + ' Kg de P2O5 / ha');
  t.Add('TauxExportationP2O5 :' + floattostr(methodeP2O5.PasseFertilisationP2O5) + ' Kg de P2O5 / ha');
  t.Add('ApportP2O5 :' + floattostr(methodeP2O5.PasseFertilisationP2O5) + ' Kg de P2O5 / ha');
  result.Text := t.text;
end;


end.
