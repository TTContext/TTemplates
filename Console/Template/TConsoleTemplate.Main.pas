unit TConsoleTemplate.Main;

interface

uses
  System.SysUtils,
  System.Classes,
  Trysil.Data,
  Trysil.Context,
  Trysil.Generics.Collections,

  TConsoleTemplate.Connection,
{ TFeature:sqlite }
  TConsoleTemplate.Database,
{ /TFeature:sqlite }
  TConsoleTemplate.Model.Person;

type

{ TMain }

  TMain = class
  strict private
    FFactory: TConnectionFactory;
    FConnection: TTConnection;
    FContext: TTContext;

{ TFeature:sqlite }
    procedure BuildDatabase;
{ /TFeature:sqlite }
    procedure InsertPerson;
    procedure PrintPersons;
  public
    constructor Create;
    destructor Destroy; override;

{ TFeature:sqlite }
    procedure AfterConstruction; override;

{ /TFeature:sqlite }
    procedure Run;
  end;

implementation

{ TMain }

constructor TMain.Create;
begin
  inherited Create;
  FFactory := TConnectionFactory.Create;

  FConnection := FFactory.CreateConnection;
  FContext := TTContext.Create(FConnection);
end;

destructor TMain.Destroy;
begin
  FContext.Free;
  FConnection.Free;
  FFactory.Free;
  inherited Destroy;
end;

{ TFeature:sqlite }
procedure TMain.AfterConstruction;
begin
  inherited AfterConstruction;
  if not FFactory.DatabaseExisted then
    BuildDatabase;
end;

procedure TMain.BuildDatabase;
var
  LDatabase: TDatabase;
begin
  LDatabase := TDatabase.Create(FConnection);
  try
    LDatabase.Build;
  finally
    LDatabase.Free;
  end;
end;
{ /TFeature:sqlite }

procedure TMain.Run;
begin
  InsertPerson;
  PrintPersons;
end;

procedure TMain.InsertPerson;
var
  LPerson: TPerson;
begin
  LPerson := FContext.CreateEntity<TPerson>();
  try
    LPerson.Firstname := 'John';
    LPerson.Lastname := 'Doe';
    FContext.Insert<TPerson>(LPerson);
  finally
    FContext.FreeEntity<TPerson>(LPerson);
  end;
end;

procedure TMain.PrintPersons;
var
  LPersons: TTList<TPerson>;
  LPerson: TPerson;
begin
  LPersons := FContext.CreateEntityList<TPerson>();
  try
    FContext.SelectAll<TPerson>(LPersons);
    for LPerson in LPersons do
      Writeln(Format('%d - %s %s', [
        LPerson.ID, LPerson.Firstname, LPerson.Lastname]));
  finally
    LPersons.Free;
  end;
end;

end.
