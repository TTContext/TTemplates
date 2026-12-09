unit TTestsTemplate.Persistence;

interface

uses
  System.SysUtils,
  System.Classes,
  Trysil.Data,
  Trysil.Context,

{ TFeature:sqlite }
  TTestsTemplate.Database,
{ /TFeature:sqlite }
  TTestsTemplate.Connection;

type

{ TPersistence }

  TPersistence = class
  strict private
    FFactory: TConnectionFactory;
    FConnection: TTConnection;
    FContext: TTContext;
{ TFeature:sqlite }

    procedure BuildDatabase;
{ /TFeature:sqlite }
  public
    constructor Create;
    destructor Destroy; override;

{ TFeature:sqlite }
    procedure AfterConstruction; override;

{ /TFeature:sqlite }
    property Context: TTContext read FContext;
  end;

implementation

{ TPersistence }

constructor TPersistence.Create;
begin
  inherited Create;
  FFactory := TConnectionFactory.Create;

  FConnection := FFactory.CreateConnection;
  FContext := TTContext.Create(FConnection);
end;

destructor TPersistence.Destroy;
begin
  FContext.Free;
  FConnection.Free;
  FFactory.Free;
  inherited Destroy;
end;
{ TFeature:sqlite }

procedure TPersistence.AfterConstruction;
begin
  inherited AfterConstruction;
  if not FFactory.DatabaseExisted then
    BuildDatabase;
end;

procedure TPersistence.BuildDatabase;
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

end.
