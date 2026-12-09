unit TConsoleTemplate.Connection;

interface

uses
  System.SysUtils,
  System.Classes,
{ TFeature:sqlite }
  System.IOUtils,
{ /TFeature:sqlite }
  Trysil.Data,
  Trysil.Data.FireDAC,
  Trysil.Data.FireDAC.SQLite;

type

{ TConnectionFactory }

  TConnectionFactory = class
  strict private
    const ConnectionName: String = 'TConsoleTemplate';
    const Driver: String = 'SQLite';
    const Server: String = '';
    const Port: Integer = 0;
    const Username: String = '';
    const Password: String = '';
    const DatabaseName: String = 'TConsoleTemplate.db';
  strict private
{ TFeature:sqlite }
    FDatabaseExisted: Boolean;

{ /TFeature:sqlite }
    function DatabasePath: String;
  public
    procedure AfterConstruction; override;

    function CreateConnection: TTConnection;
{ TFeature:sqlite }

    property DatabaseExisted: Boolean read FDatabaseExisted;
{ /TFeature:sqlite }
  end;

implementation

{ TConnectionFactory }

procedure TConnectionFactory.AfterConstruction;
begin
  inherited AfterConstruction;
{ TFeature:sqlite }
  FDatabaseExisted := TFile.Exists(DatabasePath);
{ /TFeature:sqlite }
(* TFeature:mssql
  TTSqlServerParams.Instance.TrustServerCertificate :=
    TTSqlServerTrustServerCertificate.Yes;
*)
  TTFireDACConnectionFactory.Instance.RegisterConnection(
    ConnectionName,
    TTFireDACConnectionParameters.Create(
      Driver, Server, Port, Username, Password, DatabasePath));
end;

function TConnectionFactory.DatabasePath: String;
begin
  result := DatabaseName;
{ TFeature:sqlite }
  result := TPath.Combine(TPath.GetDirectoryName(ParamStr(0)), result);
{ /TFeature:sqlite }
end;

function TConnectionFactory.CreateConnection: TTConnection;
begin
  result := TTFireDACConnectionFactory.Instance.CreateConnection(
    ConnectionName);
end;

end.
