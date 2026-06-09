{ 08/07/2012 22:55:54 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 17/11/2011 22:40:45 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 19/06/2010 16:48:35 (GMT+2:00) > [escriou2] checked in   }
unit ctnLkupCommune;

interface

uses
  CtnDbCtrls;

{$ifdef AppliHector}
type
  TDBCustomLookupCommune = class(TDBTableLookup)
  protected
  public
    function SQLSearch (const ATableName,AliasTable : string) : string; override;
  end;
{$endif}

implementation

uses
  sysutils;

{$ifdef AppliHector}
function TDBCustomLookupCommune.SQLSearch(const ATableName, AliasTable: string): string;
begin
  result := inherited SQLSearch(ATablename,AliasTable);

(*
  Result := ' select '+AliasTable+'.* from TS$Select_AND('''+UpperCase(AtableName)+''', :cherche, 0) TS  '+
  ' inner join '+ATableName+' '+AliasTable+' on '+AliasTable+'.fts_id = ts.obj_id '+
  ' order by com.codepostal,com.nom ';
*)
end;
{$endif}

end.
