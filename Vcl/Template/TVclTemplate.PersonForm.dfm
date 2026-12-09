object PersonForm: TPersonForm
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'Person'
  ClientHeight = 153
  ClientWidth = 400
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poMainFormCenter
  TextHeight = 15
  object FirstnameEdit: TLabeledEdit
    Left = 16
    Top = 28
    Width = 368
    Height = 23
    EditLabel.Width = 54
    EditLabel.Height = 15
    EditLabel.Caption = 'Firstname'
    MaxLength = 100
    TabOrder = 0
    Text = ''
  end
  object LastnameEdit: TLabeledEdit
    Left = 16
    Top = 76
    Width = 368
    Height = 23
    EditLabel.Width = 53
    EditLabel.Height = 15
    EditLabel.Caption = 'Lastname'
    MaxLength = 100
    TabOrder = 1
    Text = ''
  end
  object OkButton: TButton
    Left = 228
    Top = 116
    Width = 75
    Height = 25
    Caption = 'OK'
    Default = True
    TabOrder = 2
    OnClick = OkButtonClick
  end
  object CancelButton: TButton
    Left = 309
    Top = 116
    Width = 75
    Height = 25
    Cancel = True
    Caption = 'Cancel'
    ModalResult = 2
    TabOrder = 3
  end
end
