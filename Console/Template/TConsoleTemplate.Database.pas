{ TFeature:sqlite }
unit TConsoleTemplate.Database;

interface

uses
  System.SysUtils,
  System.Classes,
  Trysil.Data;

type

{ TDatabase }

  TDatabase = class
  strict private
    const CreateTableSQL: String =
      'CREATE TABLE Persons(' +
      'ID INT NOT NULL, ' +
      'Firstname NVARCHAR(100) NOT NULL, ' +
      'Lastname NVARCHAR(100) NOT NULL, ' +
      'VersionID INT NOT NULL, ' +
      'PRIMARY KEY (ID))';
    const InsertSQL: String =
      'INSERT INTO Persons (ID, Firstname, Lastname, VersionID) ' +
      'VALUES (%d, %s, %s, 0)';
  strict private
    FConnection: TTConnection;

    procedure InsertPerson(
      const AID: Integer;
      const AFirstname: String;
      const ALastname: String);
    procedure InsertPersons;
  public
    constructor Create(const AConnection: TTConnection);

    procedure Build;
  end;

implementation

{ TDatabase }

constructor TDatabase.Create(const AConnection: TTConnection);
begin
  inherited Create;
  FConnection := AConnection;
end;

procedure TDatabase.Build;
begin
  FConnection.Execute(CreateTableSQL);
  InsertPersons;
end;

procedure TDatabase.InsertPerson(
  const AID: Integer;
  const AFirstname: String;
  const ALastname: String);
begin
  FConnection.Execute(Format(InsertSQL, [
    AID, QuotedStr(AFirstname), QuotedStr(ALastname)]));
end;

procedure TDatabase.InsertPersons;
begin
  InsertPerson(1, 'Jane', 'Smith');
  InsertPerson(2, 'Michael', 'Johnson');
  InsertPerson(3, 'Emily', 'Brown');
  InsertPerson(4, 'Daniel', 'Taylor');
  InsertPerson(5, 'Sarah', 'Wilson');
  InsertPerson(6, 'James', 'Anderson');
  InsertPerson(7, 'Laura', 'Thomas');
  InsertPerson(8, 'Robert', 'Moore');
  InsertPerson(9, 'Anna', 'Martin');
  InsertPerson(10, 'David', 'Clark');
end;

end.
