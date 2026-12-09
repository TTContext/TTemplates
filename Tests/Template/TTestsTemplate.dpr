program TTestsTemplate;

{$APPTYPE CONSOLE}
{$STRONGLINKTYPES ON}

uses
  System.SysUtils,
  FireDAC.ConsoleUI.Wait,
  DUnitX.TestFramework,
  DUnitX.Loggers.Console,
  TTestsTemplate.Connection in 'TTestsTemplate.Connection.pas',
{ TFeature:sqlite }
  TTestsTemplate.Database in 'TTestsTemplate.Database.pas',
{ /TFeature:sqlite }
  TTestsTemplate.Persistence in 'TTestsTemplate.Persistence.pas',
  TTestsTemplate.Model.Person in 'TTestsTemplate.Model.Person.pas',
  TTestsTemplate.Tests.Person in 'TTestsTemplate.Tests.Person.pas';

{$R *.res}

var
  LRunner: ITestRunner;
  LResults: IRunResults;
begin
  try
    TDUnitX.CheckCommandLine;
    LRunner := TDUnitX.CreateRunner;
    LRunner.UseRTTI := False;
    LRunner.FailsOnNoAsserts := False;
    LRunner.AddLogger(TDUnitXConsoleLogger.Create(False));
    LResults := LRunner.Execute;
    if not LResults.AllPassed then
      System.ExitCode := EXIT_ERRORS;
  except
    on E: Exception do
      Writeln(Format('%s: %s', [E.ClassName, E.Message]));
  end;

  if TDUnitX.Options.ExitBehavior = TDUnitXExitBehavior.Pause then
  begin
    Writeln;
    Write('Press ENTER to exit...');
    Readln;
  end;
end.
