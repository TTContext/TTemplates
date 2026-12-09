unit TTestsTemplate.Tests.Person;

interface

uses
  System.SysUtils,
  System.Classes,
  DUnitX.TestFramework,
  Trysil.Exceptions,
  Trysil.Filter,
  Trysil.Transaction,
  Trysil.Context,

  TTestsTemplate.Persistence,
  TTestsTemplate.Model.Person;

type

{ TPersonTests }

  [TestFixture]
  TPersonTests = class
  strict private
    FPersistence: TPersistence;

    function CountPersons: Int64;
    procedure AddPerson(const AFirstname: String; const ALastname: String);
  public
    [SetupFixture]
    procedure SetupFixture;
    [TearDownFixture]
    procedure TearDownFixture;

    [Test]
    procedure InsertPerson;
    [Test]
    procedure FirstnameRequired;
  end;

implementation

{ TPersonTests }

procedure TPersonTests.SetupFixture;
begin
  FPersistence := TPersistence.Create;
end;

procedure TPersonTests.TearDownFixture;
begin
  FPersistence.Free;
end;

function TPersonTests.CountPersons: Int64;
begin
  result := FPersistence.Context.SelectCount<TPerson>(TTFilter.Empty);
end;

procedure TPersonTests.AddPerson(
  const AFirstname: String; const ALastname: String);
var
  LPerson: TPerson;
begin
  LPerson := FPersistence.Context.CreateEntity<TPerson>();
  try
    LPerson.Firstname := AFirstname;
    LPerson.Lastname := ALastname;
    FPersistence.Context.Insert<TPerson>(LPerson);
  finally
    FPersistence.Context.FreeEntity<TPerson>(LPerson);
  end;
end;

procedure TPersonTests.InsertPerson;
var
  LTransaction: TTTransaction;
  LCount: Int64;
begin
  LTransaction := FPersistence.Context.CreateTransaction(
    TTTransactionMode.RollbackOnDestroy);
  try
    LCount := CountPersons;
    AddPerson('John', 'Doe');
    Assert.AreEqual<Int64>(LCount + 1, CountPersons);
  finally
    LTransaction.Free;
  end;
end;

procedure TPersonTests.FirstnameRequired;
var
  LTransaction: TTTransaction;
  LRaised: Boolean;
begin
  LRaised := False;
  LTransaction := FPersistence.Context.CreateTransaction(
    TTTransactionMode.RollbackOnDestroy);
  try
    try
      AddPerson('', 'Doe');
    except
      on ETValidationException do
        LRaised := True;
    end;
  finally
    LTransaction.Free;
  end;
  Assert.IsTrue(LRaised);
end;

initialization
  TDUnitX.RegisterTestFixture(TPersonTests);

end.
