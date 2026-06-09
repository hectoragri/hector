{ 28/09/2016 22:26:44 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 28/09/2016 17:21:06 (GMT+2:00) > [escriou3] checked in   }
{ 26/03/2016 17:03:30 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 06/07/2013 17:57:26 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 05/06/2013 23:42:12 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 04/06/2013 23:45:56 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 11/05/2013 21:48:19 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.100.22)  }
{ 04/05/2013 11:32:53 (GMT+2:00) > [escriou2] checked in   }
{ 25/04/2013 23:08:36 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 02/10/2012 21:18:04 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 15/06/2012 23:06:32 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 18/02/2005 10:41:34 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 16/02/2005 16:10:25 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 24/09/2004 17:13:43 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 12/08/2004 14:47:46 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 02/08/2004 18:22:11 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 04/08/2003 17:12:02 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 23/05/2003 15:58:52 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
{ 30/04/2003 17:01:23 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
{ 17/04/2003 15:07:17 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
{ 17/04/2003 14:20:14 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
{ 08/04/2003 19:19:50 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
(*
procedure TDBControlGrid.InplaceEditorsCreate;
var
  AColumn : TColumn;
*)
  i : integer;
  IEDic : TDBDicComboBox;
  IE : TWinControl;
  IEWinControl : TWinControl;
  IEControl : TControl;
//  Dico : dicIDType;
  IdDico : longint;
  SubDico : string;
  ControlRef : TControlClass;
  CtnM : TCustomCtnObject;
  Attr : TAttribute;
  InfoCtn : TFieldInfo;
  AField : TField;

  procedure SetBorderStyle (AControl : TControl; ABorderStyle : TBorderStyle);
  var
    newStyle : longint;
    NewExStyle : longint;
  begin
    SetBorderStyleProperty(AControl, ABorderStyle);
    SetBorderStyleProperty(AControl, bsSingle);
exit;
    case ABorderStyle of
      bsNone : SetCtl3DProperty(AControl, false);
      bsSingle : SetCtl3DProperty(AControl, true);
    end;
//exit;

    if AControl is TWinControl then
       begin
         NewStyle := GetWindowlong (TWinControl (AControl).Handle,gwl_style);
         NewStyle := NewStyle or WS_BORDER;
         SetWindowlong (TWinControl(AControl).Handle,gwl_style,newStyle);
         NewExStyle := GetWindowlong (TWinControl (AControl).Handle,gwl_Exstyle);
         NewExStyle := NewExStyle and not WS_EX_CLIENTEDGE;
         SetWindowlong (TWinControl(AControl).Handle,gwl_Exstyle,newExStyle);
       end;
  end;

      procedure CreateDicControl;
      begin
         {Utilise un dictionnaire}
         IEDic := nil;
         IdDico := TCtnDataset (Datasource.Dataset).IDDictioField (Attr);
         if idDico  <> 0 then
            begin
              IE := InplaceEditByField(AField);
              if not Assigned (IE) then
                 begin
                   IEDic := TDBDicComboBox.Create (self);
                   IEControl := IEDic;
                   IEDic.Visible := false;
                   IEDic.Parent := self.parent;
                   SetBorderStyle (IEDic,bsNone);
                   IEDic.OnChange := IEDic.DoChange;
                   IE := IEDic;
                 end;
      //30/04/2003                                    else
              if IE is TDBDicComboBox then
                 begin
                   IEDic := TDBDicComboBox (IE);

                   IEDic.IdDictionary := IdDico;
                   IEDic.Datasource := Datasource;
                   if AField.Datatype = ftString then
                      IEDic.StoreID := false
                    else
                      begin
                        IEDic.StoreID := true;
                        AField.ValidChars := [#0..#255];
                      end;
                   IEDic.DataField := AField.FieldName;
                 end;
            end
      end;

begin
  Attr := nil;
  if not FAutoCreateControls then exit;
  if FIEditorsCreate then exit;
  if (csDesigning in ComponentState) then exit;
  if (Parent = nil) or
     ((Parent.ComponentState <> []) and
(*
      (Parent.ComponentState <> [csFreeNotification]) and
      (Parent.ComponentState <> [csFreeNotification,csInline]) and
      (Parent.ComponentState <> [csInline])) then exit;
*)
      (not (csFreeNotification in Parent.ComponentState)) and
      (not (csInline in Parent.ComponentState))) then exit;

  if IsDatasetCtnDataset (Datasource) then
     begin
       BeginUpdate;
       IEDic := nil;
       CtnM := GetCtnObjectFromDatasource (Datasource);
       if Assigned (CtnM) then
          for i := 0 to Columns.Count-1 do
          begin
            IEControl := nil;
            AField := Columns[i].Field;
            if Assigned (AField) then
               begin
                 Attr := CtnM.GetCtnDatasetAttributesField (AField);
                 if Assigned (Attr) then
                    begin
                      ControlRef := nil;
                      IE := InplaceEditByField(AField);
                      if IE = nil then
                         ControlRef := GetCtnPropertyEditorClass (Attr.Owner.ClassName,AField.FieldName);

                      if Assigned (ControlRef) then
                         begin
                           try
                             IEControl := ControlRef.Create (self);
                             IEControl.Visible := false;
                             IEControl.Parent := self.parent;
                             SetBorderStyle (IEControl,bsNone);
                             SetDataSourceProperty(IEControl, DataSource);
                             SetDataFieldProperty(IEControl, AField.FieldName);
                             if IEControl is TDBCtnLookupCombobox then
                                begin
                                  TDBCtnLookupCombobox(IEControl).InitCtnDataset (Attr.Owner);
                                end
                              else
                              if IEControl is TDBTableLookupComboBox then
                                 begin
                                   if TDBTableLookupComboBox(IEControl).LkupDataset.active then
                                      TDBTableLookupComboBox(IEControl).LkupDataset.Locate(TDBTableLookupComboBox(IEControl).KeyField,AField.AsVariant,[]);
                                 end;
                           except
                           end;
                         end
                       else
                         case AField.Datatype of
                           ftDate:
                             begin
                               CreateDicControl;

                               if IE = nil then
                                  IE := InplaceEditByField(AField);
                               if IE = nil then
                                  begin
                                    IEWinControl := TJvDBCtnDateTimePicker.Create (self);
                                    IEControl := IEWinControl;
                                    IEWinControl.Visible := false;
                                    TJvDBCtnDateTimePicker(IEWinControl).Parent := self.parent;
                                    TJvDBCtnDateTimePicker(IEWinControl).Datasource:= Datasource;
                                    SetBorderStyle (IEWinControl,bsNone);
                                    with IEWinControl as TJvDBCtnDateTimePicker do
                                    begin
//                                      Kind :=dtkDate;
//                                      NullDate := 0;
                                      DataField := AField.FieldName;
                                    end;
                                  end;
                             end;
                           ftTime:
                             begin
                               CreateDicControl;
                               if IE = nil then
                                  IE := InplaceEditByField(AField);
                               if IE = nil then
                                  begin
//                                    IEWinControl := TJvDBCtnDateTimePicker.Create (self);
                                    IEWinControl := TDBDateTimePicker.Create (self);
                                    IEControl := IEWinControl;
                                    IEWinControl.Visible := false;
                                    TDBDateTimePicker(IEWinControl).Parent := self.parent;
                                    TDBDateTimePicker(IEWinControl).Datasource:= Datasource;
                                    SetBorderStyle (IEWinControl,bsNone);
                                    with IEWinControl as TDBDateTimePicker do
                                    begin
                                      Kind := dtkTime;
                                      DataField := AField.FieldName;
                                    end;
                                  end;
                             end;
                           ftDateTime:
                             begin
                               CreateDicControl;
                               if IE = nil then
                                  IE := InplaceEditByField(AField);
                               if IE = nil then
                                  begin
                                    IEWinControl := TJvDBCtnDateTimePicker.Create (self);
                                    IEControl := IEWinControl;
                                    IEWinControl.Visible := false;
                                    TJvDBCtnDateTimePicker(IEWinControl).Parent := self.parent;
                                    TJvDBCtnDateTimePicker(IEWinControl).Datasource:= Datasource;
                                    SetBorderStyle (IEWinControl,bsNone);
                                    with IEWinControl as TJvDBCtnDateTimePicker do
                                    begin
(*
                                      Kind :=dtkDate;
                                      NullDate := 0;
*)
                                      DataField := AField.FieldName;
                                    end;
                                  end;
                             end;
                           ftBoolean:
                             begin
                               IE := InplaceEditByField(AField);
                               if IE = nil then
                                  begin
(*  En cours
                                    if AnsiCompareText(self.classname,'TDBControlGridVert') = 0 then
                                       begin
                                         IEWinControl := TDBCtnBooleanRadioGroup.Create (self);
                                         IEControl := IEWinControl;
                                         IEWinControl.Visible := false;
                                         TDBCtnBooleanRadioGroup(IEWinControl).Datasource:= Datasource;
                                         TDBCtnBooleanRadioGroup(IEWinControl).Parent := self.parent;
                                         SetBorderStyle (IEWinControl,bsNone);
                                         with IEWinControl as TDBCtnBooleanRadioGroup do
                                         begin
                                           BoolFormat := bfYesNo;
                                           DataField := AField.FieldName;
                                         end;
                                       end
                                     else
*)
                                       begin
                                         IEWinControl := TDBBoolCombobox.Create (self);
                                         IEControl := IEWinControl;
                                         IEWinControl.Visible := false;
                                         TDBBoolCombobox(IEWinControl).Datasource:= Datasource;
                                         TDBBoolCombobox(IEWinControl).Parent := self.parent;
                                         SetBorderStyle (IEWinControl,bsNone);
                                         with IEWinControl as TDBBoolCombobox do
                                         begin
                                           BoolFormat := bfYesNo;
                                           DataField := AField.FieldName;
                                         end;
                                       end;
//                                    AColumn := Columns [i];
//                                    GetDelimitedText(AColumn.PickList,TBooleanField (AField).DisplayValues);
                                  end;
                             end;
                           ftInteger,
                           ftString:
                             begin
                               InfoCtn := Attr.Owner.FieldInfoByName (AField.FieldName);
                               {Utilise un dictionnaire}
                               if InfoCtn.RealType <> fldRMultiDictio then
                                  CreateDicControl;

                               if IE = nil then
                                  if AField.Datatype = ftInteger then
                                     begin
                                       if InfoCtn.RealType = fldRcolor then
                                          begin
                                            IE := InplaceEditByField(AField);
                                            if IE = nil then
                                               begin
                                                 IEWinControl := TJvDBColorButton.Create (self);
                                                 IEControl := IEWinControl;
                                                 IEWinControl.Visible := false;
                                                 TJvDBColorButton(IEWinControl).Datasource:= Datasource;
                                                 TJvDBColorButton(IEWinControl).Parent := self.parent;
                                                 SetBorderStyle (IEWinControl,bsNone);
                                                 with IEWinControl as TJvDBColorButton do
                                                 begin
                                                   DataField := AField.FieldName;
                                                 end;
                                               end;
                                          end
                                        else
                                          begin
                                            IE := InplaceEditByField(AField);
                                            if IE = nil then
                                               begin
                                                 IEWinControl := TCtnDBSpinEdit.Create (self);
                                                 IEControl := IEWinControl;
                                                 IEWinControl.Visible := false;
                                                 TCtnDBSpinEdit(IEWinControl).Datasource:= Datasource;
                                                 SetBorderStyle (IEWinControl,bsNone);
                                                 TCtnDBSpinEdit(IEWinControl).Parent := self.parent;
                                                 with IEWinControl as TCtnDBSpinEdit do
                                                 begin
                                                   DataField := AField.FieldName;
                                                   if InfoCtn <> nil then
                                                      begin
                                                        MinValue := InfoCtn.MinValue;
                                                        MaxValue := InfoCtn.MaxValue;
                                                      end
                                                    else
                                                      begin
                                                        MinValue := 0;
                                                        MaxValue := 0;
                                                      end;
                                                   Decimal := 0;
                                                   Thousands := false;
                                                   Increment := 1;
                                                   BevelInner := bvNone;
                                                   bevelOuter := bvNone;
//                                                   TrackBarEnabled := True;
//                                                   TrackBarOrientation := trHorizontal;
                                                 end;
                                               end;
                                          end;
                                     end
                                   else
                                  if AField.Datatype = ftstring then
                                     begin
                                       if InfoCtn.RealType = fldRfont then
                                          begin
                                            IE := InplaceEditByField(AField);
                                            if IE = nil then
                                               begin
                                                 IEWinControl := TDBCtnFontLookup.Create (self);
                                                 IEControl := IEWinControl;
                                                 IEWinControl.Visible := false;
                                                 TDBCtnFontLookup(IEWinControl).Datasource:= Datasource;
                                                 TDBCtnFontLookup(IEWinControl).Parent := self.parent;
                                                 SetBorderStyle (IEWinControl,bsNone);
                                                 with IEWinControl as TDBCtnFontLookup do
                                                 begin
                                                   DataField := AField.FieldName;
//                                      OnChange := DoChange;
                                                 end;
                                               end;
                                          end
                                        else
                                       if InfoCtn.RealType = fldRfileName then
                                          begin
                                            IE := InplaceEditByField(AField);
                                            if IE = nil then
                                               begin
                                                 IEWinControl := TDBCtnJvFilenameEdit.Create (self);
                                                 IEControl := IEWinControl;
                                                 IEWinControl.Visible := false;
                                                 TDBCtnJvFilenameEdit(IEWinControl).Datasource:= Datasource;
                                                 TDBCtnJvFilenameEdit(IEWinControl).Parent := self.parent;
                                                 SetBorderStyle (IEWinControl,bsNone);
                                                 with IEWinControl as TDBCtnJvFilenameEdit do
                                                 begin
                                                   DataField := AField.FieldName;
                                                   OnChange := DoChange;
                                                 end;
                                               end;
                                          end
                                        else
                                       if InfoCtn.RealType = fldRMultiDictio then
                                          begin
                                            IE := InplaceEditByField(AField);
                                            if IE = nil then
                                               begin
                                                 IdDico := TCtnDataset (Datasource.Dataset).IDDictioField (Attr);
                                                 IEWinControl := TDBDicLookup.Create (self);
                                                 IEControl := IEWinControl;
                                                 IEWinControl.Visible := false;
                                                 TDBDicLookup(IEWinControl).Datasource:= Datasource;
                                                 TDBDicLookup(IEWinControl).Parent := self.parent;
                                                 SetBorderStyle (IEWinControl,bsNone);
                                                 with IEWinControl as TDBDicLookup do
                                                 begin
                                                   DataField := AField.FieldName;
                                                   IdDictionary := IdDico;
                                                   OnChange := DoChange;
                                                 end;
                                               end;
                                          end
                                        else
                                          begin
                                            IE := InplaceEditByField(AField);
                                            if IE = nil then
                                               begin
                                                 if AField.EditMask = '' then
                                                    begin
                                                      if FUseHistoryCombobox then
                                                         begin
                                                           IEWinControl := TDBHistoryComboBox.CreateAndLoad (self);
                                                            IEControl := IEWinControl;
                                                            IEWinControl.Visible := false;
{$ifdef UseTMS}
                                                            TDBHistoryComboBox(IEWinControl).Parent := self.parent;
{$endif}
                                                            TDBHistoryComboBox(IEWinControl).Datasource:= Datasource;
{$ifndef UseTMS}
                                                            TDBHistoryComboBox(IEWinControl).Parent := self.parent;
{$endif}
                                                            SetBorderStyle (IEWinControl,bsNone);
                                                            with IEWinControl as TDBHistoryComboBox do
                                                            begin
                                                              HistoryID := Attr.Owner.ClassName+''+AField.FieldName;
                                                              DataField := AField.FieldName;
                                                              OnChange := DoChange;
                                                            end;
                                                         end
                                                       else
                                                         begin
                                                           IEWinControl := TDBEdit.Create (self);
                                                           IEControl := IEWinControl;
                                                           IEWinControl.Visible := false;
                                                           TDBEdit(IEWinControl).Datasource:= Datasource;
                                                           TDBEdit(IEWinControl).Parent := self.parent;
                                                           SetBorderStyle (IEWinControl,bsNone);
                                                           with IEWinControl as TDBEdit do
                                                           begin
                                                             DataField := AField.FieldName;
//                                                             OnChange := DoChange;
                                                           end;
                                                         end;
                                                    end;
                                               end;
                                          end;
                                     end;
                             end;
                           ftWord,ftSmallInt:
                             begin
                               IE := InplaceEditByField(AField);
                               if IE = nil then
                                  begin
                                    IEWinControl := TCtnDBSpinEdit.Create (self);
                                    IEControl := IEWinControl;
                                    IEWinControl.Visible := false;
                                    TCtnDBSpinEdit(IEWinControl).Parent := self.parent;
                                    TCtnDBSpinEdit(IEWinControl).Datasource:= Datasource;
                                    SetBorderStyle (IEWinControl,bsNone);
                                    with IEWinControl as TCtnDBSpinEdit do
                                    begin
                                      DataField := AField.FieldName;
                                      InfoCtn := Attr.Owner.FieldInfoByName (DataField);
                                      if InfoCtn <> nil then
                                         begin
// Problème avec le controle 12/05/2007
//                                           MinValue := InfoCtn.MinValue;
//                                           MaxValue := InfoCtn.MaxValue;
                                           MinValue := 0;
                                           MaxValue := 0;
                                         end
                                       else
                                         begin
                                           MinValue := 0;
                                           MaxValue := 0;
                                         end;
                                      Decimal := 0;
                                      Thousands := false;
                                      Increment := 1;
                                      BevelInner := bvNone;
                                      bevelOuter := bvNone;
                                    end;
                                  end;
                             end;
                           ftMemo:
                             begin
                               IE := InplaceEditByField(AField);
                               if IE = nil then
                                  begin
                                    InfoCtn := Attr.Owner.FieldInfoByName (AField.FieldName);
                                    if InfoCtn.RealType = fldRXML then
                                       begin
                                         IEWinControl := TDBSynEdit.Create (self);
                                         IEControl := IEWinControl;
                                         IEWinControl.Visible := false;
                                         TDBSynEdit(IEWinControl).Datasource:= Datasource;
                                         TDBSynEdit(IEWinControl).Parent := self.parent;
                                         SetBorderStyle (IEWinControl,bsNone);
{$ifdef DbGridvert}
                                         if InfoCtn.DisplayRows <> 0 then
                                            Columns[i].Lines := InfoCtn.DisplayRows;
{$endif}                                 
                                         with IEWinControl as TDBSynEdit do
                                         begin
                                           DataField := AField.FieldName;
                                           Highlighter := TSynXMLSyn.Create(IEWinControl);
                                           TSynXMLSyn(Highlighter).AttributeValueAttri.Style := [];
                                           TSynXMLSyn(Highlighter).TextAttri.Style := [];
                                           Gutter.Visible := false;
                                           BorderStyle := bsnone;
                                           Font.size := 8;
//                                           ScrollBars := ssBoth;
{$ifdef DbGridvert}
                                           ScrollBars := Columns[i].ScrollBars;
{$else}
                                           ScrollBars := ssBoth;
{$endif}
                                         end;
                                       end
                                     else
                                    if InfoCtn.RealType = fldRHTML then
                                       begin
                                         IEWinControl := TDBSynEdit.Create (self);
                                         IEControl := IEWinControl;
                                         IEWinControl.Visible := false;
                                         TDBSynEdit(IEWinControl).Datasource:= Datasource;
                                         TDBSynEdit(IEWinControl).Parent := self.parent;
                                         SetBorderStyle (IEWinControl,bsNone);
{$ifdef DbGridvert}
                                         if InfoCtn.DisplayRows <> 0 then
                                            Columns[i].Lines := InfoCtn.DisplayRows;
{$endif}                                 
                                         with IEWinControl as TDBSynEdit do
                                         begin
                                           DataField := AField.FieldName;
                                           Highlighter := TSynHTMLSyn.Create(IEWinControl);
                                           Gutter.Visible := false;
                                           BorderStyle := bsnone;
//                                           ScrollBars := ssBoth;
{$ifdef DbGridvert}
                                           ScrollBars := Columns[i].ScrollBars;
{$else}
                                           ScrollBars := ssBoth;
{$endif}                                 end;
                                       end
                                     else
                                    if InfoCtn.RealType = fldRRTF then
                                       begin
//                                         IEWinControl := TDBSynEdit.Create (self);
                                         IEWinControl := TDBRichEdit.Create (self);
                                         IEControl := IEWinControl;
                                         IEWinControl.Visible := false;
                                         TDBRichEdit(IEWinControl).Datasource:= Datasource;
                                         TDBRichEdit(IEWinControl).Parent := self.parent;
                                         SetBorderStyle (IEWinControl,bsNone);
{$ifdef DbGridvert}
                                         if InfoCtn.DisplayRows <> 0 then
                                            Columns[i].Lines := InfoCtn.DisplayRows;
{$endif}                                 
                                         with IEWinControl as TDBRichEdit do
                                         begin
                                           DataField := AField.FieldName;
                                           BorderStyle := bsnone;
//                                           ScrollBars := ssBoth;
{$ifdef DbGridvert}
                                           ScrollBars := Columns[i].ScrollBars;
{$else}
                                           ScrollBars := ssBoth;
{$endif}                                 end;
                                       end
                                     else
                                       begin
                                         IEWinControl := TCtnDBMemo.Create (self);
                                         IEControl := IEWinControl;
                                         IEWinControl.Visible := false;
                                         TCtnDBMemo(IEWinControl).Datasource:= Datasource;
                                         TCtnDBMemo(IEWinControl).Parent := self.parent;
                                         SetBorderStyle (IEWinControl,bsNone);
{$ifdef DbGridvert}
                                         if InfoCtn.DisplayRows <> 0 then
                                            Columns[i].Lines := InfoCtn.DisplayRows;
{$endif}                                 
                                         with IEWinControl as TCtnDBMemo do
                                         begin
                                           DataField := AField.FieldName;
                                           BorderStyle := bsnone;
//                                           ScrollBars := ssBoth;
{$ifdef DbGridvert}
                                           ScrollBars := Columns[i].ScrollBars;
{$else}
                                           ScrollBars := ssBoth;
{$endif}
                                         end;
                                       end;
                                  end;
                             end;
                           ftFloat :
                             begin
                               IE := InplaceEditByField(AField);
                               if IE = nil then
                                  begin
                                    IEWinControl := TCtnJvDBCalcEdit.Create (self);
                                    IEControl := IEWinControl;
                                    IEWinControl.Visible := false;
                                    TCtnJvDBCalcEdit(IEWinControl).Datasource:= Datasource;
                                    TCtnJvDBCalcEdit(IEWinControl).Parent := self.parent;
                                    SetBorderStyle (IEWinControl,bsNone);
                                    with IEWinControl as TCtnJvDBCalcEdit do
                                    begin
                                      DataField := AField.FieldName;
                                      DecimalPlaces := 4;
                                      InfoCtn := Attr.Owner.FieldInfoByName (AField.FieldName);
                                      if InfoCtn <> nil then
                                         begin
                                           MinValue := InfoCtn.MinValue;
                                           MaxValue := InfoCtn.MaxValue;
                                         end
                                       else
                                         begin
                                           MinValue := 0;
                                           MaxValue := 0;
                                         end;
                                      ZeroEmpty := false;
                                      DisplayFormat := DisplayFormat;
                                      DecimalPlaces := 4;
                                      BevelInner := bvNone;
                                      bevelOuter := bvNone;
                                    end;
                                  end;
                             end;
                           else
                             begin
                               IE := InplaceEditByField(AField);
                               if IE = nil then
                                  begin
                                    if FUseHistoryCombobox then
                                       begin
                                         IEWinControl := TDBHistoryComboBox.CreateAndLoad (self);
                                         IEControl := IEWinControl;
                                         IEWinControl.Visible := false;
{$ifdef UseTMS}
                                         TDBHistoryComboBox(IEWinControl).Parent := self.parent;
{$endif}
                                         TDBHistoryComboBox(IEWinControl).Datasource:= Datasource;
{$ifndef UseTMS}
                                         TDBHistoryComboBox(IEWinControl).Parent := self.parent;
{$endif}
                                         SetBorderStyle (IEWinControl,bsNone);
                                         with IEWinControl as TDBHistoryComboBox do
                                         begin
                                           HistoryID := Attr.Owner.ClassName+''+AField.FieldName;
                                           DataField := AField.FieldName;
                                           OnChange := DoChange;
                                         end;
                                       end
                                     else
                                       begin
                                         IEWinControl := TDBEdit.Create (self);
                                         IEControl := IEWinControl;
                                         IEWinControl.Visible := false;
                                         TDBEdit(IEWinControl).Datasource:= Datasource;
                                         TDBEdit(IEWinControl).Parent := self.parent;
                                         SetBorderStyle (IEWinControl,bsNone);
                                         with IEWinControl as TDBEdit do
                                         begin
                                           DataField := AField.FieldName;
//                                           OnChange := DoChange;
                                         end;
                                       end;
                                  end;
                             end;
                         end;
                    end;
               end;
            if IEControl <> nil then
               LinkInplaceEdit(IEControl);
          end;

// Modif He 1/06/2001
       if Assigned (CtnM) then
          FIEditorsCreate := true;

//       UpdateLinkInplaceEdit;
//Initialisation des sous dictionnaires
       if Assigned (CtnM) then
          for i := 0 to Columns.Count-1 do
          begin
            AField := Columns[i].Field;
            Attr := CtnM.GetCtnDatasetAttributesField (AField);
            if Assigned (Attr) then
               begin
                 IdDico := TCtnDataset (Datasource.Dataset).IDDictioField (Attr);
                 if IdDico  <> 0 then
                    begin
                      SubDico := TCtnDataset (Datasource.Dataset).SubDictioFieldName (Attr);
                      if SubDico <> '' then
                         begin
                           IEDIC := nil;
                           IE := InplaceEditByFieldName(AField.FieldName);
                           if IE is TDBDicComboBox then
                              IEDIC := IE as TDBDicComboBox;
                           if Assigned (IEDIC) then
                              begin
                                IE := InplaceEditByFieldName(SubDico);
                                if IE is TDBDicComboBox then
                                   IEDic.ChildComboBox := IE as TDBDiccomboBox;
                              end;
                         end;
                    end;
               end;
          end;
       EndUpdate;
     end;
end;
