unit TFmxTemplate.MainForm;

{$WARN UNKNOWN_CUSTOM_ATTRIBUTE ERROR}

interface

uses
  System.SysUtils,
  System.Types,
  System.UITypes,
  System.Classes,
  System.Variants,
  System.Rtti,
  FMX.Types,
  FMX.Controls,
  FMX.Forms,
  FMX.Graphics,
  FMX.Dialogs,
  FMX.DialogService.Sync,
  FMX.StdCtrls,
  FMX.Layouts,
  FMX.Grid.Style,
  FMX.Grid,
  FMX.ScrollBox,
  FMX.Controls.Presentation,
  Trysil.Types,
  Trysil.Generics.Collections,
  Trysil.Binding.Attributes,
  Trysil.Binding.Fmx.StringGrid,

  TFmxTemplate.Persistence,
  TFmxTemplate.Model.Person,
  TFmxTemplate.PersonForm;

type

{ TMainForm }

  TMainForm = class(TForm)
    ButtonLayout: TLayout;
    NewButton: TButton;
    EditButton: TButton;
    DeleteButton: TButton;
    [TBindColumn('ID')]
    [TBindColumn('Firstname')]
    [TBindColumn('Lastname')]
    PersonsGrid: TStringGrid;
    IDColumn: TStringColumn;
    FirstnameColumn: TStringColumn;
    LastnameColumn: TStringColumn;
    procedure NewButtonClick(Sender: TObject);
    procedure EditButtonClick(Sender: TObject);
    procedure DeleteButtonClick(Sender: TObject);
    procedure PersonsGridCellDblClick(
      const Column: TColumn; const Row: Integer);
  strict private
    FPersistence: TPersistence;
    FPersons: TTList<TPerson>;
    FBinding: TTFmxStringGridBinding<TPerson>;

    procedure LoadPersons;
    procedure SelectPerson(const AID: TTPrimaryKey);
    function ShowPersonForm(const APerson: TPerson): Boolean;
    function ConfirmDelete(const APerson: TPerson): Boolean;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;

    procedure AfterConstruction; override;
  end;

var
  MainForm: TMainForm;

implementation

{$R *.fmx}

{ TMainForm }

constructor TMainForm.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FPersistence := TPersistence.Create;
  FPersons := FPersistence.Context.CreateEntityList<TPerson>();
  FBinding := TTFmxStringGridBinding<TPerson>.Create(Self, PersonsGrid);
end;

destructor TMainForm.Destroy;
begin
  FBinding.Free;
  FPersons.Free;
  FPersistence.Free;
  inherited Destroy;
end;

procedure TMainForm.AfterConstruction;
begin
  inherited AfterConstruction;
  LoadPersons;
end;

procedure TMainForm.LoadPersons;
begin
  FPersistence.Context.SelectAll<TPerson>(FPersons);
  FBinding.Apply(FPersons);
end;

procedure TMainForm.SelectPerson(const AID: TTPrimaryKey);
begin
  FBinding.Select(
    function(const APerson: TPerson): Boolean
    begin
      result := APerson.ID = AID;
    end);
end;

function TMainForm.ShowPersonForm(const APerson: TPerson): Boolean;
var
  LForm: TPersonForm;
begin
  LForm := TPersonForm.Create(FPersistence.Context, APerson);
  try
    result := LForm.ShowModal = mrOk;
  finally
    LForm.Free;
  end;
end;

function TMainForm.ConfirmDelete(const APerson: TPerson): Boolean;
begin
  result := TDialogServiceSync.MessageDialog(
    Format('Delete %s %s?', [APerson.Firstname, APerson.Lastname]),
    TMsgDlgType.mtConfirmation,
    [TMsgDlgBtn.mbYes, TMsgDlgBtn.mbNo],
    TMsgDlgBtn.mbNo,
    0) = mrYes;
end;

procedure TMainForm.NewButtonClick(Sender: TObject);
var
  LPerson: TPerson;
begin
  LPerson := FPersistence.Context.CreateEntity<TPerson>();
  try
    if ShowPersonForm(LPerson) then
    begin
      LoadPersons;
      SelectPerson(LPerson.ID);
    end;
  finally
    FPersistence.Context.FreeEntity<TPerson>(LPerson);
  end;
end;

procedure TMainForm.EditButtonClick(Sender: TObject);
var
  LPerson: TPerson;
  LID: TTPrimaryKey;
begin
  LPerson := FBinding.Selected;
  if Assigned(LPerson) then
  begin
    LID := LPerson.ID;
    FPersistence.Context.Refresh<TPerson>(LPerson);
    if ShowPersonForm(LPerson) then
    begin
      LoadPersons;
      SelectPerson(LID);
    end;
  end;
end;

procedure TMainForm.DeleteButtonClick(Sender: TObject);
var
  LPerson: TPerson;
begin
  LPerson := FBinding.Selected;
  if Assigned(LPerson) and ConfirmDelete(LPerson) then
  begin
    FPersistence.Context.Delete<TPerson>(LPerson);
    LoadPersons;
  end;
end;

procedure TMainForm.PersonsGridCellDblClick(
  const Column: TColumn; const Row: Integer);
begin
  EditButtonClick(PersonsGrid);
end;

end.
