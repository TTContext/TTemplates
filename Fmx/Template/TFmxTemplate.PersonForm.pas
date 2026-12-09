unit TFmxTemplate.PersonForm;

{$WARN UNKNOWN_CUSTOM_ATTRIBUTE ERROR}

interface

uses
  System.SysUtils,
  System.Types,
  System.UITypes,
  System.Classes,
  System.Variants,
  FMX.Types,
  FMX.Controls,
  FMX.Forms,
  FMX.Graphics,
  FMX.Dialogs,
  FMX.StdCtrls,
  FMX.Edit,
  FMX.Controls.Presentation,
  Trysil.Context,
  Trysil.Binding,
  Trysil.Binding.Attributes,

  TFmxTemplate.Model.Person;

type

{ TPersonForm }

  TPersonForm = class(TForm)
    FirstnameLabel: TLabel;
    [TBind('Firstname', 'Text')]
    FirstnameEdit: TEdit;
    LastnameLabel: TLabel;
    [TBind('Lastname', 'Text')]
    LastnameEdit: TEdit;
    OkButton: TButton;
    CancelButton: TButton;
    procedure OkButtonClick(Sender: TObject);
  strict private
    FContext: TTContext;
    FPerson: TPerson;
    FBinding: TTBinding;
  public
    constructor Create(
      const AContext: TTContext; const APerson: TPerson); reintroduce;
    destructor Destroy; override;

    procedure AfterConstruction; override;
  end;

implementation

{$R *.fmx}

{ TPersonForm }

constructor TPersonForm.Create(
  const AContext: TTContext; const APerson: TPerson);
begin
  inherited Create(nil);
  FContext := AContext;
  FPerson := APerson;
  FBinding := TTBinding.Create(FPerson, Self);
end;

destructor TPersonForm.Destroy;
begin
  FBinding.Free;
  inherited Destroy;
end;

procedure TPersonForm.AfterConstruction;
begin
  inherited AfterConstruction;
  FBinding.Apply;
end;

procedure TPersonForm.OkButtonClick(Sender: TObject);
begin
  FBinding.Retrieve;
  FContext.Save<TPerson>(FPerson);
  ModalResult := mrOk;
end;

end.
