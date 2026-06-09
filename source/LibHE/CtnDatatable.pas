{ 02/11/2007 14:21:27 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 03/08/2005 18:42:48 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in   }
unit CtnDatatable;

interface

uses
  classes,
  sdl_Datatable,
  sdl_vector,
  sdl_matrix;
  
type
  TCtnDatatable = class(TDatatable)
  public
    function GetLigAsString (lig : integer;withTitle : boolean; dec : integer): string;
    function GetLigTitleAsString : string;
    function GetAsString (withTitle : boolean;dec : integer): string;
    procedure Transpose;
    procedure GetCellState(m : TIntMatrix);
    procedure SetCellState(m : TIntMatrix);
    procedure SetRowsNames(AList : TStringList);
    procedure SetColsNames(AList : TStringList);
    procedure SaveToFile(const AFileName : string);
    procedure DropCol (ACol : integer);
  end;

implementation

uses
  sysUtils,jclfileutils;

const
  TAB = #09;
  CrLf = #13#10;  // Carriage Return / Linefeed pair
  Lf = #10;


procedure TCtnDatatable.SaveToFile(const AFileName : string);
var
  i : integer;
  l : TStringList;

begin
  with TstringList.Create do
  try
    for i := 1 to self.NrOfRows do
      Add(self.GetLigAsString(i,false,3));

    try
      if ForceDirectories ( ExtractFileDir(afilename)) then
         saveToFile(AFileName);
    except
    end;
  finally
    Free;
  end;
end;

procedure TCtnDatatable.SetRowsNames(AList : TStringList);
var
  i : integer;

begin
  if AList = nil then exit;
  for i := 1 to self.NrOfRows do
  begin
    if i<= AList.Count then
       RowName [i]:= AList[i-1];
  end;
end;

procedure TCtnDatatable.SetColsNames(AList : TStringList);
var
  i : integer;

begin
  if AList = nil then exit;
  for i := 1 to self.NrOfColumns do
  begin
    if i<= AList.Count then
       ColName [i] := AList[i-1];
  end;
end;

procedure TCtnDatatable.GetCellState(m : TIntMatrix);
var
  i,j : integer;

begin
  m.NrOfColumns := self.NrOfColumns;
  m.NrOfRows := self.NrOfRows;
  for i := 1 to self.NrOfColumns do
    for j := 1 to self.NrOfRows do
    begin
      m[i,j] := self.CellState[i,j];
    end;
end;

procedure TCtnDatatable.SetCellState(m : TIntMatrix);
var
  i,j : integer;

begin
  for i := 1 to self.NrOfColumns do
    for j := 1 to self.NrOfRows do
    begin
      self.CellState[i,j] :=m[i,j];
    end;
end;

procedure TCtnDatatable.Transpose;
var
  m : TMatrix;
  m2 : TIntMatrix;
  c,r : integer;

begin
  m := TMatrix.Create(self);
  m2 := TIntMatrix.Create(self);
  try
    c := self.NrOfColumns;
    r := self.NrOfRows;
    m.clone(self.NumericData);
    GetCellState(m2);
    self.NrOfColumns := r;
    self.NrOfRows := c;
    m.transpose;
    m2.Transpose;
    NumericData.clone(m);
    SetCellState(m2);
  finally
    m.free;
    m2.free;
  end;
end;

procedure TCtnDatatable.DropCol (ACol : integer);
var
  m : TMatrix;
  m2 : TIntMatrix;
  m3 : TIntMatrix;
  c,r : integer;
  i,j : integer;

begin
  m := TMatrix.Create(self);
  m2 := TIntMatrix.Create(self);
  m3 := TIntMatrix.Create(self);
  try
    c := self.NrOfColumns;
    r := self.NrOfRows;
    GetCellState(m2);
    m.NrOfColumns := c-1;
    m.NrOfRows := r;
    m3.NrOfColumns := c-1;
    m3.NrOfRows := r;
    if ACol = 1 then
       begin
         i := ACol +1;
         j := self.NrOfColumns;
         m.CopyFrom(NumericData,i,1,j,self.NrOfRows,1,1);
         m3.CopyFrom(m2,i,1,j,self.NrOfRows,1,1);
       end
     else
    if ACol = nrofColumns then
       begin
         i := 1;
         j := self.NrOfColumns-1;
         m.CopyFrom(NumericData,i,1,j,self.NrOfRows,1,1);
         m3.CopyFrom(m2,i,1,j,self.NrOfRows,1,1);
       end
     else
       begin
         m.CopyFrom(NumericData,1,1,ACol-1,self.NrOfRows,1,1);
         m3.CopyFrom(m2,1,1,ACol-1,self.NrOfRows,1,1);
         m.CopyFrom(NumericData,ACol+1,1,self.NrOfColumns,self.NrOfRows,ACol,1);
         m3.CopyFrom(m2,ACol+1,1,self.NrOfColumns,self.NrOfRows,ACol,1);
       end;
    for i := 1 to nrofcolumns do
    begin
      if i > ACol then
         ColName [i-1] := colName[i];
    end;
    nrOfColumns := nrOfColumns-1;
    NumericData.clone(m);
    SetCellState(m3);
  finally
    m.free;
    m2.free;
    m3.free;
  end;
end;

function TCtnDatatable.GetLigAsString (lig : integer;withTitle : boolean; dec : integer): string;
var
  i : integer;
  v : double;
  s : string;

begin
  if withTitle then
     Result := self.RowName[lig]+tab
   else
     Result := tab;
  for i := 1 to self.NrOfColumns do
  begin
    v := self.elem[i,lig];
    if frac(v) = 0 then
       s := IntToStr(trunc(v))
     else
       s := FloatToStrf(v,fffixed,8,dec);

    if i = NrOfColumns then
       Result := Result + s
     else
       Result := Result + s+tab;
  end;
end;

function TCtnDatatable.GetLigTitleAsString : string;
var
  i : integer;

begin
  Result := tab;
  for i := 1 to self.NrOfColumns do
  begin
    if i = NrOfColumns then
       Result := Result+self.ColName[i]
     else
       Result := Result+self.ColName[i]+tab;
  end;
end;

function TCtnDatatable.GetAsString (withTitle : boolean; dec : integer): string;
var
  i : integer;

begin
  if withTitle then
     Result := GetLigTitleAsString+lf
   else
     Result := '';

  for i := 1 to self.NrOfRows do
    Result := Result+self.GetLigAsString(i,withTitle,dec)+lf;
end;

end.
