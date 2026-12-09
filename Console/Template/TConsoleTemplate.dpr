program TConsoleTemplate;

{$APPTYPE CONSOLE}

{$R *.res}

uses
  System.SysUtils,
  FireDAC.ConsoleUI.Wait,
  TConsoleTemplate.Connection in 'TConsoleTemplate.Connection.pas',
{ TFeature:sqlite }
  TConsoleTemplate.Database in 'TConsoleTemplate.Database.pas',
{ /TFeature:sqlite }
  TConsoleTemplate.Model.Person in 'TConsoleTemplate.Model.Person.pas',
  TConsoleTemplate.Main in 'TConsoleTemplate.Main.pas';

var
  LMain: TMain;
begin
{$IFDEF DEBUG}
  ReportMemoryLeaksOnShutdown := True;
{$ENDIF}
  try
    LMain := TMain.Create;
    try
      LMain.Run;
    finally
      LMain.Free;
    end;
  except
    on E: Exception do
      Writeln(Format('%s: %s', [E.ClassName, E.Message]));
  end;

  Writeln;
  Write('Press ENTER to exit...');
  Readln;
end.
