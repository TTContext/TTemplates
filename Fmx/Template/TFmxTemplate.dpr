program TFmxTemplate;

uses
  System.StartUpCopy,
  FMX.Forms,
  FireDAC.ConsoleUI.Wait,
  FireDAC.FMXUI.Wait,
  TFmxTemplate.Connection in 'TFmxTemplate.Connection.pas',
{ TFeature:sqlite }
  TFmxTemplate.Database in 'TFmxTemplate.Database.pas',
{ /TFeature:sqlite }
  TFmxTemplate.Persistence in 'TFmxTemplate.Persistence.pas',
  TFmxTemplate.Model.Person in 'TFmxTemplate.Model.Person.pas',
  TFmxTemplate.PersonForm in 'TFmxTemplate.PersonForm.pas' {PersonForm},
  TFmxTemplate.MainForm in 'TFmxTemplate.MainForm.pas' {MainForm};

{$R *.res}

begin
{$IFDEF DEBUG}
  ReportMemoryLeaksOnShutdown := True;
{$ENDIF}
  Application.Initialize;
  Application.CreateForm(TMainForm, MainForm);
  Application.Run;
end.
