{ 25/07/2016 16:21:05 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 10/01/2015 11:48:13 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.62.38)  }
{ 28/01/2012 23:37:55 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 09/01/2012 23:13:32 (GMT+1:00) > [escriou2] checked in   }
{ 08/01/2012 23:03:23 (GMT+1:00) > [escriou2] checked in   }
{ 08/01/2012 01:11:31 (GMT+1:00) > [escriou2] checked in   }
{ 05/01/2012 23:53:23 (GMT+1:00) > [escriou2] checked in   }
{ 02/01/2012 23:52:16 (GMT+1:00) > [escriou2] checked in   }
{ 01/01/2012 23:43:53 (GMT+1:00) > [escriou2] checked in \\(Checked out to 169.254.198.207)  }
{ 31/12/2011 19:09:39 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 31/12/2011 01:34:06 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 30/12/2011 18:49:38 (GMT+1:00) > [escriou2] checked in   }
{ 21/12/2011 00:37:47 (GMT+1:00) > [escriou2] checked in   }
{ 18/12/2011 22:40:56 (GMT+1:00) > [escriou2] checked in   }
{ 18/12/2011 00:58:04 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 16/12/2011 00:10:55 (GMT+1:00) > [escriou2] checked in   }
{ 13/12/2011 23:53:37 (GMT+1:00) > [escriou2] checked in   }
unit CtnGridTools;

interface

uses
	classes,Vcl.Forms,HeCtn,HeCtnSession,
  data.db,Controls,
	JvDesignSurface, JvDesignUtils,
	IniManager,
	Windows,Messages,Vcl.DBCtrls,JvDBControls, JvToolBar,
{$ifdef usewptools}
  Wpdbrich,
{$endif}
	ctnQuestor_masterLib;


procedure PostGrid (aPArent : TComponent);
procedure SetReadOnly(aParent : TComponent; value: boolean);

type
	TCtnDesignPanel=class(TJvDesignPanel)
	private
		flastBottom : integer;
		flastLeft : integer;
		flastRight : integer;
		procedure internalGetAddClass(Sender: TObject; var ioClass: String);
		procedure GrCloseUp(Sender: TObject; FieldName: String);
		procedure ChargeGrille (aDatasource : TDatasource);
	protected
		procedure WMSize(var Message: TWMSize); message WM_SIZE;
		procedure clearDesignCtnObject;
	public
		DesignClass: string;
		IniManager : TIniManager;
		procedure clearControls;
		procedure RefreshQuestionnaire;
		procedure Resize;
		function addGridForCtnClass (AMasterQuestor: TCtnQuestor_Master; IdProprietaire : integer;  withDataset : boolean; aCtnsession : TCtnsession) : TCustomCtnObject; overload;
		function addGridForCtnClass (ADetailQuestor: TCustCtnQuestor_Detail; withDataset : boolean; aCtnsession : TCtnsession) : TCustomCtnObject; overload;
		procedure addDesignForCtnClass (AMasterQuestor: TCustCtnQuestor_Master; IdProprietaire : integer); overload;
		procedure addDesignForCtnClass (ADetailQuestor: TCustCtnQuestor_Detail); overload;
	end;

procedure Register;

implementation

uses
	SysUtils,
	dbGridPlus, dbGridVertPlus,
  UMessages,
	DictiosCtrls,stdCtrls;



procedure PostGrid (aPArent : TComponent);
var
	i : integer;
	o : Tcomponent;

begin
	for i := 0 to aParent.componentcount-1 do
	begin
		try
		o := aParent.components[i];
		except
			continue;
		end;

		if o is TDBControlGrid then
			 begin
				 TDBControlGrid(o).EndEdit;
				 if TDBControlGrid(o).Datasource <> nil then
						if TDBControlGrid(o).Datasource.dataset is TCtnDataset then
							 if TDBControlGrid(o).Datasource.dataset.State in [dsEdit,dsInsert] then
									TDBControlGrid(o).Datasource.dataset.Post;
			 end
		 else
		if o is TDBControlGridVert then
			 begin
				 TDBControlGridVert(o).EndEdit;
				 if TDBControlGridVert(o).Datasource <> nil then
						if TDBControlGridVert(o).Datasource.dataset is TCtnDataset then
							 if TDBControlGridVert(o).Datasource.dataset.State in [dsEdit,dsInsert] then
									TDBControlGridVert(o).Datasource.dataset.Post;
			 end
		 else
		if o is TFrame then
		   PostGrid (o);
	end;
end;


procedure SetReadOnly(aParent : TComponent; value: boolean);
var
	i : integer;
	o : Tcomponent;

begin
	for i := 0 to aParent.componentcount-1 do
	begin
		try
			o := aParent.components[i];
		except
		 continue;
		end;
    if o is TScrollingWinControl then
       SendMessage(TScrollingWinControl(o).Handle,wm_SetReadOnly,0,LongInt(value));
	end;
end;


procedure TCtnDesignPanel.RefreshQuestionnaire;
var
  c : TWinControl;
  i :integer;

begin
  for i := 0 to ControlCount-1 do
   Controls[i].Refresh;
end;

procedure TCtnDesignPanel.GrCloseUp(Sender: TObject; FieldName: String);
begin
  inherited;
//  if UpperCase(FieldName)='IDPRODUIT' then
     FillIdUnite (Sender,nil);
end;

procedure TCtnDesignPanel.ChargeGrille (aDatasource : TDatasource);
var
  objM : TCustomCtnObject;

begin
  if aDatasource.Dataset is TCtnDataset then
     objM := TCtnDataset(aDatasource.Dataset).CtnObject
   else
     exit;
   IniManager.LoadCtnObject(ObjM,false);
end;

procedure TCtnDesignPanel.clearControls;
var
  i : integer;
  c2 : TControl;

begin
  for i:= controlCount-1 downto 0 do
  begin
    c2 := Controls[i];
    RemoveControl (c2);
    c2.Free;
  end;
end;

procedure TCtnDesignPanel.clearDesignCtnObject;
var
  i : integer;
  c2 : TComponent;

begin
  for i:= componentCount-1 downto 0 do
  begin
    c2 := Components[i];
    if c2 is TCustomDesignCtnObject then
       begin
         RemoveComponent (c2);
         c2.Free;
       end;
  end;
end;

procedure TCtnDesignPanel.Resize;
var
  i : integer;
  c2 : TControl;
  oldVSB,oldHSB : integer;

begin
  flastBottom := 1;
  flastLeft := 1;
  flastRight := left+width;
  if Parent is TJvDesignScrollBox then
     begin
       oldVSB := TJvDesignScrollBox(Parent).VertScrollBar.Position;
       oldHSB := TJvDesignScrollBox(Parent).HorzScrollBar.Position;
     end;

  if controlCount > 0 then
     begin
       flastBottom := Controls[ControlCount-1].BoundsRect.Bottom;
       for i:= 0 to controlCount-1 do
       begin
         c2 := Controls[i];
         if c2.left+c2.width > fLastRight then
            flastRight := c2.left+c2.width;
         if c2.Top+c2.Height > fLastBottom then
            flastBottom := c2.Top+c2.Height;
       end;
     end;
    self.Top :=1;
    self.Left := 1;
    self.Height := self.Top+flastbottom+20;
    self.width := self.left+flastRight+20;
  if Parent is TJvDesignScrollBox then
     begin
       if parent.width-2 > self.left+flastRight+20 then
          self.Width := parent.Width-2;
       if parent.Height-2 > self.Top+flastbottom+20 then
          self.Height := parent.Height-2;
       TJvDesignScrollBox(Parent).VertScrollBar.Position := oldVSB;
       TJvDesignScrollBox(Parent).HorzScrollBar.Position := oldHSB;
     end;
end;


function TCtnDesignPanel.addGridForCtnClass (AMasterQuestor: TCtnQuestor_Master; IdProprietaire : integer;  withDataset : boolean; aCtnsession : TCtnsession) : TCustomCtnObject;
var
  i : integer;
  o : TCustCtnQuestor_detail;

begin
  fLastBottom :=1;
  flastLeft := 1;
  flastRight := left+width;
  ClearControls;
  clearDesignCtnObject;
  for i  := 0 to aMasterQuestor.CountElement-1 do
  begin
    o := aMasterQuestor.ObjectItems[i] as TCustCtnQuestor_detail;
    if o.Active and (o.IdProprietaire=idproprietaire) then
       addGridForCtnClass (o, withDataset, aCtnsession);
  end;
  if iniManager <> nil then
     iniManager.Close;
  Invalidate;
end;

procedure TCtnDesignPanel.addDesignForCtnClass(ADetailQuestor: TCustCtnQuestor_Detail);
var
  i : integer;
  o : TCustomCtnObject;
  d : TCustomDesignCtnObject;
  lasttop :integer;

begin
  o := ADetailQuestor.InformationObject;

  d := TDesignCtnObject.CreateWithCtnObject (self,o);
  d.top := fLastBottom+5;
  d.left := 5;
  fLastBottom := d.top+d.height;
  if (d.left+d.width)> fLastRight then
      fLastRight:= (d.left+d.width);
  fLastBottom := d.top+d.height;

  if o.CtnDetail <> nil then
     begin
        flastLeft := d.left+d.width;
        lastTop := d.top;
        d := TDesignCtnObjectList.CreateWithCtnObjectList (self,o.CtnList);
        d.top := lastTop;
        d.left := fLastLeft+5;
        fLastBottom := d.top+d.height;
        if (d.left+d.width)> fLastRight then
            fLastRight:= (d.left+d.width);
        fLastBottom := d.top+d.height;

        flastLeft := d.left+d.width;
        d := TDesignCtnObject.CreateWithCtnObject (self,o.ctndetail);
        d.top := LastTop;
        d.left := fLastLeft+5;
        fLastBottom := d.top+d.height;
        if (d.left+d.width)> fLastRight then
            fLastRight:= (d.left+d.width);
        fLastBottom := d.top+d.height;
     end;
end;

procedure TCtnDesignPanel.addDesignForCtnClass( AMasterQuestor: TCustCtnQuestor_Master; IdProprietaire: integer);
var
  i : integer;
  o : TCustCtnQuestor_detail;

begin
  fLastBottom := 1;
  flastLeft := 1;
  flastRight := left+width;
  ClearControls;
  clearDesignCtnObject;
  for i  := 0 to aMasterQuestor.CountElement-1 do
  begin
    o := aMasterQuestor.ObjectItems[i] as TCustCtnQuestor_detail;
    if o.Active and (o.IdProprietaire=idproprietaire) then
       addDesignForCtnClass (o);
  end;
  if iniManager <> nil then
     iniManager.Close;
  Invalidate;
end;

function TCtnDesignPanel.addGridForCtnClass (ADetailQuestor: TCustCtnQuestor_Detail;  withDataset : boolean; aCtnsession : TCtnsession) : TCustomCtnObject;
var
  c : TWinControl;
  c2 : TControl;
  oldEvent : TJvDesignGetAddClassEvent;
  f : TFormControl;
  i : integer;
  s : ansiString;

begin
  Result := ADetailQuestor.CreateInformationObjectCtnDataset;

  oldEvent := self.OnGetAddClass;
  active := true;
  try
    self.OnGetAddClass := self.internalGetAddClass;
    if result.TableName <> '' then
       begin
         if aDetailQuestor.Description <> '' then
            begin
              c2 := TLabel.Create (self);
              with TLabel(c2) do
              begin
                Parent := self;
                Top := flastBottom+5;
                fLastBottom := top+height;
                if (left+width)> fLastRight then
                   fLastRight:= (left+width);

                fLastBottom := top+height;
                Enabled := true;
                Caption := aDetailQuestor.Description;
                name := 'lbl_'+classname+'_'+IntToStr(ADetailQuestor.IdObj)+'_'+IntToStr(ADetailQuestor.Idobj);
              end;
              if iniManager <> nil then
                 begin
                   f := iniManager.Panels.Add;
                   f.Control :=c2;
                   f.SavePosition := true;
                   f.AutoReadOnly := true;
                   f.AutoEnabled := true;
                   f.AutoColor := true;
                   f.SaveColumns := true;
                   f.AutoVisible := true;
                   f.saveVisible := true;
                 end;
             end;

         c := TDBControlGridVert.Create (self);
          with TDBControlGridVert (c) do
          begin
            Parent := self;
            InitialiseDone := true;
            datasource := TDatasource.Create(self);
            datasource.dataset := result.Ctndataset;
            datasource.dataset.Active  := true;
            Top := flastBottom+5;
            fLastBottom := top+height;
            if (left+width)> fLastRight then
               fLastRight:= (left+width);
            Enabled := true;
            name := classname+'_'+IntToStr(ADetailQuestor.IdObj)+'_'+IntToStr(ADetailQuestor.Idobj);
           onCloseUp := GrCloseUp;
          end;
          if iniManager <> nil then
             begin
               f := iniManager.Panels.Add;
               f.Control :=c;
               f.SavePosition := true;
               f.AutoReadOnly := true;
               f.AutoEnabled := true;
               f.AutoColor := true;
               f.SaveColumns := true;
               f.AutoVisible := true;
               f.saveVisible := true;
             end;
          ChargeGrille (TDBControlGridVert (c).Datasource);
       end;

    if Result.CtnDetail <> nil then
       begin
(*
         result.ctnlist.EnabledAddInsert := true;
         Result.CtnDetail.CtnDataSet := TCtnDataset.Create(self);
        result.ctndetail.name := result.ctndetail.classname+'_'+IntToStr(ADetailQuestor.IdObj)+'_'+IntToStr(ADetailQuestor.IdObjLoc);
*)
         c := TDBControlGrid.Create (self);
         with TDBControlGrid (c) do
         begin
           Parent := self;
           InitialiseDone := true;
           datasource := TDatasource.Create(self);
           datasource.dataset := result.CtnDetail.Ctndataset;
           datasource.dataset.Active  := true;
           Top := flastBottom+5;
           fLastBottom := top+height;
            if (left+width)> fLastRight then
               fLastRight:= (left+width);
           Enabled := true;
           name := classname+'_'+IntToStr(ADetailQuestor.IdObj)+'_'+IntToStr(ADetailQuestor.Idobj);
           onCloseUp := GrCloseUp;
         end;

          if iniManager <> nil then
             begin
               f := iniManager.Panels.Add;
               f.Control :=c;
               f.SavePosition := true;
               f.AutoReadOnly := true;
               f.AutoEnabled := true;
               f.AutoColor := true;
               f.SaveColumns := true;
               f.AutoVisible := true;
               f.saveVisible := true;
             end;
          ChargeGrille (TDBControlGrid (c).Datasource);
       end;

    self.Top :=1;
    self.Left := 1;
    self.Height := self.Top+flastbottom+20;
    self.width := self.left+flastRight+20;
  finally
    self.OnGetAddClass := oldEvent;
    Active := false;
  end;
end;


procedure TCtnDesignPanel.internalGetAddClass(Sender: TObject; var ioClass: String);
begin
  ioClass := DesignClass;
end;

procedure TCtnDesignPanel.WMSize(var Message: TWMSize);
begin
  inherited;

end;

procedure Register;
begin
  RegisterComponents ('Supplément',[TCtnDesignPanel]);
end;

initialization
//  RegisterClass(TDBControlGridVert);
//  RegisterClass(dbGridplus.TDBControlGrid);
end.
