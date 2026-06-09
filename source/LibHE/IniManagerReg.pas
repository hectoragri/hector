{ 29/07/2010 15:03:15 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.61.6)  }
unit IniManagerReg;

interface

uses
  DesignIntf,DesignEditors,Windows, Messages, SysUtils, Classes,
  Graphics, IniFiles,Controls, Forms, Dialogs;

procedure Register;

implementation

uses
   CtnSysTools,comctrls,dbgrids,IniManager,ctnPropertyList;

type
  TFormControlProperty = class(TStringProperty)
  public
    function GetAttributes: TPropertyAttributes; override;
    procedure GetValues(Proc: TGetStrProc); override;
  end;

type
  TValuePropNamesProperty = class(TStringProperty)
  private
  public
    function GetAttributes: TPropertyAttributes; override;
    procedure Edit; override;
  end;

function TFormControlProperty.GetAttributes: TPropertyAttributes;
begin
  Result := [paValueList,paSortList];
end;

procedure TFormControlProperty.GetValues(Proc: TGetStrProc);
var
  I: Integer;
  c : TPersistent;
  Co : TComponent;
  F : TForm;

begin
  try
    C := GetComponent (0);
    if C is TFormControl then
       with TFormControl (C) do
       begin
         if Assigned(Collection) and (Collection is TListControls) then
            with TListControls(Collection) do
              if Assigned (IniManager) then
                 begin
                   F := IniManager.Owner as TForm;
                   if Assigned (F) then
                      for i := 0 to F.ComponentCount-1 do
                      begin
                        Co := F.Components [i];
                        if  Co is TControl then
                            Proc(Co.Name);
                      end;
                end;
       end;
  finally
  end;
end;

{ TValuePropNamesProperty }
procedure TValuePropNamesProperty.Edit;
var
  o : TFormControl;
  PropertyListForm: TPropertyListForm;

begin
  PropertyListForm := nil;
  if PropCount > 1 then
     begin
       MessageDlg ('Impossible de modifier cette propriété pour plusieurs composants',mtInformation,[mbOk],0);
       exit;
     end;
  try
    o := GetComponent (0) as TFormControl;
    PropertylistForm := TPropertyListForm.Create (nil);
    with PropertyListForm do
    begin
      fFormControl := o;
      fSavedProperty := GetStrValue;
//MessageDlg (FMasterFields,mtInformation,[mbOk],0);
      if ShowModal = 0 then
         SetStrValue(fSavedproperty);
    end;
  finally
    PropertyListForm.Free;
  end;
end;

function TValuePropNamesProperty.GetAttributes: TPropertyAttributes;
begin
  Result := [paDialog];
end;

procedure Register;
begin
  RegisterComponents('ContrôleHE', [TIniManager]);
  RegisterPropertyEditor(TypeInfo(string),TFormControl,
                         'Control',TFormControlProperty);
  RegisterPropertyEditor(TypeInfo(string),TFormControl,
                         'saveValuePropNames',TValuePropNamesProperty);
end;

end.
