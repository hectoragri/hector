{ 19/08/2015 15:03:53 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.62.58)  }
{ 04/01/2005 18:38:33 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in   }
unit MemoryDatasetReg;

interface

 procedure Register;

implementation

Uses
   Classes,
   Dialogs,
   Controls,
   DesignIntf,
   DesignEditors,
   Ctnsystools,
   UfrmDatabaseAliasName,
   memoryDataset;

{.$R MemoryDatasetReg.dcr}

type
  TDatabaseAliasnameProperty = class(TStringProperty)
  public
    function GetAttributes: TPropertyAttributes; override;
    procedure Edit; override;
  end;

function TDatabaseAliasnameProperty.GetAttributes: TPropertyAttributes;
begin
  Result := [paDialog];
end;

procedure TDatabaseAliasnameProperty.Edit;
var
 s : string;
 o : TMemoryDataset;
 DatabaseAliasForm : TfrmDatabaseAliasName;

begin
  DatabaseAliasForm := nil;
  if PropCount > 1 then
     begin
       MessageDlg ('Impossible de modifier cette propriété pour plusieurs composants',mtInformation,[mbOk],0);
       exit;
     end;
  try
    o := GetComponent (0) as TMemoryDataset;

    DatabaseAliasForm := TfrmDatabaseAliasName.Create (nil);
    with DatabaseAliasForm do
    begin
      DatabaseAliasName := GetStrValue;
      if ShowModal = mrOk then
         begin
           SetStrValue(DatabaseAliasName);
         end;
    end;

  finally
    DatabaseAliasForm.Free;
  end;
end;




procedure Register;
begin
 {Objets Containers}
  RegisterComponents('Accès aux données',[TMemoryDataset]);
  RegisterPropertyEditor(TypeInfo(string),TMemoryDataset,
                         'DatabaseAliasname',TDatabaseAliasNameProperty);

end;

end.
