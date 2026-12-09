program TVclTemplate;

uses
  Vcl.Forms,
  FireDAC.ConsoleUI.Wait,
  FireDAC.VCLUI.Wait,
  TVclTemplate.Connection in 'TVclTemplate.Connection.pas',
{ TFeature:sqlite }
  TVclTemplate.Database in 'TVclTemplate.Database.pas',
{ /TFeature:sqlite }
  TVclTemplate.Persistence in 'TVclTemplate.Persistence.pas',
  TVclTemplate.Model.Person in 'TVclTemplate.Model.Person.pas',
  TVclTemplate.PersonForm in 'TVclTemplate.PersonForm.pas' {PersonForm},
  TVclTemplate.MainForm in 'TVclTemplate.MainForm.pas' {MainForm};

{$R *.res}

begin
{$IFDEF DEBUG}
  ReportMemoryLeaksOnShutdown := True;
{$ENDIF}
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TMainForm, MainForm);
  Application.Run;
end.
