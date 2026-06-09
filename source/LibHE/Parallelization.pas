{ 09/06/2013 19:14:44 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 03/06/2013 23:25:53 (GMT+2:00) > [escriou2] checked in   }
{ 03/06/2013 23:24:35 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 03/06/2013 20:24:17 (GMT+2:00) > [escriou2] checked in   }
unit Parallelization;
{
 (c)2013 Paul TOTH <tothpaul@free.fr>
 http://lookinside.free.fr/delphi.php?Multithreading

var
  P: TParallelizer;
begin
  P := TParallelizer.Create;
  try
    P.OnIteration := NextPixel;
    P.Iterate(480 * 480);
  finally
    P.Free;
  end;
end;

procedure TMainForm.NextPixel(Sender: TObject; Index: Integer);
begin
  ComputePixel(Index mod 480, Index div 480);
end;

procedure ComputePixel(sx, sy: Integer);
const
   kmax = 256;
var
   x, y, r : Double;
   k : Integer;
   p, q, x0, y0 : Double;
begin
  p := pmin + xstep * sx;
  q := qmax - ystep * sy;
  k := 0;
  x0 := 0;
  y0 := 0;

  repeat
    x := x0 * x0 - y0 * y0 + p;
    y := 2 * x0 * y0 + q;
    x0 := x;
    y0 := y;
    r := x * x + y * y;
    Inc(k);
  until ((r > iterLimit) or (k >= kmax));

  if k >= kmax then
    k := 0;

  pixels[sy, sx] := colors[k];
end;
}
interface

{-$DEFINE CLICK_FAN} // to install this class as a visual component

uses
  Windows, Classes;

type
  TIterationEvent = procedure(Sender: TObject; Index: Integer) of object;

  TParallelizer = class{$IFDEF CLICK_FAN}(TComponent){$ENDIF}
  private
    fThreads : TList;
    FCores      : Integer;
    FTaskCount  : Integer;
    FIterator   : Integer;
    FIterations : Integer;
    FOnIteration: TIterationEvent;
    procedure ThreadProc;
  public
    constructor Create{$IFDEF CLICK_FAN}(AOwner: TComponent){$ENDIF};
    destructor Destroy; override;
    procedure Iterate(Count: Integer);
  {$IFDEF CLICK_FAN}
  published
  {$ENDIF}
    property OnIteration: TIterationEvent read FOnIteration write FOnIteration;
  end;

{$IFDEF CLICK_FAN}
procedure Register;
{$ENDIF}

implementation

{$IFDEF CLICK_FAN}
procedure Register;
begin
  RegisterComponents('Execute SARL', [TParallelizer]);
end;
{$ENDIF}

type
  TParallelTask = class(TThread)
  private
    FParallelizer: TParallelizer;
  public
    constructor Create(AParallelizer: TParallelizer);
    procedure Execute; override;
  end;

{ TParallelTask }

constructor TParallelTask.Create(AParallelizer: TParallelizer);
begin
  inherited Create(false);
  FParallelizer := AParallelizer;
  FreeOnTerminate := True;
end;

procedure TParallelTask.Execute;
begin
  FParallelizer.ThreadProc;
end;

{ TParallelizer }

constructor TParallelizer.Create{$IFDEF CLICK_FAN}(AOwner: TComponent){$ENDIF};
var
  SysInfo: TSystemInfo;
begin
  inherited;
  GetSystemInfo(SysInfo);
  FCores := SysInfo.dwNumberOfProcessors;
  fThreads := TList.Create;
end;

destructor TParallelizer.Destroy;
begin
  fThreads.Free;
  inherited;
end;

procedure TParallelizer.Iterate(Count: Integer);
var
  I: Integer;

begin
  if not Assigned(FOnIteration) then
    Exit;
  FTaskCount := FCores*2;
  FIterator := -1;
  FIterations := Count;
  for I := 1 to FCores*2-1 do
  begin
    fThreads.Add (TParallelTask.Create(Self));
  end;

  ThreadProc;

(*
  for I := 0 to fThreads.Count-1 do
    with TParallelTask(fThreads[i]) do
    begin
     Yield;
     Start;
    end;
*)

  while FTaskCount > 0 do
    Sleep(0);
end;

procedure TParallelizer.ThreadProc;
var
  Index: Integer;
begin
  try
    Index := InterlockedIncrement(FIterator);
    while Index < FIterations do
    begin
      FOnIteration(Self, Index);
      Index := InterlockedIncrement(FIterator);
    end;
  finally
    InterlockedDecrement(FTaskCount);
  end;
end;

end.

