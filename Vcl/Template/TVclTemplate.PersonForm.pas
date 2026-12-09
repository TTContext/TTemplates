unit TVclTemplate.PersonForm;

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
  Vcl.Mask,
  Trysil.Context,
  Trysil.Binding,
  Trysil.Binding.Attributes,

  TVclTemplate.Model.Person;

type

{ TPersonForm }

  TPersonForm = class(TForm)
    [TBind('Firstname', 'Text')]
    FirstnameEdit: TLabeledEdit;
    [TBind('Lastname', 'Text')]
    LastnameEdit: TLabeledEdit;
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

{$R *.dfm}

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
