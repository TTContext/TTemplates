unit TConsoleTemplate.Model.Person;

{$WARN UNKNOWN_CUSTOM_ATTRIBUTE ERROR}

interface

uses
  System.SysUtils,
  System.Classes,
  Trysil.Types,
  Trysil.Attributes,
  Trysil.Validation.Attributes;

type

{ TPerson }

  [TTable('Persons')]
  [TSequence('PersonsID')]
  TPerson = class
  strict private
    [TColumn('ID')]
    [TPrimaryKey]
    FID: TTPrimaryKey;

    [TColumn('Firstname')]
    [TRequired]
    [TMaxLength(100)]
    FFirstname: String;

    [TColumn('Lastname')]
    [TRequired]
    [TMaxLength(100)]
    FLastname: String;

    [TColumn('VersionID')]
    [TVersionColumn]
    FVersionID: TTVersion;
  public
    property ID: TTPrimaryKey read FID;
    property Firstname: String read FFirstname write FFirstname;
    property Lastname: String read FLastname write FLastname;
    property VersionID: TTVersion read FVersionID;
  end;

implementation

end.
