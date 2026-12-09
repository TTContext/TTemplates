unit TVclTemplate.MainForm;

{$WARN UNKNOWN_CUSTOM_ATTRIBUTE ERROR}

interface

uses
  Winapi.Windows,
  Winapi.Messages,
  System.SysUtils,
  System.Variants,
  System.Classes,
  System.UITypes,
  Vcl.Graphics,
  Vcl.Controls,
  Vcl.Forms,
  Vcl.Dialogs,
  Vcl.StdCtrls,
  Vcl.ExtCtrls,
  Vcl.ComCtrls,
  Trysil.Types,
  Trysil.Generics.Collections,
  Trysil.Binding.Attributes,
  Trysil.Binding.Vcl.ListView,

  TVclTemplate.Persistence,
  TVclTemplate.Model.Person,
  TVclTemplate.PersonForm;

type

{ TMainForm }

  TMainForm = class(TForm)
    ButtonPanel: TPanel;
    NewButton: TButton;
    EditButton: TButton;
    DeleteButton: TButton;
    [TBindColumn('ID')]
    [TBindColumn('Firstname')]
    [TBindColumn('Lastname')]
    PersonsListView: TListView;
    procedure NewButtonClick(Sender: TObject);
    procedure EditButtonClick(Sender: TObject);
    procedure DeleteButtonClick(Sender: TObject);
    procedure PersonsListViewDblClick(Sender: TObject);
  strict private
    FPersistence: TPersistence;
    FPersons: TTList<TPerson>;
    FBinding: TTListViewBinding<TPerson>;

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

{$R *.dfm}

{ TMainForm }

constructor TMainForm.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FPersistence := TPersistence.Create;
  FPersons := FPersistence.Context.CreateEntityList<TPerson>();
  FBinding := TTListViewBinding<TPerson>.Create(Self, PersonsListView);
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
  result := MessageDlg(
    Format('Delete %s %s?', [APerson.Firstname, APerson.Lastname]),
    TMsgDlgType.mtConfirmation,
    [TMsgDlgBtn.mbYes, TMsgDlgBtn.mbNo],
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

procedure TMainForm.PersonsListViewDblClick(Sender: TObject);
begin
  EditButtonClick(Sender);
end;

end.
