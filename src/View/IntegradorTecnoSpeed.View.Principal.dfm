object FormPrincipal: TFormPrincipal
  Left = 0
  Top = 0
  Caption = 'Integrador API x TecnoSpeed'
  ClientHeight = 651
  ClientWidth = 788
  Color = clBtnFace
  Constraints.MaxHeight = 690
  Constraints.MaxWidth = 1500
  Constraints.MinHeight = 690
  Constraints.MinWidth = 780
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poScreenCenter
  OnCreate = FormCreate
  TextHeight = 13
  object PageControl1: TPageControl
    Left = 0
    Top = 0
    Width = 788
    Height = 651
    ActivePage = TabSheet1
    Align = alClient
    TabOrder = 0
    object TabSheet1: TTabSheet
      Caption = 'Configura'#231#245'es'
      object Label3: TLabel
        Left = 20
        Top = 145
        Width = 81
        Height = 13
        Caption = 'Cnpj do Cedente'
      end
      object Label2: TLabel
        Left = 20
        Top = 117
        Width = 60
        Height = 13
        Caption = 'Token da SH'
      end
      object Label1: TLabel
        Left = 20
        Top = 89
        Width = 56
        Height = 13
        Caption = 'CNPJ da SH'
        Color = clBtnHighlight
        ParentColor = False
      end
      object edtTOKENSH: TEdit
        Left = 119
        Top = 114
        Width = 330
        Height = 21
        TabOrder = 2
        OnChange = GravarConfig
      end
      object edtCNPJSH: TEdit
        Left = 119
        Top = 87
        Width = 330
        Height = 21
        TabOrder = 1
        OnChange = GravarConfig
      end
      object edtCNPJCEDENTE: TEdit
        Left = 119
        Top = 141
        Width = 330
        Height = 21
        TabOrder = 3
        OnChange = GravarConfig
      end
      object rgAmbiente: TRadioGroup
        Left = 20
        Top = 8
        Width = 405
        Height = 57
        Caption = 'Ambiente'
        Columns = 2
        ItemIndex = 0
        Items.Strings = (
          'Homologa'#231#227'o'
          'Produ'#231#227'o')
        TabOrder = 0
        OnClick = GravarConfig
      end
    end
    object TabSheet2: TTabSheet
      Caption = 'Pagador'
      ImageIndex = 1
      object Panel1: TPanel
        Left = 0
        Top = 0
        Width = 377
        Height = 623
        Align = alLeft
        BevelOuter = bvNone
        TabOrder = 0
        object rgmetodoPagador: TRadioGroup
          AlignWithMargins = True
          Left = 20
          Top = 15
          Width = 354
          Height = 49
          Margins.Left = 20
          Margins.Top = 15
          Align = alTop
          Caption = 'Tipo de requisi'#231#227'o'
          Columns = 2
          ItemIndex = 0
          Items.Strings = (
            'Cadastro (POST)'
            'Atualiza'#231#227'o (PUT)')
          TabOrder = 0
          OnClick = rgmetodoPagadorClick
        end
        object GroupBox1: TGroupBox
          AlignWithMargins = True
          Left = 20
          Top = 70
          Width = 354
          Height = 534
          Margins.Left = 20
          Align = alTop
          Caption = 'Dados'
          TabOrder = 1
          object Label4: TLabel
            Left = 10
            Top = 75
            Width = 39
            Height = 13
            Caption = 'Nome*'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label5: TLabel
            Left = 10
            Top = 117
            Width = 24
            Height = 13
            Caption = 'Email'
          end
          object Label6: TLabel
            Left = 10
            Top = 19
            Width = 66
            Height = 13
            Caption = 'CPF / CNPJ*'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label7: TLabel
            Left = 11
            Top = 160
            Width = 55
            Height = 13
            Caption = 'Logradouro'
          end
          object Label8: TLabel
            Left = 11
            Top = 298
            Width = 41
            Height = 13
            Caption = 'Bairro*'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label9: TLabel
            Left = 11
            Top = 206
            Width = 133
            Height = 13
            Caption = 'N'#250'mero do logradouro*'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label10: TLabel
            Left = 11
            Top = 252
            Width = 135
            Height = 13
            Caption = 'Complemento do logradouro'
          end
          object Label11: TLabel
            Left = 11
            Top = 344
            Width = 45
            Height = 13
            Caption = 'Cidade*'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label12: TLabel
            Left = 11
            Top = 390
            Width = 45
            Height = 13
            Caption = 'Estado*'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label13: TLabel
            Left = 11
            Top = 436
            Width = 27
            Height = 13
            Caption = 'CEP*'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object edtPagadorNome: TEdit
            Left = 10
            Top = 92
            Width = 290
            Height = 21
            TabOrder = 1
            Text = 'EMPRESA'
          end
          object edtPagadorEmail: TEdit
            Left = 10
            Top = 136
            Width = 290
            Height = 21
            TabOrder = 2
            Text = 'empresa@loja.com.br'
          end
          object edtPagadorCPFCNPJ: TEdit
            Left = 10
            Top = 38
            Width = 290
            Height = 21
            TabOrder = 0
            Text = '55839502000100'
          end
          object edtPagadorLogradouro: TEdit
            Left = 11
            Top = 179
            Width = 290
            Height = 21
            TabOrder = 3
            Text = 'Rua de Teste'
          end
          object edtPagadorBairro: TEdit
            Left = 11
            Top = 317
            Width = 290
            Height = 21
            TabOrder = 6
            Text = 'Bairro de Teste'
          end
          object edtPagadorNumeroLogradouro: TEdit
            Left = 11
            Top = 225
            Width = 290
            Height = 21
            TabOrder = 4
            Text = '123'
          end
          object edtPagadorComplementoLogradouro: TEdit
            Left = 11
            Top = 271
            Width = 290
            Height = 21
            TabOrder = 5
          end
          object edtPagadorCidade: TEdit
            Left = 11
            Top = 363
            Width = 290
            Height = 21
            TabOrder = 7
            Text = 'RIO DE JANEIRO'
          end
          object cboPagadorEstado: TComboBox
            Left = 11
            Top = 409
            Width = 290
            Height = 21
            TabOrder = 8
            Text = 'RJ'#9
            Items.Strings = (
              #9
              'AL'#9
              'AP'#9
              'AM'#9
              'BA'#9
              'CE'#9
              'ES'#9
              'GO'#9
              'MA'#9
              'MT'#9
              'MS'#9
              'MG'#9
              'PA'#9
              'PB'#9
              'PR'#9
              'PE'#9
              'PI'#9
              'RJ'#9
              'RN'#9
              'RS'#9
              'RO'#9
              'RR'#9
              'SC'#9
              'SP'#9
              'SE'#9
              'TO'#9
              'DF'#9
              'AL'
              'AP'
              'AM'
              'BA'
              'CE'
              'ES'
              'GO'
              'MA'
              'MT'
              'MS'
              'MG'
              'PA'
              'PB'
              'PR'
              'PE'
              'PI'
              'RJ'
              'RN'
              'RS'
              'RO'
              'RR'
              'SC'
              'SP'
              'SE'
              'TO'
              'DF')
          end
          object edtPagadorCEP: TEdit
            Left = 11
            Top = 455
            Width = 290
            Height = 21
            TabOrder = 9
            Text = '26000000'
          end
          object btnCadastrarAlterarPagador: TButton
            Left = 11
            Top = 482
            Width = 290
            Height = 25
            Caption = 'Cadastrar'
            TabOrder = 10
            OnClick = btnCadastrarAlterarPagadorClick
          end
        end
      end
      object Panel2: TPanel
        Left = 377
        Top = 0
        Width = 403
        Height = 623
        Align = alClient
        BevelOuter = bvNone
        TabOrder = 1
        object Panel3: TPanel
          Left = 0
          Top = 0
          Width = 403
          Height = 101
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 0
          DesignSize = (
            403
            101)
          object Label14: TLabel
            Left = 24
            Top = 28
            Width = 355
            Height = 13
            Alignment = taCenter
            Anchors = [akLeft, akTop, akRight]
            AutoSize = False
            Caption = 'CPF / CNPJ (Deixe em branco para consultar todos)'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ExplicitWidth = 331
          end
          object Button1: TButton
            Left = 24
            Top = 74
            Width = 355
            Height = 25
            Anchors = [akLeft, akTop, akRight]
            Caption = 'Consultar um pagador'
            TabOrder = 0
            OnClick = Button1Click
          end
          object edtConsultarPagador: TEdit
            Left = 24
            Top = 47
            Width = 355
            Height = 21
            Anchors = [akLeft, akTop, akRight]
            TabOrder = 1
          end
        end
        object Panel4: TPanel
          AlignWithMargins = True
          Left = 24
          Top = 219
          Width = 355
          Height = 401
          Margins.Left = 24
          Margins.Right = 24
          Align = alClient
          TabOrder = 1
          object MemoResultPagador: TMemo
            Left = 1
            Top = 1
            Width = 353
            Height = 399
            Align = alClient
            TabOrder = 0
          end
        end
        object Panel6: TPanel
          AlignWithMargins = True
          Left = 24
          Top = 104
          Width = 355
          Height = 90
          Margins.Left = 24
          Margins.Right = 24
          Align = alTop
          TabOrder = 2
          object grdPagador: TDBGrid
            Left = 1
            Top = 1
            Width = 353
            Height = 88
            Align = alClient
            DataSource = dsPagador
            TabOrder = 0
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -11
            TitleFont.Name = 'Tahoma'
            TitleFont.Style = []
          end
        end
        object Panel7: TPanel
          Left = 0
          Top = 197
          Width = 403
          Height = 19
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 3
          DesignSize = (
            403
            19)
          object Label16: TLabel
            Left = 24
            Top = 3
            Width = 355
            Height = 13
            Alignment = taCenter
            Anchors = [akLeft, akTop, akRight]
            AutoSize = False
            Caption = 'Json Result'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ExplicitWidth = 331
          end
        end
      end
    end
    object TabSheet3: TTabSheet
      Caption = 'Contas'
      ImageIndex = 2
      object Panel9: TPanel
        Left = 0
        Top = 0
        Width = 377
        Height = 623
        Align = alLeft
        BevelOuter = bvNone
        TabOrder = 0
        object rgmetodoContas: TRadioGroup
          AlignWithMargins = True
          Left = 20
          Top = 15
          Width = 354
          Height = 49
          Margins.Left = 20
          Margins.Top = 15
          Align = alTop
          Caption = 'Tipo de requisi'#231#227'o'
          Columns = 3
          ItemIndex = 0
          Items.Strings = (
            'Cadastro (POST)'
            'Atualiza'#231#227'o (PUT)'
            'Exclus'#227'o (DELETE)')
          TabOrder = 0
          OnClick = rgmetodoContasClick
        end
        object GroupBox2: TGroupBox
          AlignWithMargins = True
          Left = 20
          Top = 70
          Width = 354
          Height = 550
          Margins.Left = 20
          Align = alClient
          Caption = 'Dados'
          TabOrder = 1
          object Label17: TLabel
            Left = 10
            Top = 75
            Width = 41
            Height = 13
            Caption = 'Banco*'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label18: TLabel
            Left = 10
            Top = 117
            Width = 52
            Height = 13
            Caption = 'Ag'#234'ncia*'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label19: TLabel
            Left = 11
            Top = 19
            Width = 133
            Height = 13
            Caption = 'CPF / CNPJ do Pagador*'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label20: TLabel
            Left = 11
            Top = 160
            Width = 40
            Height = 13
            Caption = 'Conta*'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label21: TLabel
            Left = 11
            Top = 298
            Width = 3
            Height = 13
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label22: TLabel
            Left = 11
            Top = 206
            Width = 124
            Height = 13
            Caption = 'D'#237'gito de Autoconfer'#234'ncia'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label23: TLabel
            Left = 11
            Top = 252
            Width = 161
            Height = 13
            Caption = 'Opera'#231#227'o de conta (Apenas CEF)'
          end
          object Label24: TLabel
            Left = 11
            Top = 344
            Width = 85
            Height = 13
            Caption = 'Conv'#234'nio ag'#234'ncia'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label25: TLabel
            Left = 11
            Top = 390
            Width = 98
            Height = 13
            Caption = 'N'#250'mero do conv'#234'nio'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label26: TLabel
            Left = 11
            Top = 436
            Width = 202
            Height = 13
            Caption = 'N'#250'mero sequ'#234'ncial do arquivo de remessa'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label27: TLabel
            Left = 154
            Top = 117
            Width = 27
            Height = 13
            Caption = 'D'#237'gito'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label28: TLabel
            Left = 154
            Top = 160
            Width = 27
            Height = 13
            Caption = 'D'#237'gito'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lblContasAccountHash: TLabel
            Left = 167
            Top = 19
            Width = 178
            Height = 13
            Caption = 'Account Hash* (PUT ou DELETE)'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            Visible = False
          end
          object edtContasAgencia: TEdit
            Left = 10
            Top = 136
            Width = 119
            Height = 21
            Hint = 
              'Ag'#234'ncia Mantenedora da Conta. C'#243'digo adotado pelo Banco respons'#225 +
              'vel pela conta, para identificar a qual unidade est'#225' vinculada a' +
              ' conta corrente.'
            TabOrder = 3
            Text = '7634'
          end
          object edtContasCNPJPagador: TEdit
            Left = 10
            Top = 38
            Width = 151
            Height = 21
            TabOrder = 0
            Text = '81797239000136'
          end
          object edtContasConta: TEdit
            Left = 11
            Top = 179
            Width = 118
            Height = 21
            Hint = 
              'N'#250'mero da Conta Corrente. N'#250'mero adotado pelo Banco, para identi' +
              'ficar univocamente a conta corrente utilizada pelo Cliente.'
            TabOrder = 5
            Text = '678'
          end
          object edtContasDAC: TEdit
            Left = 11
            Top = 225
            Width = 290
            Height = 21
            Hint = 
              'D'#237'gito de Autoconfer'#234'ncia. O valor a ser informado deve ser o me' +
              'smo que corresponde ao d'#237'gito da conta. Este campo tem como obje' +
              'tivo validar e garantir a consist'#234'ncia dos dados da conta banc'#225'r' +
              'ia.'
            TabOrder = 7
            Text = '5'
          end
          object edtContasOperacaoConta: TEdit
            Left = 11
            Top = 271
            Width = 290
            Height = 21
            Hint = 
              'Este campo '#233' utilizado apenas para o banco 104-Caixa, e pode ser' +
              ' chamado de opera'#231#227'o de conta no banco em quest'#227'o.'
            TabOrder = 8
          end
          object edtContasConvenioAgencia: TEdit
            Left = 11
            Top = 363
            Width = 290
            Height = 21
            Hint = 
              'Este campo '#233' utilizado para informar uma outra ag'#234'ncia vinculada' +
              ' ao seu conv'#234'nio atual, que deve ser preenchido caso o banco inf' +
              'orme alguma ag'#234'ncia espec'#237'fica.'
            TabOrder = 10
          end
          object edtContasNroSequencialRemessa: TEdit
            Left = 11
            Top = 455
            Width = 290
            Height = 21
            Hint = 
              'N'#250'mero Sequencial do Arquivo. Informar o '#250'ltimo n'#250'mero sequencia' +
              'l utilizado pela gera'#231#227'o do arquivo de remessa.'
            TabOrder = 12
          end
          object btnCadastrarAlterarConta: TButton
            Left = 11
            Top = 490
            Width = 290
            Height = 25
            Caption = 'Cadastrar'
            TabOrder = 13
            OnClick = btnCadastrarAlterarContaClick
          end
          object cboContasBanco: TComboBox
            Left = 11
            Top = 90
            Width = 290
            Height = 21
            TabOrder = 2
            Text = '001: Banco do Brasil'
            Items.Strings = (
              '001: Banco do Brasil'
              '004: Banco do Nordeste do Brasil'
              '033: Banco Santander'
              '041: Banco Banrisul'
              '104: Caixa Econ'#244'nima Federal'
              '136: Banco Unicred'
              '237: Banco Bradesco'
              '318: Banco BMG'
              '341: Banco Ita'#250
              '422: Banco Safra'
              '745: Banco Citibank'
              '748: Banco Sicredi'
              '756: Banco Sicoob')
          end
          object edtContasAgenciaDigito: TEdit
            Left = 154
            Top = 136
            Width = 103
            Height = 21
            Hint = 
              'Ag'#234'ncia Mantenedora da Conta. C'#243'digo adotado pelo Banco respons'#225 +
              'vel pela conta, para identificar a qual unidade est'#225' vinculada a' +
              ' conta corrente.'
            TabOrder = 4
            Text = '1'
          end
          object edtContasContaDigito: TEdit
            Left = 154
            Top = 179
            Width = 103
            Height = 21
            Hint = 
              'D'#237'gito Verificador da Conta. C'#243'digo adotado pelo respons'#225'vel pel' +
              'a conta corrente, para verifica'#231#227'o da autenticidade do N'#250'mero da' +
              ' Conta Corrente.'
            TabOrder = 6
            Text = '5'
          end
          object rgContasContaPagamento: TRadioGroup
            Left = 11
            Top = 298
            Width = 289
            Height = 40
            Hint = 
              'Este campo '#233' utilizado apenas para o banco 033-Santander - campo' +
              ' para informar se a conta '#233' uma conta de pagamento ou n'#227'o'
            Caption = 'Conta de pagamento (Apenas Santander)'
            Columns = 2
            ItemIndex = 0
            Items.Strings = (
              'N'#227'o'
              'Sim')
            TabOrder = 9
          end
          object edtContasNumeroConvenio: TEdit
            Left = 11
            Top = 409
            Width = 290
            Height = 21
            Hint = 
              'N'#250'mero Sequencial do Arquivo. Informar o '#250'ltimo n'#250'mero sequencia' +
              'l utilizado pela gera'#231#227'o do arquivo de remessa.'
            TabOrder = 11
          end
          object edtContasAccountHash: TEdit
            Left = 167
            Top = 38
            Width = 134
            Height = 21
            TabOrder = 1
            Visible = False
          end
        end
      end
      object Panel10: TPanel
        Left = 377
        Top = 0
        Width = 403
        Height = 623
        Align = alClient
        BevelOuter = bvNone
        TabOrder = 1
        object Panel11: TPanel
          Left = 0
          Top = 0
          Width = 403
          Height = 101
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 0
          DesignSize = (
            403
            101)
          object Label29: TLabel
            Left = 24
            Top = 28
            Width = 355
            Height = 13
            Alignment = taCenter
            Anchors = [akLeft, akTop, akRight]
            AutoSize = False
            Caption = 'Account Hash  (Deixe em branco para consultar todas)'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ExplicitWidth = 331
          end
          object Button2: TButton
            Left = 24
            Top = 74
            Width = 355
            Height = 25
            Anchors = [akLeft, akTop, akRight]
            Caption = 'Consultar uma conta'
            TabOrder = 0
            OnClick = Button2Click
          end
          object edtConsultarConta: TEdit
            Left = 24
            Top = 47
            Width = 355
            Height = 21
            Anchors = [akLeft, akTop, akRight]
            TabOrder = 1
          end
        end
        object Panel12: TPanel
          AlignWithMargins = True
          Left = 24
          Top = 219
          Width = 355
          Height = 401
          Margins.Left = 24
          Margins.Right = 24
          Align = alClient
          TabOrder = 1
          object MemoResultContas: TMemo
            Left = 1
            Top = 1
            Width = 353
            Height = 399
            Align = alClient
            TabOrder = 0
          end
        end
        object Panel14: TPanel
          AlignWithMargins = True
          Left = 24
          Top = 104
          Width = 355
          Height = 90
          Margins.Left = 24
          Margins.Right = 24
          Align = alTop
          TabOrder = 2
          object DBGrid1: TDBGrid
            Left = 1
            Top = 1
            Width = 353
            Height = 88
            Align = alClient
            DataSource = dsContas
            TabOrder = 0
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -11
            TitleFont.Name = 'Tahoma'
            TitleFont.Style = []
          end
        end
        object Panel15: TPanel
          Left = 0
          Top = 197
          Width = 403
          Height = 19
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 3
          DesignSize = (
            403
            19)
          object Label31: TLabel
            Left = 24
            Top = 3
            Width = 355
            Height = 13
            Alignment = taCenter
            Anchors = [akLeft, akTop, akRight]
            AutoSize = False
            Caption = 'Json Result'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ExplicitWidth = 331
          end
        end
      end
    end
    object TabSheet4: TTabSheet
      Caption = 'Pagamentos'
      ImageIndex = 3
      object PageControl2: TPageControl
        Left = 0
        Top = 0
        Width = 780
        Height = 623
        ActivePage = TabSheet5
        Align = alClient
        TabOrder = 0
        object TabSheet5: TTabSheet
          Caption = 'Geral'
          object Panel5: TPanel
            Left = 0
            Top = 0
            Width = 321
            Height = 595
            Align = alLeft
            BevelOuter = bvNone
            TabOrder = 0
            object rgMetodoPagamentos: TRadioGroup
              AlignWithMargins = True
              Left = 20
              Top = 15
              Width = 298
              Height = 49
              Margins.Left = 20
              Margins.Top = 15
              Align = alTop
              Caption = 'Tipo de requisi'#231#227'o'
              Columns = 2
              ItemIndex = 0
              Items.Strings = (
                'Consultar (GET)'
                'Exclus'#227'o (DELETE)')
              TabOrder = 0
              OnClick = rgMetodoPagamentosClick
            end
            object GroupBox3: TGroupBox
              AlignWithMargins = True
              Left = 20
              Top = 70
              Width = 298
              Height = 522
              Margins.Left = 20
              Align = alClient
              Caption = 'Dados'
              TabOrder = 1
              object Label15: TLabel
                Left = 19
                Top = 27
                Width = 133
                Height = 13
                Caption = 'CPF / CNPJ do Pagador*'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object Label30: TLabel
                Left = 20
                Top = 91
                Width = 47
                Height = 13
                Caption = 'Unique ID'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object edtPagamentosCNPJPagador: TEdit
                Left = 18
                Top = 46
                Width = 151
                Height = 21
                TabOrder = 0
                Text = '81797239000136'
              end
              object edtPagamentosUniqueID: TEdit
                Left = 19
                Top = 110
                Width = 151
                Height = 21
                TabOrder = 1
                Text = 'RC72AU'
              end
              object btnConsultarExcluirPagamento: TButton
                Left = 18
                Top = 162
                Width = 270
                Height = 25
                Caption = 'Consultar'
                TabOrder = 2
                OnClick = btnConsultarExcluirPagamentoClick
              end
            end
          end
          object Panel8: TPanel
            Left = 321
            Top = 0
            Width = 451
            Height = 595
            Align = alClient
            BevelOuter = bvNone
            TabOrder = 1
            object Panel16: TPanel
              AlignWithMargins = True
              Left = 24
              Top = 326
              Width = 403
              Height = 266
              Margins.Left = 24
              Margins.Right = 24
              Align = alClient
              TabOrder = 0
              object MemoResultPagamentos: TMemo
                Left = 1
                Top = 1
                Width = 401
                Height = 264
                Align = alClient
                TabOrder = 0
              end
            end
            object Panel17: TPanel
              AlignWithMargins = True
              Left = 24
              Top = 3
              Width = 403
              Height = 70
              Margins.Left = 24
              Margins.Right = 24
              Align = alTop
              TabOrder = 1
              object Label32: TLabel
                Left = 1
                Top = 1
                Width = 401
                Height = 13
                Align = alTop
                Alignment = taCenter
                AutoSize = False
                Caption = 'Pagamento'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitLeft = 32
                ExplicitTop = 36
                ExplicitWidth = 331
              end
              object DBGrid2: TDBGrid
                Left = 1
                Top = 14
                Width = 401
                Height = 55
                Align = alClient
                DataSource = dsPagamentosGeralPagamento
                TabOrder = 0
                TitleFont.Charset = DEFAULT_CHARSET
                TitleFont.Color = clWindowText
                TitleFont.Height = -11
                TitleFont.Name = 'Tahoma'
                TitleFont.Style = []
              end
            end
            object Panel18: TPanel
              Left = 0
              Top = 304
              Width = 451
              Height = 19
              Align = alTop
              BevelOuter = bvNone
              TabOrder = 2
              DesignSize = (
                451
                19)
              object Label33: TLabel
                Left = 24
                Top = 3
                Width = 355
                Height = 13
                Alignment = taCenter
                Anchors = [akLeft, akTop, akRight]
                AutoSize = False
                Caption = 'Json Result'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitWidth = 331
              end
            end
            object Panel13: TPanel
              AlignWithMargins = True
              Left = 24
              Top = 79
              Width = 403
              Height = 70
              Margins.Left = 24
              Margins.Right = 24
              Align = alTop
              TabOrder = 3
              object Label34: TLabel
                Left = 1
                Top = 1
                Width = 401
                Height = 13
                Align = alTop
                Alignment = taCenter
                AutoSize = False
                Caption = 'Benefici'#225'rio'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitLeft = 32
                ExplicitTop = 36
                ExplicitWidth = 331
              end
              object DBGrid3: TDBGrid
                Left = 1
                Top = 14
                Width = 401
                Height = 55
                Margins.Left = 10
                Margins.Top = 10
                Margins.Right = 10
                Margins.Bottom = 10
                Align = alClient
                DataSource = dsPagamentosGeralBeneficiario
                TabOrder = 0
                TitleFont.Charset = DEFAULT_CHARSET
                TitleFont.Color = clWindowText
                TitleFont.Height = -11
                TitleFont.Name = 'Tahoma'
                TitleFont.Style = []
              end
            end
            object Panel19: TPanel
              AlignWithMargins = True
              Left = 24
              Top = 155
              Width = 403
              Height = 70
              Margins.Left = 24
              Margins.Right = 24
              Align = alTop
              TabOrder = 4
              object Label35: TLabel
                Left = 1
                Top = 1
                Width = 401
                Height = 13
                Align = alTop
                Alignment = taCenter
                AutoSize = False
                Caption = 'Ocorr'#234'ncias'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitLeft = 32
                ExplicitTop = 36
                ExplicitWidth = 331
              end
              object DBGrid4: TDBGrid
                Left = 1
                Top = 14
                Width = 401
                Height = 55
                Margins.Left = 10
                Margins.Top = 10
                Margins.Right = 10
                Margins.Bottom = 10
                Align = alClient
                DataSource = dsPagamentosGeralOcorrencias
                TabOrder = 0
                TitleFont.Charset = DEFAULT_CHARSET
                TitleFont.Color = clWindowText
                TitleFont.Height = -11
                TitleFont.Name = 'Tahoma'
                TitleFont.Style = []
              end
            end
            object Panel27: TPanel
              AlignWithMargins = True
              Left = 24
              Top = 231
              Width = 403
              Height = 70
              Margins.Left = 24
              Margins.Right = 24
              Align = alTop
              TabOrder = 5
              object Label71: TLabel
                Left = 1
                Top = 1
                Width = 401
                Height = 13
                Align = alTop
                Alignment = taCenter
                AutoSize = False
                Caption = 'TAGS'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitLeft = 32
                ExplicitTop = 36
                ExplicitWidth = 331
              end
              object DBGrid8: TDBGrid
                Left = 1
                Top = 14
                Width = 401
                Height = 55
                Margins.Left = 10
                Margins.Top = 10
                Margins.Right = 10
                Margins.Bottom = 10
                Align = alClient
                DataSource = dsPagamentosGeralTAG
                TabOrder = 0
                TitleFont.Charset = DEFAULT_CHARSET
                TitleFont.Color = clWindowText
                TitleFont.Height = -11
                TitleFont.Name = 'Tahoma'
                TitleFont.Style = []
              end
            end
          end
        end
        object TabSheet15: TTabSheet
          Caption = 'T'#237'tulos com c'#243'digo de barras'
          ImageIndex = 10
          object Panel20: TPanel
            Left = 0
            Top = 0
            Width = 377
            Height = 595
            Align = alLeft
            BevelOuter = bvNone
            TabOrder = 0
            object GroupBox4: TGroupBox
              AlignWithMargins = True
              Left = 20
              Top = 3
              Width = 354
              Height = 589
              Margins.Left = 20
              Align = alClient
              Caption = 'Dados'
              TabOrder = 0
              object ScrollBox1: TScrollBox
                AlignWithMargins = True
                Left = 5
                Top = 18
                Width = 344
                Height = 535
                Align = alClient
                BevelInner = bvNone
                BevelOuter = bvNone
                BorderStyle = bsNone
                ParentBackground = True
                TabOrder = 0
                object Label36: TLabel
                  Left = 13
                  Top = 113
                  Width = 128
                  Height = 13
                  Caption = 'Forma de Pagamento*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label37: TLabel
                  Left = 13
                  Top = 155
                  Width = 118
                  Height = 13
                  Caption = 'Descri'#231#227'o do Pagamento'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label38: TLabel
                  Left = 13
                  Top = 19
                  Width = 133
                  Height = 13
                  Caption = 'CPF / CNPJ do Pagador*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label39: TLabel
                  Left = 13
                  Top = 198
                  Width = 102
                  Height = 13
                  Caption = 'C'#243'digo de Barras*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label41: TLabel
                  Left = 13
                  Top = 244
                  Width = 121
                  Height = 13
                  Caption = 'Data do Vencimento*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label42: TLabel
                  Left = 13
                  Top = 290
                  Width = 140
                  Height = 13
                  Caption = 'Valor Nominal do Boleto*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label48: TLabel
                  Left = 167
                  Top = 19
                  Width = 84
                  Height = 13
                  Caption = 'Account Hash*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label46: TLabel
                  Left = 167
                  Top = 244
                  Width = 95
                  Height = 13
                  Caption = 'Data do Pagamento'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label47: TLabel
                  Left = 167
                  Top = 290
                  Width = 87
                  Height = 13
                  Caption = 'Valor do Desconto'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label43: TLabel
                  Left = 13
                  Top = 335
                  Width = 73
                  Height = 13
                  Caption = 'Valor dos Juros'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label44: TLabel
                  Left = 167
                  Top = 335
                  Width = 60
                  Height = 13
                  Caption = 'Valor L'#237'quido'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label45: TLabel
                  Left = 13
                  Top = 381
                  Width = 95
                  Height = 13
                  Caption = 'C'#243'digo da instru'#231#227'o'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label49: TLabel
                  Left = 13
                  Top = 427
                  Width = 83
                  Height = 13
                  Caption = 'Nome do Avalista'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label50: TLabel
                  Left = 13
                  Top = 470
                  Width = 110
                  Height = 13
                  Caption = 'CPF / CNPJ do Avalista'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label51: TLabel
                  Left = 14
                  Top = 516
                  Width = 129
                  Height = 13
                  Caption = 'Tipo de compromisso (CEF)'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label52: TLabel
                  Left = 13
                  Top = 564
                  Width = 157
                  Height = 13
                  Caption = 'Par'#226'metro de Transmiss'#227'o (CEF)'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label101: TLabel
                  Left = 13
                  Top = 65
                  Width = 119
                  Height = 13
                  Caption = 'Identificador Local (TAG)'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object edtPagamentosTituloDescricaoPgto: TEdit
                  Left = 13
                  Top = 174
                  Width = 290
                  Height = 21
                  TabOrder = 4
                  Text = 'Teste pagamento'
                end
                object edtPagamentosTituloCNPJPagador: TEdit
                  Left = 11
                  Top = 38
                  Width = 150
                  Height = 21
                  TabOrder = 0
                  Text = '81797239000136'
                end
                object edtPagamentosTituloBarrasPgto: TEdit
                  Left = 13
                  Top = 217
                  Width = 290
                  Height = 21
                  TabOrder = 5
                  Text = '26090247956065090712885200000009696810000002000'
                end
                object cboPagamentosTituloFormaPgto: TComboBox
                  Left = 13
                  Top = 128
                  Width = 290
                  Height = 21
                  ItemIndex = 4
                  TabOrder = 3
                  Text = '13: Pagamentos de concession'#225'rias'
                  Items.Strings = (
                    '01: Conta Corrente'
                    '03: DOC'
                    '05: Poupan'#231'a'
                    '11: Tributos com c'#243'digo de barras'
                    '13: Pagamentos de concession'#225'rias'
                    '16: Tributo DARF Normal'
                    '17: Tributo GPS'
                    '18: Tributo DARF Simples'
                    '19: IPTU/ISS/OUTROS TRIBUTOS MUNICIPAIS'
                    '21: Tributo DARJ'
                    '22: Tributo GARE SP ICMS'
                    '23: Tributo GARE SP DR'
                    '24: Tributo GARE SP ITCMD'
                    '25: IPVA'
                    '26: Licenciamento'
                    '27: DPVAT'
                    '30: T'#237'tulos de cobran'#231'a do pr'#243'prio banco'
                    '31: T'#237'tulos de cobran'#231'a de outros bancos'
                    '47 (beta)'#9'PIX QRCODE'
                    '41: TED Outra Titularidade'
                    '43: TED Mesma Titularidade'
                    '45: PIX (beta)')
                end
                object edtPagamentosTituloAccountHash: TEdit
                  Left = 167
                  Top = 38
                  Width = 136
                  Height = 21
                  TabOrder = 1
                  Text = 'jSz-Hm9Evi'
                end
                object edtPagamentosTituloVencimento: TDateTimePicker
                  Left = 14
                  Top = 263
                  Width = 127
                  Height = 21
                  Date = 45391.000000000000000000
                  Time = 0.899291365742101300
                  TabOrder = 6
                end
                object edtPagamentosTituloPagamento: TDateTimePicker
                  Left = 167
                  Top = 263
                  Width = 136
                  Height = 21
                  Date = 45384.000000000000000000
                  Time = 0.899291365742101300
                  TabOrder = 7
                end
                object edtPagamentosTituloValorNominal: TEdit
                  Left = 11
                  Top = 309
                  Width = 150
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 8
                  Text = '20'
                end
                object edtPagamentosTituloValorDesconto: TEdit
                  Left = 167
                  Top = 309
                  Width = 136
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 9
                  Text = '0'
                end
                object edtPagamentosTituloValorJuros: TEdit
                  Left = 13
                  Top = 354
                  Width = 150
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 10
                  Text = '0'
                end
                object edtPagamentosTituloValorLiquido: TEdit
                  Left = 167
                  Top = 354
                  Width = 136
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 11
                  Text = '20'
                end
                object edtPagamentosTituloCodigoInstrucao: TEdit
                  Left = 13
                  Top = 400
                  Width = 290
                  Height = 21
                  TabOrder = 12
                end
                object edtPagamentosTituloNomeAvalista: TEdit
                  Left = 13
                  Top = 446
                  Width = 290
                  Height = 21
                  TabOrder = 13
                end
                object edtPagamentosTituloCPFCNPJAvalista: TEdit
                  Left = 13
                  Top = 489
                  Width = 290
                  Height = 21
                  TabOrder = 14
                end
                object cboPagamentosTituloTipoCompromisso: TComboBox
                  Left = 13
                  Top = 535
                  Width = 290
                  Height = 21
                  TabOrder = 15
                  Items.Strings = (
                    '01: Pagamento a Fornecedor'
                    '02: Pagamento de Sal'#225'rios'
                    '03: Autopagamento'
                    '06: Sal'#225'rio Amplia'#231#227'o de Base'
                    '11: D'#233'bito em Conta')
                end
                object edtPagamentosTituloParametroTransmissao: TEdit
                  Left = 13
                  Top = 583
                  Width = 290
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 16
                end
                object GroupBox5: TGroupBox
                  Left = 13
                  Top = 629
                  Width = 290
                  Height = 600
                  Caption = 'Benefici'#225'rio'
                  TabOrder = 17
                  object Label40: TLabel
                    Left = 13
                    Top = 22
                    Width = 39
                    Height = 13
                    Caption = 'Nome*'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                  end
                  object Label53: TLabel
                    Left = 13
                    Top = 70
                    Width = 66
                    Height = 13
                    Caption = 'CPF / CNPJ*'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                  end
                  object Label54: TLabel
                    Left = 13
                    Top = 117
                    Width = 167
                    Height = 13
                    Caption = 'C'#243'digo do banco (Lista incompleta)'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label55: TLabel
                    Left = 13
                    Top = 165
                    Width = 38
                    Height = 13
                    Caption = 'Ag'#234'ncia'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label56: TLabel
                    Left = 153
                    Top = 165
                    Width = 27
                    Height = 13
                    Caption = 'D'#237'gito'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label57: TLabel
                    Left = 13
                    Top = 213
                    Width = 29
                    Height = 13
                    Caption = 'Conta'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label58: TLabel
                    Left = 153
                    Top = 213
                    Width = 27
                    Height = 13
                    Caption = 'D'#237'gito'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label59: TLabel
                    Left = 13
                    Top = 309
                    Width = 19
                    Height = 13
                    Caption = 'Rua'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label60: TLabel
                    Left = 13
                    Top = 263
                    Width = 107
                    Height = 13
                    Caption = 'DAC da conta/ag'#234'ncia'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label61: TLabel
                    Left = 203
                    Top = 309
                    Width = 37
                    Height = 13
                    Caption = 'N'#250'mero'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label62: TLabel
                    Left = 13
                    Top = 355
                    Width = 65
                    Height = 13
                    Caption = 'Complemento'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label63: TLabel
                    Left = 13
                    Top = 403
                    Width = 28
                    Height = 13
                    Caption = 'Bairro'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label64: TLabel
                    Left = 13
                    Top = 451
                    Width = 33
                    Height = 13
                    Caption = 'Cidade'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label65: TLabel
                    Left = 13
                    Top = 499
                    Width = 13
                    Height = 13
                    Caption = 'UF'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label66: TLabel
                    Left = 13
                    Top = 547
                    Width = 19
                    Height = 13
                    Caption = 'CEP'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object edtPagamentosTituloBeneficiarioNome: TEdit
                    Left = 13
                    Top = 41
                    Width = 262
                    Height = 21
                    TabOrder = 0
                    Text = 'Nome do Cliente'
                  end
                  object edtPagamentosTituloBeneficiarioCPFCNPJ: TEdit
                    Left = 13
                    Top = 89
                    Width = 262
                    Height = 21
                    TabOrder = 1
                    Text = '32120303053'
                  end
                  object cboPagamentosTituloBeneficiarioCodBanco: TComboBox
                    Left = 13
                    Top = 138
                    Width = 262
                    Height = 21
                    ItemIndex = 7
                    TabOrder = 2
                    Text = '260: Nubank'
                    Items.Strings = (
                      '001: Banco do Brasil'
                      '004: Banco do Nordeste do Brasil'
                      '033: Banco Santander'
                      '041: Banco Banrisul'
                      '104: Caixa Econ'#244'nima Federal'
                      '136: Banco Unicred'
                      '237: Banco Bradesco'
                      '260: Nubank'
                      '318: Banco BMG'
                      '341: Banco Ita'#250
                      '422: Banco Safra'
                      '745: Banco Citibank'
                      '748: Banco Sicredi'
                      '756: Banco Sicoob')
                  end
                  object edtPagamentosTituloBeneficiarioAgencia: TEdit
                    Left = 13
                    Top = 184
                    Width = 130
                    Height = 21
                    TabOrder = 3
                  end
                  object edtPagamentosTituloBeneficiarioAgenciaDigito: TEdit
                    Left = 153
                    Top = 184
                    Width = 124
                    Height = 21
                    TabOrder = 4
                  end
                  object edtPagamentosTituloBeneficiarioConta: TEdit
                    Left = 13
                    Top = 232
                    Width = 130
                    Height = 21
                    TabOrder = 5
                  end
                  object edtPagamentosTituloBeneficiarioContaDigito: TEdit
                    Left = 153
                    Top = 232
                    Width = 124
                    Height = 21
                    TabOrder = 6
                  end
                  object edtPagamentosTituloBeneficiarioRua: TEdit
                    Left = 13
                    Top = 328
                    Width = 180
                    Height = 21
                    TabOrder = 8
                  end
                  object edtPagamentosTituloBeneficiarioDAC: TEdit
                    Left = 13
                    Top = 282
                    Width = 262
                    Height = 21
                    TabOrder = 7
                  end
                  object edtPagamentosTituloBeneficiarioRuaNumero: TEdit
                    Left = 203
                    Top = 328
                    Width = 72
                    Height = 21
                    TabOrder = 9
                  end
                  object edtPagamentosTituloBeneficiarioComplemento: TEdit
                    Left = 13
                    Top = 374
                    Width = 262
                    Height = 21
                    TabOrder = 10
                  end
                  object edtPagamentosTituloBeneficiarioBairro: TEdit
                    Left = 13
                    Top = 422
                    Width = 262
                    Height = 21
                    TabOrder = 11
                  end
                  object edtPagamentosTituloBeneficiarioCidade: TEdit
                    Left = 13
                    Top = 470
                    Width = 262
                    Height = 21
                    TabOrder = 12
                  end
                  object edtPagamentosTituloBeneficiarioUF: TEdit
                    Left = 13
                    Top = 518
                    Width = 262
                    Height = 21
                    TabOrder = 13
                  end
                  object edtPagamentosTituloBeneficiarioCEP: TEdit
                    Left = 13
                    Top = 566
                    Width = 262
                    Height = 21
                    TabOrder = 14
                  end
                end
                object edtPagamentosTituloTAG: TEdit
                  Left = 13
                  Top = 84
                  Width = 290
                  Height = 21
                  TabOrder = 2
                  Text = '99999'
                end
              end
              object btnCriarPagamentoTitulo: TButton
                AlignWithMargins = True
                Left = 22
                Top = 559
                Width = 310
                Height = 25
                Margins.Left = 20
                Margins.Right = 20
                Align = alBottom
                Caption = 'Cadastrar'
                TabOrder = 1
                OnClick = btnCriarPagamentoTituloClick
              end
            end
          end
          object Panel21: TPanel
            Left = 377
            Top = 0
            Width = 395
            Height = 595
            Align = alClient
            BevelOuter = bvNone
            TabOrder = 1
            object Panel22: TPanel
              AlignWithMargins = True
              Left = 24
              Top = 250
              Width = 347
              Height = 342
              Margins.Left = 24
              Margins.Right = 24
              Align = alClient
              TabOrder = 0
              object MemoResultPagamentoTitulo: TMemo
                Left = 1
                Top = 1
                Width = 345
                Height = 340
                Align = alClient
                TabOrder = 0
              end
            end
            object Panel23: TPanel
              AlignWithMargins = True
              Left = 24
              Top = 3
              Width = 347
              Height = 70
              Margins.Left = 24
              Margins.Right = 24
              Align = alTop
              TabOrder = 1
              object Label67: TLabel
                Left = 1
                Top = 1
                Width = 345
                Height = 13
                Align = alTop
                Alignment = taCenter
                AutoSize = False
                Caption = 'Pagamento'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitLeft = 32
                ExplicitTop = 36
                ExplicitWidth = 331
              end
              object DBGrid5: TDBGrid
                Left = 1
                Top = 14
                Width = 345
                Height = 55
                Align = alClient
                DataSource = dsPagamentosTituloPagamento
                TabOrder = 0
                TitleFont.Charset = DEFAULT_CHARSET
                TitleFont.Color = clWindowText
                TitleFont.Height = -11
                TitleFont.Name = 'Tahoma'
                TitleFont.Style = []
              end
            end
            object Panel24: TPanel
              Left = 0
              Top = 228
              Width = 395
              Height = 19
              Align = alTop
              BevelOuter = bvNone
              TabOrder = 2
              DesignSize = (
                395
                19)
              object Label68: TLabel
                Left = 24
                Top = 3
                Width = 355
                Height = 13
                Alignment = taCenter
                Anchors = [akLeft, akTop, akRight]
                AutoSize = False
                Caption = 'Json Result'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitWidth = 331
              end
            end
            object Panel25: TPanel
              AlignWithMargins = True
              Left = 24
              Top = 79
              Width = 347
              Height = 70
              Margins.Left = 24
              Margins.Right = 24
              Align = alTop
              TabOrder = 3
              object Label69: TLabel
                Left = 1
                Top = 1
                Width = 345
                Height = 13
                Align = alTop
                Alignment = taCenter
                AutoSize = False
                Caption = 'Benefici'#225'rio'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitLeft = 32
                ExplicitTop = 36
                ExplicitWidth = 331
              end
              object DBGrid6: TDBGrid
                Left = 1
                Top = 14
                Width = 345
                Height = 55
                Margins.Left = 10
                Margins.Top = 10
                Margins.Right = 10
                Margins.Bottom = 10
                Align = alClient
                DataSource = dsPagamentosTituloBeneficiario
                TabOrder = 0
                TitleFont.Charset = DEFAULT_CHARSET
                TitleFont.Color = clWindowText
                TitleFont.Height = -11
                TitleFont.Name = 'Tahoma'
                TitleFont.Style = []
              end
            end
            object Panel26: TPanel
              AlignWithMargins = True
              Left = 24
              Top = 155
              Width = 347
              Height = 70
              Margins.Left = 24
              Margins.Right = 24
              Align = alTop
              TabOrder = 4
              object Label70: TLabel
                Left = 1
                Top = 1
                Width = 345
                Height = 13
                Align = alTop
                Alignment = taCenter
                AutoSize = False
                Caption = 'TAGS'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitLeft = 32
                ExplicitTop = 36
                ExplicitWidth = 331
              end
              object DBGrid7: TDBGrid
                Left = 1
                Top = 14
                Width = 345
                Height = 55
                Margins.Left = 10
                Margins.Top = 10
                Margins.Right = 10
                Margins.Bottom = 10
                Align = alClient
                DataSource = dsPagamentosTituloTAG
                TabOrder = 0
                TitleFont.Charset = DEFAULT_CHARSET
                TitleFont.Color = clWindowText
                TitleFont.Height = -11
                TitleFont.Name = 'Tahoma'
                TitleFont.Style = []
              end
            end
          end
        end
        object TabSheet6: TTabSheet
          Caption = 'Transfer'#234'ncia banc'#225'ria'
          ImageIndex = 1
          object Panel28: TPanel
            Left = 0
            Top = 0
            Width = 377
            Height = 595
            Align = alLeft
            BevelOuter = bvNone
            TabOrder = 0
            object GroupBox6: TGroupBox
              AlignWithMargins = True
              Left = 20
              Top = 3
              Width = 354
              Height = 589
              Margins.Left = 20
              Align = alClient
              Caption = 'Dados'
              TabOrder = 0
              object ScrollBox2: TScrollBox
                AlignWithMargins = True
                Left = 5
                Top = 18
                Width = 344
                Height = 535
                Align = alClient
                BevelInner = bvNone
                BevelOuter = bvNone
                BorderStyle = bsNone
                ParentBackground = True
                TabOrder = 0
                object Label72: TLabel
                  Left = 13
                  Top = 113
                  Width = 128
                  Height = 13
                  Caption = 'Forma de Pagamento*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label73: TLabel
                  Left = 13
                  Top = 155
                  Width = 118
                  Height = 13
                  Caption = 'Descri'#231#227'o do Pagamento'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label74: TLabel
                  Left = 13
                  Top = 19
                  Width = 133
                  Height = 13
                  Caption = 'CPF / CNPJ do Pagador*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label76: TLabel
                  Left = 13
                  Top = 205
                  Width = 96
                  Height = 13
                  Caption = 'Data do Vencimento'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label77: TLabel
                  Left = 13
                  Top = 251
                  Width = 132
                  Height = 13
                  Caption = 'Valor da transfer'#234'ncia*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label78: TLabel
                  Left = 167
                  Top = 19
                  Width = 84
                  Height = 13
                  Caption = 'Account Hash*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label79: TLabel
                  Left = 167
                  Top = 205
                  Width = 95
                  Height = 13
                  Caption = 'Data do Pagamento'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label80: TLabel
                  Left = 167
                  Top = 251
                  Width = 87
                  Height = 13
                  Caption = 'Valor do Desconto'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label81: TLabel
                  Left = 13
                  Top = 296
                  Width = 73
                  Height = 13
                  Caption = 'Valor dos Juros'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label82: TLabel
                  Left = 167
                  Top = 341
                  Width = 64
                  Height = 13
                  Caption = 'Valor Nominal'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label83: TLabel
                  Left = 14
                  Top = 390
                  Width = 157
                  Height = 13
                  Caption = 'C'#243'digo da c'#226'mara centralizadora'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label84: TLabel
                  Left = 13
                  Top = 569
                  Width = 172
                  Height = 13
                  Caption = 'Per'#237'odo ou Dia de Vencimento (CEF)'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label86: TLabel
                  Left = 14
                  Top = 617
                  Width = 129
                  Height = 13
                  Caption = 'Tipo de compromisso (CEF)'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label87: TLabel
                  Left = 14
                  Top = 668
                  Width = 157
                  Height = 13
                  Caption = 'Par'#226'metro de Transmiss'#227'o (CEF)'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label88: TLabel
                  Left = 13
                  Top = 65
                  Width = 119
                  Height = 13
                  Caption = 'Identificador Local (TAG)'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label109: TLabel
                  Left = 167
                  Top = 296
                  Width = 97
                  Height = 13
                  Caption = 'Valor do Abatimento'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label110: TLabel
                  Left = 14
                  Top = 341
                  Width = 68
                  Height = 13
                  Caption = 'Valor da Multa'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label111: TLabel
                  Left = 13
                  Top = 437
                  Width = 97
                  Height = 13
                  Caption = 'C'#243'digo da Instru'#231#227'o'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label112: TLabel
                  Left = 14
                  Top = 480
                  Width = 156
                  Height = 13
                  Caption = 'C'#243'digo Finalidade Complementar'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label113: TLabel
                  Left = 13
                  Top = 524
                  Width = 146
                  Height = 13
                  Caption = 'Indicador Forma Parcelamento'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object edtPagamentosTransferenciaDescricaoPgto: TEdit
                  Left = 13
                  Top = 174
                  Width = 290
                  Height = 21
                  TabOrder = 4
                  Text = 'Teste transfer'#234'ncia'
                end
                object edtPagamentosTransferenciaCNPJPagador: TEdit
                  Left = 11
                  Top = 38
                  Width = 150
                  Height = 21
                  TabOrder = 0
                  Text = '81797239000136'
                end
                object cboPagamentosTransferenciaFormaPgto: TComboBox
                  Left = 13
                  Top = 128
                  Width = 290
                  Height = 21
                  ItemIndex = 1
                  TabOrder = 3
                  Text = '03: DOC'
                  Items.Strings = (
                    '01: Conta Corrente'
                    '03: DOC'
                    '05: Poupan'#231'a'
                    '11: Tributos com c'#243'digo de barras'
                    '13: Pagamentos de concession'#225'rias'
                    '16: Tributo DARF Normal'
                    '17: Tributo GPS'
                    '18: Tributo DARF Simples'
                    '19: IPTU/ISS/OUTROS TRIBUTOS MUNICIPAIS'
                    '21: Tributo DARJ'
                    '22: Tributo GARE SP ICMS'
                    '23: Tributo GARE SP DR'
                    '24: Tributo GARE SP ITCMD'
                    '25: IPVA'
                    '26: Licenciamento'
                    '27: DPVAT'
                    '30: T'#237'tulos de cobran'#231'a do pr'#243'prio banco'
                    '31: T'#237'tulos de cobran'#231'a de outros bancos'
                    '47 (beta)'#9'PIX QRCODE'
                    '41: TED Outra Titularidade'
                    '43: TED Mesma Titularidade'
                    '45: PIX (beta)')
                end
                object edtPagamentosTransferenciaAccountHash: TEdit
                  Left = 167
                  Top = 38
                  Width = 136
                  Height = 21
                  TabOrder = 1
                  Text = 'jSz-Hm9Evi'
                end
                object edtPagamentosTransferenciaVencimento: TDateTimePicker
                  Left = 14
                  Top = 224
                  Width = 127
                  Height = 21
                  Date = 45391.000000000000000000
                  Time = 0.899291365742101300
                  TabOrder = 5
                end
                object edtPagamentosTransferenciaPagamento: TDateTimePicker
                  Left = 167
                  Top = 224
                  Width = 136
                  Height = 21
                  Date = 45384.000000000000000000
                  Time = 0.899291365742101300
                  TabOrder = 6
                end
                object edtPagamentosTransferenciaValorTransferencia: TEdit
                  Left = 11
                  Top = 270
                  Width = 150
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 7
                  Text = '20'
                end
                object edtPagamentosTransferenciaValorDesconto: TEdit
                  Left = 167
                  Top = 270
                  Width = 136
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 8
                  Text = '0'
                end
                object edtPagamentosTransferenciaValorJuros: TEdit
                  Left = 13
                  Top = 315
                  Width = 150
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 9
                  Text = '0'
                end
                object edtPagamentosTransferenciaValorNominal: TEdit
                  Left = 167
                  Top = 360
                  Width = 136
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 12
                  Text = '20'
                end
                object edtPagamentosTransferenciaCodigoInstrucao: TEdit
                  Left = 13
                  Top = 454
                  Width = 290
                  Height = 21
                  TabOrder = 14
                end
                object edtPagamentosTransferenciaPeriodoDiaVenc: TEdit
                  Left = 13
                  Top = 586
                  Width = 290
                  Height = 21
                  TabOrder = 17
                end
                object cboPagamentosTransferenciaTipoCompromisso: TComboBox
                  Left = 14
                  Top = 636
                  Width = 291
                  Height = 21
                  TabOrder = 18
                  Items.Strings = (
                    '01: Pagamento a Fornecedor'
                    '02: Pagamento de Sal'#225'rios'
                    '03: Autopagamento'
                    '06: Sal'#225'rio Amplia'#231#227'o de Base'
                    '11: D'#233'bito em Conta')
                end
                object edtPagamentosTransferenciaParametroTransmissao: TEdit
                  Left = 14
                  Top = 687
                  Width = 290
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 19
                end
                object GroupBox7: TGroupBox
                  Left = 14
                  Top = 731
                  Width = 290
                  Height = 700
                  Caption = 'Benefici'#225'rio'
                  TabOrder = 20
                  object Label89: TLabel
                    Left = 13
                    Top = 22
                    Width = 39
                    Height = 13
                    Caption = 'Nome*'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                  end
                  object Label90: TLabel
                    Left = 13
                    Top = 70
                    Width = 66
                    Height = 13
                    Caption = 'CPF / CNPJ*'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                  end
                  object Label91: TLabel
                    Left = 13
                    Top = 117
                    Width = 205
                    Height = 13
                    Caption = 'C'#243'digo do banco (Lista incompleta)*'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                  end
                  object Label92: TLabel
                    Left = 13
                    Top = 165
                    Width = 52
                    Height = 13
                    Caption = 'Ag'#234'ncia*'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                  end
                  object Label93: TLabel
                    Left = 153
                    Top = 165
                    Width = 27
                    Height = 13
                    Caption = 'D'#237'gito'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label94: TLabel
                    Left = 13
                    Top = 256
                    Width = 40
                    Height = 13
                    Caption = 'Conta*'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                  end
                  object Label95: TLabel
                    Left = 153
                    Top = 256
                    Width = 27
                    Height = 13
                    Caption = 'D'#237'gito'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label96: TLabel
                    Left = 13
                    Top = 400
                    Width = 19
                    Height = 13
                    Caption = 'Rua'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label98: TLabel
                    Left = 203
                    Top = 400
                    Width = 37
                    Height = 13
                    Caption = 'N'#250'mero'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label99: TLabel
                    Left = 13
                    Top = 446
                    Width = 65
                    Height = 13
                    Caption = 'Complemento'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label100: TLabel
                    Left = 13
                    Top = 494
                    Width = 28
                    Height = 13
                    Caption = 'Bairro'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label102: TLabel
                    Left = 13
                    Top = 542
                    Width = 33
                    Height = 13
                    Caption = 'Cidade'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label103: TLabel
                    Left = 13
                    Top = 591
                    Width = 13
                    Height = 13
                    Caption = 'UF'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label104: TLabel
                    Left = 13
                    Top = 638
                    Width = 19
                    Height = 13
                    Caption = 'CEP'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label85: TLabel
                    Left = 13
                    Top = 210
                    Width = 195
                    Height = 13
                    Caption = 'Opera'#231#227'o da conta do benefici'#225'rio (CEF)'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label97: TLabel
                    Left = 13
                    Top = 306
                    Width = 138
                    Height = 13
                    Caption = 'Tipo da conta do benefici'#225'rio'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label114: TLabel
                    Left = 13
                    Top = 353
                    Width = 197
                    Height = 13
                    Caption = 'Op'#231#245'es de transfer'#234'ncia (SICOOB / CEF)'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object edtPagamentosTransferenciaBeneficiarioNome: TEdit
                    Left = 13
                    Top = 41
                    Width = 262
                    Height = 21
                    TabOrder = 0
                    Text = 'Nome do Cliente'
                  end
                  object edtPagamentosTransferenciaBeneficiarioCPFCNPJ: TEdit
                    Left = 13
                    Top = 89
                    Width = 262
                    Height = 21
                    TabOrder = 1
                    Text = '32120303053'
                  end
                  object cboPagamentosTransferenciaBeneficiarioCodBanco: TComboBox
                    Left = 13
                    Top = 136
                    Width = 262
                    Height = 21
                    ItemIndex = 9
                    TabOrder = 2
                    Text = '341: Banco Ita'#250
                    Items.Strings = (
                      '001: Banco do Brasil'
                      '004: Banco do Nordeste do Brasil'
                      '033: Banco Santander'
                      '041: Banco Banrisul'
                      '104: Caixa Econ'#244'nima Federal'
                      '136: Banco Unicred'
                      '237: Banco Bradesco'
                      '260: Nubank'
                      '318: Banco BMG'
                      '341: Banco Ita'#250
                      '422: Banco Safra'
                      '745: Banco Citibank'
                      '748: Banco Sicredi'
                      '756: Banco Sicoob')
                  end
                  object edtPagamentosTransferenciaBeneficiarioAgencia: TEdit
                    Left = 17
                    Top = 184
                    Width = 130
                    Height = 21
                    TabOrder = 3
                    Text = '0123'
                  end
                  object edtPagamentosTransferenciaBeneficiarioAgenciaDigito: TEdit
                    Left = 153
                    Top = 184
                    Width = 124
                    Height = 21
                    TabOrder = 4
                  end
                  object edtPagamentosTransferenciaBeneficiarioConta: TEdit
                    Left = 13
                    Top = 275
                    Width = 130
                    Height = 21
                    TabOrder = 6
                    Text = '01234'
                  end
                  object edtPagamentosTransferenciaBeneficiarioContaDigito: TEdit
                    Left = 153
                    Top = 275
                    Width = 124
                    Height = 21
                    TabOrder = 7
                    Text = '9'
                  end
                  object edtPagamentosTransferenciaBeneficiarioRua: TEdit
                    Left = 13
                    Top = 419
                    Width = 180
                    Height = 21
                    TabOrder = 10
                  end
                  object edtPagamentosTransferenciaBeneficiarioRuaNumero: TEdit
                    Left = 203
                    Top = 419
                    Width = 72
                    Height = 21
                    TabOrder = 11
                  end
                  object edtPagamentosTransferenciaBeneficiarioComplemento: TEdit
                    Left = 13
                    Top = 465
                    Width = 262
                    Height = 21
                    TabOrder = 12
                  end
                  object edtPagamentosTransferenciaBeneficiarioBairro: TEdit
                    Left = 13
                    Top = 513
                    Width = 262
                    Height = 21
                    TabOrder = 13
                  end
                  object edtPagamentosTransferenciaBeneficiarioCidade: TEdit
                    Left = 13
                    Top = 561
                    Width = 262
                    Height = 21
                    TabOrder = 14
                  end
                  object edtPagamentosTransferenciaBeneficiarioUF: TEdit
                    Left = 13
                    Top = 609
                    Width = 262
                    Height = 21
                    TabOrder = 15
                  end
                  object edtPagamentosTransferenciaBeneficiarioCEP: TEdit
                    Left = 13
                    Top = 657
                    Width = 262
                    Height = 21
                    TabOrder = 16
                  end
                  object edtPagamentosTransferenciaBeneficiarioOperacaoContaBenef: TEdit
                    Left = 13
                    Top = 229
                    Width = 264
                    Height = 21
                    TabOrder = 5
                  end
                  object cboPagamentosTransferenciaBeneficiarioCodTipoContaBenef: TComboBox
                    Left = 13
                    Top = 325
                    Width = 262
                    Height = 21
                    TabOrder = 8
                    Items.Strings = (
                      '00: Sem Conta'
                      '01: Conta Corrente'
                      '02: Poupan'#231'a'
                      '99: Outros')
                  end
                  object cboPagamentosTransferenciaBeneficiarioCodOpTransf: TComboBox
                    Left = 13
                    Top = 372
                    Width = 262
                    Height = 21
                    TabOrder = 9
                    Items.Strings = (
                      '01: Cr'#233'dito em Conta'
                      '02: Pagamento de Aluguel/Condom'#237'nio'
                      '03: Pagamento de Duplicata/T'#237'tulos'
                      '04: Pagamento de Dividendos'
                      '05: Pagamento de Mensalidade Escolar'
                      '06: Pagamento de Sal'#225'rios'
                      '07: Pagamento a Fornecedores'
                      '08: Opera'#231#245'es de C'#226'mbios/Fundos/Bolsa de Valores'
                      '09: Repasse de Arrecada'#231#227'o/Pagamento de Tributos'
                      '10: Transfer'#234'ncia Internacional em Real'
                      '11: DOC para Poupan'#231'a'
                      '12: DOC para Dep'#243'sito Judicial'
                      '13: Outros'
                      '16: Pagamento de bolsa aux'#237'lio'
                      '17: Remunera'#231#227'o '#224' cooperado'
                      '18: Pagamento de honor'#225'rios'
                      '19: Pagamento de prebenda (Remunera'#231#227'o a padres e sacerdotes)')
                  end
                end
                object edtPagamentosTransferenciaTAG: TEdit
                  Left = 13
                  Top = 84
                  Width = 290
                  Height = 21
                  TabOrder = 2
                  Text = '99999'
                end
                object edtPagamentosTransferenciaValorAbatimento: TEdit
                  Left = 167
                  Top = 315
                  Width = 136
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 10
                  Text = '0'
                end
                object edtPagamentosTransferenciaValorMulta: TEdit
                  Left = 14
                  Top = 360
                  Width = 147
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 11
                  Text = '0'
                end
                object cboPagamentosTransferenciaCodCamara: TComboBox
                  Left = 14
                  Top = 410
                  Width = 291
                  Height = 21
                  TabOrder = 13
                  Items.Strings = (
                    '0: Cr'#233'dito em Conta'
                    '1: Finalidade TED'
                    '2: Finalidade DOC e OP'
                    '3: TED STR'
                    '4: Boleted/ISPB'
                    '5: TED (STR/CIP) ISPB')
                end
                object cboPagamentosTransferenciaCodFinalidadeComplementar: TComboBox
                  Left = 14
                  Top = 497
                  Width = 291
                  Height = 21
                  TabOrder = 15
                  Items.Strings = (
                    'CC'
                    'PP')
                end
                object cboPagamentosTransferenciaCodIndicadorFormaPag: TComboBox
                  Left = 13
                  Top = 541
                  Width = 291
                  Height = 21
                  TabOrder = 16
                  Items.Strings = (
                    '1: Data Fixa'
                    '2: Periodicamente'
                    '3: Dia '#218'til')
                end
              end
              object btnCriarPagamentoTransferencia: TButton
                AlignWithMargins = True
                Left = 22
                Top = 559
                Width = 310
                Height = 25
                Margins.Left = 20
                Margins.Right = 20
                Align = alBottom
                Caption = 'Cadastrar'
                TabOrder = 1
                OnClick = btnCriarPagamentoTransferenciaClick
              end
            end
          end
          object Panel29: TPanel
            Left = 377
            Top = 0
            Width = 395
            Height = 595
            Align = alClient
            BevelOuter = bvNone
            TabOrder = 1
            object Panel30: TPanel
              AlignWithMargins = True
              Left = 24
              Top = 250
              Width = 347
              Height = 342
              Margins.Left = 24
              Margins.Right = 24
              Align = alClient
              TabOrder = 0
              object MemoResultPagamentoTransferencia: TMemo
                Left = 1
                Top = 1
                Width = 345
                Height = 340
                Align = alClient
                TabOrder = 0
              end
            end
            object Panel31: TPanel
              AlignWithMargins = True
              Left = 24
              Top = 3
              Width = 347
              Height = 70
              Margins.Left = 24
              Margins.Right = 24
              Align = alTop
              TabOrder = 1
              object Label105: TLabel
                Left = 1
                Top = 1
                Width = 345
                Height = 13
                Align = alTop
                Alignment = taCenter
                AutoSize = False
                Caption = 'Pagamento'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitLeft = 32
                ExplicitTop = 36
                ExplicitWidth = 331
              end
              object DBGrid9: TDBGrid
                Left = 1
                Top = 14
                Width = 345
                Height = 55
                Align = alClient
                DataSource = dsPagamentosTransferenciaPagamento
                TabOrder = 0
                TitleFont.Charset = DEFAULT_CHARSET
                TitleFont.Color = clWindowText
                TitleFont.Height = -11
                TitleFont.Name = 'Tahoma'
                TitleFont.Style = []
              end
            end
            object Panel32: TPanel
              Left = 0
              Top = 228
              Width = 395
              Height = 19
              Align = alTop
              BevelOuter = bvNone
              TabOrder = 2
              DesignSize = (
                395
                19)
              object Label106: TLabel
                Left = 24
                Top = 3
                Width = 355
                Height = 13
                Alignment = taCenter
                Anchors = [akLeft, akTop, akRight]
                AutoSize = False
                Caption = 'Json Result'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitWidth = 331
              end
            end
            object Panel33: TPanel
              AlignWithMargins = True
              Left = 24
              Top = 79
              Width = 347
              Height = 70
              Margins.Left = 24
              Margins.Right = 24
              Align = alTop
              TabOrder = 3
              object Label107: TLabel
                Left = 1
                Top = 1
                Width = 345
                Height = 13
                Align = alTop
                Alignment = taCenter
                AutoSize = False
                Caption = 'Benefici'#225'rio'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitLeft = 32
                ExplicitTop = 36
                ExplicitWidth = 331
              end
              object DBGrid10: TDBGrid
                Left = 1
                Top = 14
                Width = 345
                Height = 55
                Margins.Left = 10
                Margins.Top = 10
                Margins.Right = 10
                Margins.Bottom = 10
                Align = alClient
                DataSource = dsPagamentosTransferenciaBeneficiario
                TabOrder = 0
                TitleFont.Charset = DEFAULT_CHARSET
                TitleFont.Color = clWindowText
                TitleFont.Height = -11
                TitleFont.Name = 'Tahoma'
                TitleFont.Style = []
              end
            end
            object Panel34: TPanel
              AlignWithMargins = True
              Left = 24
              Top = 155
              Width = 347
              Height = 70
              Margins.Left = 24
              Margins.Right = 24
              Align = alTop
              TabOrder = 4
              object Label108: TLabel
                Left = 1
                Top = 1
                Width = 345
                Height = 13
                Align = alTop
                Alignment = taCenter
                AutoSize = False
                Caption = 'TAGS'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitLeft = 32
                ExplicitTop = 36
                ExplicitWidth = 331
              end
              object DBGrid11: TDBGrid
                Left = 1
                Top = 14
                Width = 345
                Height = 55
                Margins.Left = 10
                Margins.Top = 10
                Margins.Right = 10
                Margins.Bottom = 10
                Align = alClient
                DataSource = dsPagamentosTransferenciaTAG
                TabOrder = 0
                TitleFont.Charset = DEFAULT_CHARSET
                TitleFont.Color = clWindowText
                TitleFont.Height = -11
                TitleFont.Name = 'Tahoma'
                TitleFont.Style = []
              end
            end
          end
        end
        object TabSheet7: TTabSheet
          Caption = 'Sal'#225'rios'
          ImageIndex = 2
          object Panel35: TPanel
            Left = 0
            Top = 0
            Width = 377
            Height = 595
            Align = alLeft
            BevelOuter = bvNone
            TabOrder = 0
            object GroupBox8: TGroupBox
              AlignWithMargins = True
              Left = 20
              Top = 3
              Width = 354
              Height = 589
              Margins.Left = 20
              Align = alClient
              Caption = 'Dados'
              TabOrder = 0
              object ScrollBox3: TScrollBox
                AlignWithMargins = True
                Left = 5
                Top = 18
                Width = 344
                Height = 535
                Align = alClient
                BevelInner = bvNone
                BevelOuter = bvNone
                BorderStyle = bsNone
                ParentBackground = True
                TabOrder = 0
                object Label75: TLabel
                  Left = 13
                  Top = 113
                  Width = 128
                  Height = 13
                  Caption = 'Forma de Pagamento*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label115: TLabel
                  Left = 13
                  Top = 155
                  Width = 118
                  Height = 13
                  Caption = 'Descri'#231#227'o do Pagamento'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label116: TLabel
                  Left = 13
                  Top = 19
                  Width = 133
                  Height = 13
                  Caption = 'CPF / CNPJ do Pagador*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label117: TLabel
                  Left = 13
                  Top = 205
                  Width = 121
                  Height = 13
                  Caption = 'Data do Vencimento*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label118: TLabel
                  Left = 13
                  Top = 251
                  Width = 121
                  Height = 13
                  Caption = 'Valor do pagamento*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label119: TLabel
                  Left = 167
                  Top = 19
                  Width = 84
                  Height = 13
                  Caption = 'Account Hash*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label120: TLabel
                  Left = 167
                  Top = 205
                  Width = 119
                  Height = 13
                  Caption = 'Data do Pagamento*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label121: TLabel
                  Left = 167
                  Top = 251
                  Width = 87
                  Height = 13
                  Caption = 'Valor do Desconto'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label122: TLabel
                  Left = 13
                  Top = 296
                  Width = 73
                  Height = 13
                  Caption = 'Valor dos Juros'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label123: TLabel
                  Left = 167
                  Top = 341
                  Width = 64
                  Height = 13
                  Caption = 'Valor Nominal'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label124: TLabel
                  Left = 14
                  Top = 390
                  Width = 157
                  Height = 13
                  Caption = 'C'#243'digo da c'#226'mara centralizadora'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label125: TLabel
                  Left = 13
                  Top = 569
                  Width = 172
                  Height = 13
                  Caption = 'Per'#237'odo ou Dia de Vencimento (CEF)'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label126: TLabel
                  Left = 14
                  Top = 617
                  Width = 129
                  Height = 13
                  Caption = 'Tipo de compromisso (CEF)'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label127: TLabel
                  Left = 14
                  Top = 668
                  Width = 157
                  Height = 13
                  Caption = 'Par'#226'metro de Transmiss'#227'o (CEF)'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label128: TLabel
                  Left = 13
                  Top = 65
                  Width = 119
                  Height = 13
                  Caption = 'Identificador Local (TAG)'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label129: TLabel
                  Left = 167
                  Top = 296
                  Width = 97
                  Height = 13
                  Caption = 'Valor do Abatimento'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label130: TLabel
                  Left = 14
                  Top = 341
                  Width = 68
                  Height = 13
                  Caption = 'Valor da Multa'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label131: TLabel
                  Left = 13
                  Top = 437
                  Width = 97
                  Height = 13
                  Caption = 'C'#243'digo da Instru'#231#227'o'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label132: TLabel
                  Left = 14
                  Top = 480
                  Width = 156
                  Height = 13
                  Caption = 'C'#243'digo Finalidade Complementar'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label133: TLabel
                  Left = 13
                  Top = 524
                  Width = 146
                  Height = 13
                  Caption = 'Indicador Forma Parcelamento'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label150: TLabel
                  Left = 14
                  Top = 712
                  Width = 197
                  Height = 13
                  Caption = 'Op'#231#245'es de transfer'#234'ncia (SICOOB / CEF)'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object edtPagamentosSalarioDescricaoPgto: TEdit
                  Left = 13
                  Top = 174
                  Width = 290
                  Height = 21
                  TabOrder = 4
                  Text = 'Teste transfer'#234'ncia'
                end
                object edtPagamentosSalarioCNPJPagador: TEdit
                  Left = 11
                  Top = 38
                  Width = 150
                  Height = 21
                  TabOrder = 0
                  Text = '81797239000136'
                end
                object cboPagamentosSalarioFormaPgto: TComboBox
                  Left = 13
                  Top = 128
                  Width = 290
                  Height = 21
                  ItemIndex = 1
                  TabOrder = 3
                  Text = '03: DOC'
                  Items.Strings = (
                    '01: Conta Corrente'
                    '03: DOC'
                    '05: Poupan'#231'a'
                    '11: Tributos com c'#243'digo de barras'
                    '13: Pagamentos de concession'#225'rias'
                    '16: Tributo DARF Normal'
                    '17: Tributo GPS'
                    '18: Tributo DARF Simples'
                    '19: IPTU/ISS/OUTROS TRIBUTOS MUNICIPAIS'
                    '21: Tributo DARJ'
                    '22: Tributo GARE SP ICMS'
                    '23: Tributo GARE SP DR'
                    '24: Tributo GARE SP ITCMD'
                    '25: IPVA'
                    '26: Licenciamento'
                    '27: DPVAT'
                    '30: T'#237'tulos de cobran'#231'a do pr'#243'prio banco'
                    '31: T'#237'tulos de cobran'#231'a de outros bancos'
                    '47 (beta)'#9'PIX QRCODE'
                    '41: TED Outra Titularidade'
                    '43: TED Mesma Titularidade'
                    '45: PIX (beta)')
                end
                object edtPagamentosSalarioAccountHash: TEdit
                  Left = 167
                  Top = 38
                  Width = 136
                  Height = 21
                  TabOrder = 1
                  Text = 'jSz-Hm9Evi'
                end
                object edtPagamentosSalarioVencimento: TDateTimePicker
                  Left = 14
                  Top = 224
                  Width = 127
                  Height = 21
                  Date = 45391.000000000000000000
                  Time = 0.899291365742101300
                  TabOrder = 5
                end
                object edtPagamentosSalarioPagamento: TDateTimePicker
                  Left = 167
                  Top = 224
                  Width = 136
                  Height = 21
                  Date = 45384.000000000000000000
                  Time = 0.899291365742101300
                  TabOrder = 6
                end
                object edtPagamentosSalarioValorTransferencia: TEdit
                  Left = 11
                  Top = 270
                  Width = 150
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 7
                  Text = '20'
                end
                object edtPagamentosSalarioValorDesconto: TEdit
                  Left = 167
                  Top = 270
                  Width = 136
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 8
                  Text = '0'
                end
                object edtPagamentosSalarioValorJuros: TEdit
                  Left = 13
                  Top = 315
                  Width = 150
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 9
                  Text = '0'
                end
                object edtPagamentosSalarioValorNominal: TEdit
                  Left = 167
                  Top = 360
                  Width = 136
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 12
                  Text = '20'
                end
                object edtPagamentosSalarioCodigoInstrucao: TEdit
                  Left = 13
                  Top = 454
                  Width = 290
                  Height = 21
                  TabOrder = 14
                end
                object edtPagamentosSalarioPeriodoDiaVenc: TEdit
                  Left = 13
                  Top = 586
                  Width = 290
                  Height = 21
                  TabOrder = 17
                end
                object cboPagamentosSalarioTipoCompromisso: TComboBox
                  Left = 14
                  Top = 636
                  Width = 291
                  Height = 21
                  TabOrder = 18
                  Items.Strings = (
                    '01: Pagamento a Fornecedor'
                    '02: Pagamento de Sal'#225'rios'
                    '03: Autopagamento'
                    '06: Sal'#225'rio Amplia'#231#227'o de Base'
                    '11: D'#233'bito em Conta')
                end
                object edtPagamentosSalarioParametroTransmissao: TEdit
                  Left = 14
                  Top = 687
                  Width = 290
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 19
                end
                object GroupBox9: TGroupBox
                  Left = 14
                  Top = 771
                  Width = 290
                  Height = 658
                  Caption = 'Benefici'#225'rio'
                  TabOrder = 20
                  object Label134: TLabel
                    Left = 13
                    Top = 22
                    Width = 39
                    Height = 13
                    Caption = 'Nome*'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                  end
                  object Label135: TLabel
                    Left = 13
                    Top = 70
                    Width = 66
                    Height = 13
                    Caption = 'CPF / CNPJ*'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                  end
                  object Label136: TLabel
                    Left = 13
                    Top = 117
                    Width = 205
                    Height = 13
                    Caption = 'C'#243'digo do banco (Lista incompleta)*'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                  end
                  object Label137: TLabel
                    Left = 13
                    Top = 165
                    Width = 52
                    Height = 13
                    Caption = 'Ag'#234'ncia*'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                  end
                  object Label138: TLabel
                    Left = 153
                    Top = 165
                    Width = 27
                    Height = 13
                    Caption = 'D'#237'gito'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label139: TLabel
                    Left = 13
                    Top = 256
                    Width = 40
                    Height = 13
                    Caption = 'Conta*'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                  end
                  object Label140: TLabel
                    Left = 153
                    Top = 256
                    Width = 27
                    Height = 13
                    Caption = 'D'#237'gito'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label141: TLabel
                    Left = 13
                    Top = 357
                    Width = 19
                    Height = 13
                    Caption = 'Rua'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label142: TLabel
                    Left = 203
                    Top = 357
                    Width = 37
                    Height = 13
                    Caption = 'N'#250'mero'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label143: TLabel
                    Left = 13
                    Top = 403
                    Width = 65
                    Height = 13
                    Caption = 'Complemento'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label144: TLabel
                    Left = 13
                    Top = 451
                    Width = 28
                    Height = 13
                    Caption = 'Bairro'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label145: TLabel
                    Left = 13
                    Top = 499
                    Width = 33
                    Height = 13
                    Caption = 'Cidade'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label146: TLabel
                    Left = 13
                    Top = 548
                    Width = 13
                    Height = 13
                    Caption = 'UF'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label147: TLabel
                    Left = 13
                    Top = 595
                    Width = 19
                    Height = 13
                    Caption = 'CEP'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label148: TLabel
                    Left = 13
                    Top = 210
                    Width = 195
                    Height = 13
                    Caption = 'Opera'#231#227'o da conta do benefici'#225'rio (CEF)'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label149: TLabel
                    Left = 13
                    Top = 306
                    Width = 138
                    Height = 13
                    Caption = 'Tipo da conta do benefici'#225'rio'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object edtPagamentosSalarioBeneficiarioNome: TEdit
                    Left = 13
                    Top = 41
                    Width = 262
                    Height = 21
                    TabOrder = 0
                    Text = 'Nome do Cliente'
                  end
                  object edtPagamentosSalarioBeneficiarioCPFCNPJ: TEdit
                    Left = 13
                    Top = 89
                    Width = 262
                    Height = 21
                    TabOrder = 1
                    Text = '32120303053'
                  end
                  object cboPagamentosSalarioBeneficiarioCodBanco: TComboBox
                    Left = 13
                    Top = 136
                    Width = 262
                    Height = 21
                    ItemIndex = 9
                    TabOrder = 2
                    Text = '341: Banco Ita'#250
                    Items.Strings = (
                      '001: Banco do Brasil'
                      '004: Banco do Nordeste do Brasil'
                      '033: Banco Santander'
                      '041: Banco Banrisul'
                      '104: Caixa Econ'#244'nima Federal'
                      '136: Banco Unicred'
                      '237: Banco Bradesco'
                      '260: Nubank'
                      '318: Banco BMG'
                      '341: Banco Ita'#250
                      '422: Banco Safra'
                      '745: Banco Citibank'
                      '748: Banco Sicredi'
                      '756: Banco Sicoob')
                  end
                  object edtPagamentosSalarioBeneficiarioAgencia: TEdit
                    Left = 17
                    Top = 184
                    Width = 130
                    Height = 21
                    TabOrder = 3
                    Text = '0123'
                  end
                  object edtPagamentosSalarioBeneficiarioAgenciaDigito: TEdit
                    Left = 153
                    Top = 184
                    Width = 124
                    Height = 21
                    TabOrder = 4
                  end
                  object edtPagamentosSalarioBeneficiarioConta: TEdit
                    Left = 13
                    Top = 275
                    Width = 130
                    Height = 21
                    TabOrder = 6
                    Text = '01234'
                  end
                  object edtPagamentosSalarioBeneficiarioContaDigito: TEdit
                    Left = 153
                    Top = 275
                    Width = 124
                    Height = 21
                    TabOrder = 7
                    Text = '9'
                  end
                  object edtPagamentosSalarioBeneficiarioRua: TEdit
                    Left = 13
                    Top = 376
                    Width = 180
                    Height = 21
                    TabOrder = 9
                  end
                  object edtPagamentosSalarioBeneficiarioRuaNumero: TEdit
                    Left = 203
                    Top = 376
                    Width = 72
                    Height = 21
                    TabOrder = 10
                  end
                  object edtPagamentosSalarioBeneficiarioComplemento: TEdit
                    Left = 13
                    Top = 422
                    Width = 262
                    Height = 21
                    TabOrder = 11
                  end
                  object edtPagamentosSalarioBeneficiarioBairro: TEdit
                    Left = 13
                    Top = 470
                    Width = 262
                    Height = 21
                    TabOrder = 12
                  end
                  object edtPagamentosSalarioBeneficiarioCidade: TEdit
                    Left = 13
                    Top = 518
                    Width = 262
                    Height = 21
                    TabOrder = 13
                  end
                  object edtPagamentosSalarioBeneficiarioUF: TEdit
                    Left = 13
                    Top = 566
                    Width = 262
                    Height = 21
                    TabOrder = 14
                  end
                  object edtPagamentosSalarioBeneficiarioCEP: TEdit
                    Left = 13
                    Top = 614
                    Width = 262
                    Height = 21
                    TabOrder = 15
                  end
                  object edtPagamentosSalarioBeneficiarioOperacaoContaBenef: TEdit
                    Left = 13
                    Top = 229
                    Width = 264
                    Height = 21
                    TabOrder = 5
                  end
                  object cboPagamentosSalarioBeneficiarioCodTipoContaBenef: TComboBox
                    Left = 13
                    Top = 325
                    Width = 262
                    Height = 21
                    TabOrder = 8
                    Items.Strings = (
                      '00: Sem Conta'
                      '01: Conta Corrente'
                      '02: Poupan'#231'a'
                      '99: Outros')
                  end
                end
                object edtPagamentosSalarioTAG: TEdit
                  Left = 13
                  Top = 84
                  Width = 290
                  Height = 21
                  TabOrder = 2
                  Text = '99999'
                end
                object edtPagamentosSalarioValorAbatimento: TEdit
                  Left = 167
                  Top = 315
                  Width = 136
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 10
                  Text = '0'
                end
                object edtPagamentosSalarioValorMulta: TEdit
                  Left = 14
                  Top = 360
                  Width = 147
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 11
                  Text = '0'
                end
                object cboPagamentosSalarioCodCamara: TComboBox
                  Left = 13
                  Top = 410
                  Width = 291
                  Height = 21
                  TabOrder = 13
                  Items.Strings = (
                    '0: Cr'#233'dito em Conta'
                    '1: Finalidade TED'
                    '2: Finalidade DOC e OP'
                    '3: TED STR'
                    '4: Boleted/ISPB'
                    '5: TED (STR/CIP) ISPB')
                end
                object cboPagamentosSalarioCodFinalidadeComplementar: TComboBox
                  Left = 14
                  Top = 497
                  Width = 291
                  Height = 21
                  TabOrder = 15
                  Items.Strings = (
                    'CC'
                    'PP')
                end
                object cboPagamentosSalarioCodIndicadorFormaPag: TComboBox
                  Left = 13
                  Top = 541
                  Width = 291
                  Height = 21
                  TabOrder = 16
                  Items.Strings = (
                    '1: Data Fixa'
                    '2: Periodicamente'
                    '3: Dia '#218'til')
                end
                object cboPagamentosSalarioBeneficiarioCodOpTransf: TComboBox
                  Left = 14
                  Top = 731
                  Width = 291
                  Height = 21
                  TabOrder = 21
                  Items.Strings = (
                    '01: Cr'#233'dito em Conta'
                    '02: Pagamento de Aluguel/Condom'#237'nio'
                    '03: Pagamento de Duplicata/T'#237'tulos'
                    '04: Pagamento de Dividendos'
                    '05: Pagamento de Mensalidade Escolar'
                    '06: Pagamento de Sal'#225'rios'
                    '07: Pagamento a Fornecedores'
                    '08: Opera'#231#245'es de C'#226'mbios/Fundos/Bolsa de Valores'
                    '09: Repasse de Arrecada'#231#227'o/Pagamento de Tributos'
                    '10: Transfer'#234'ncia Internacional em Real'
                    '11: DOC para Poupan'#231'a'
                    '12: DOC para Dep'#243'sito Judicial'
                    '13: Outros'
                    '16: Pagamento de bolsa aux'#237'lio'
                    '17: Remunera'#231#227'o '#224' cooperado'
                    '18: Pagamento de honor'#225'rios'
                    '19: Pagamento de prebenda (Remunera'#231#227'o a padres e sacerdotes)')
                end
              end
              object btnCriarPagamentoSalario: TButton
                AlignWithMargins = True
                Left = 22
                Top = 559
                Width = 310
                Height = 25
                Margins.Left = 20
                Margins.Right = 20
                Align = alBottom
                Caption = 'Cadastrar'
                TabOrder = 1
                OnClick = btnCriarPagamentoSalarioClick
              end
            end
          end
          object Panel36: TPanel
            Left = 377
            Top = 0
            Width = 395
            Height = 595
            Align = alClient
            BevelOuter = bvNone
            TabOrder = 1
            object Panel37: TPanel
              AlignWithMargins = True
              Left = 24
              Top = 250
              Width = 347
              Height = 342
              Margins.Left = 24
              Margins.Right = 24
              Align = alClient
              TabOrder = 0
              object MemoResultPagamentoSalarios: TMemo
                Left = 1
                Top = 1
                Width = 345
                Height = 340
                Align = alClient
                TabOrder = 0
              end
            end
            object Panel38: TPanel
              AlignWithMargins = True
              Left = 24
              Top = 3
              Width = 347
              Height = 70
              Margins.Left = 24
              Margins.Right = 24
              Align = alTop
              TabOrder = 1
              object Label151: TLabel
                Left = 1
                Top = 1
                Width = 345
                Height = 13
                Align = alTop
                Alignment = taCenter
                AutoSize = False
                Caption = 'Pagamento'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitLeft = 32
                ExplicitTop = 36
                ExplicitWidth = 331
              end
              object DBGrid12: TDBGrid
                Left = 1
                Top = 14
                Width = 345
                Height = 55
                Align = alClient
                DataSource = dsPagamentosSalarioPagamento
                TabOrder = 0
                TitleFont.Charset = DEFAULT_CHARSET
                TitleFont.Color = clWindowText
                TitleFont.Height = -11
                TitleFont.Name = 'Tahoma'
                TitleFont.Style = []
              end
            end
            object Panel39: TPanel
              Left = 0
              Top = 228
              Width = 395
              Height = 19
              Align = alTop
              BevelOuter = bvNone
              TabOrder = 2
              DesignSize = (
                395
                19)
              object Label152: TLabel
                Left = 24
                Top = 3
                Width = 355
                Height = 13
                Alignment = taCenter
                Anchors = [akLeft, akTop, akRight]
                AutoSize = False
                Caption = 'Json Result'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitWidth = 331
              end
            end
            object Panel40: TPanel
              AlignWithMargins = True
              Left = 24
              Top = 79
              Width = 347
              Height = 70
              Margins.Left = 24
              Margins.Right = 24
              Align = alTop
              TabOrder = 3
              object Label153: TLabel
                Left = 1
                Top = 1
                Width = 345
                Height = 13
                Align = alTop
                Alignment = taCenter
                AutoSize = False
                Caption = 'Benefici'#225'rio'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitLeft = 32
                ExplicitTop = 36
                ExplicitWidth = 331
              end
              object DBGrid13: TDBGrid
                Left = 1
                Top = 14
                Width = 345
                Height = 55
                Margins.Left = 10
                Margins.Top = 10
                Margins.Right = 10
                Margins.Bottom = 10
                Align = alClient
                DataSource = dsPagamentosSalarioBeneficiario
                TabOrder = 0
                TitleFont.Charset = DEFAULT_CHARSET
                TitleFont.Color = clWindowText
                TitleFont.Height = -11
                TitleFont.Name = 'Tahoma'
                TitleFont.Style = []
              end
            end
            object Panel41: TPanel
              AlignWithMargins = True
              Left = 24
              Top = 155
              Width = 347
              Height = 70
              Margins.Left = 24
              Margins.Right = 24
              Align = alTop
              TabOrder = 4
              object Label154: TLabel
                Left = 1
                Top = 1
                Width = 345
                Height = 13
                Align = alTop
                Alignment = taCenter
                AutoSize = False
                Caption = 'TAGS'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitLeft = 32
                ExplicitTop = 36
                ExplicitWidth = 331
              end
              object DBGrid14: TDBGrid
                Left = 1
                Top = 14
                Width = 345
                Height = 55
                Margins.Left = 10
                Margins.Top = 10
                Margins.Right = 10
                Margins.Bottom = 10
                Align = alClient
                DataSource = dsPagamentosSalarioTAG
                TabOrder = 0
                TitleFont.Charset = DEFAULT_CHARSET
                TitleFont.Color = clWindowText
                TitleFont.Height = -11
                TitleFont.Name = 'Tahoma'
                TitleFont.Style = []
              end
            end
          end
        end
        object TabSheet8: TTabSheet
          Caption = 'GARE'
          ImageIndex = 3
          object Panel42: TPanel
            Left = 0
            Top = 0
            Width = 377
            Height = 595
            Align = alLeft
            BevelOuter = bvNone
            TabOrder = 0
            object GroupBox10: TGroupBox
              AlignWithMargins = True
              Left = 20
              Top = 3
              Width = 354
              Height = 589
              Margins.Left = 20
              Align = alClient
              Caption = 'Dados'
              TabOrder = 0
              object ScrollBox4: TScrollBox
                AlignWithMargins = True
                Left = 5
                Top = 18
                Width = 344
                Height = 535
                Align = alClient
                BevelInner = bvNone
                BevelOuter = bvNone
                BorderStyle = bsNone
                ParentBackground = True
                TabOrder = 0
                object Label156: TLabel
                  Left = 13
                  Top = 355
                  Width = 118
                  Height = 13
                  Caption = 'Descri'#231#227'o do Pagamento'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label157: TLabel
                  Left = 13
                  Top = 19
                  Width = 133
                  Height = 13
                  Caption = 'CPF / CNPJ do Pagador*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label158: TLabel
                  Left = 13
                  Top = 405
                  Width = 121
                  Height = 13
                  Caption = 'Data do Vencimento*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label159: TLabel
                  Left = 13
                  Top = 451
                  Width = 121
                  Height = 13
                  Caption = 'Valor do pagamento*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label160: TLabel
                  Left = 167
                  Top = 19
                  Width = 84
                  Height = 13
                  Caption = 'Account Hash*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label161: TLabel
                  Left = 167
                  Top = 405
                  Width = 119
                  Height = 13
                  Caption = 'Data do Pagamento*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label163: TLabel
                  Left = 13
                  Top = 496
                  Width = 99
                  Height = 13
                  Caption = 'Valor dos Honor'#225'rios'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label164: TLabel
                  Left = 167
                  Top = 541
                  Width = 64
                  Height = 13
                  Caption = 'Valor Nominal'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label169: TLabel
                  Left = 13
                  Top = 65
                  Width = 119
                  Height = 13
                  Caption = 'Identificador Local (TAG)'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label170: TLabel
                  Left = 167
                  Top = 496
                  Width = 90
                  Height = 13
                  Caption = 'Valor do Acr'#233'scimo'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label171: TLabel
                  Left = 14
                  Top = 541
                  Width = 68
                  Height = 13
                  Caption = 'Valor da Multa'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label155: TLabel
                  Left = 167
                  Top = 451
                  Width = 73
                  Height = 13
                  Caption = 'Valor dos Juros'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label162: TLabel
                  Left = 13
                  Top = 157
                  Width = 171
                  Height = 13
                  Caption = 'Identifica'#231#227'o do Contribuinte*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label165: TLabel
                  Left = 13
                  Top = 202
                  Width = 274
                  Height = 13
                  Caption = 'Inscr. Estadual / C'#243'd. do Munic'#237'pio / Declara'#231#227'o*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label172: TLabel
                  Left = 13
                  Top = 250
                  Width = 286
                  Height = 13
                  Caption = 'C'#243'd. D'#237'vida Ativa / N'#250'mero da Etiqueta do Tributo*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label173: TLabel
                  Left = 12
                  Top = 301
                  Width = 128
                  Height = 13
                  Caption = 'Per'#237'odo de refer'#234'ncia*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label176: TLabel
                  Left = 168
                  Top = 301
                  Width = 113
                  Height = 13
                  Caption = 'N'#250'mero da parcela*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label168: TLabel
                  Left = 12
                  Top = 111
                  Width = 105
                  Height = 13
                  Caption = 'C'#243'digo de pagamento'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object edtPagamentosGAREDescricaoPgto: TEdit
                  Left = 13
                  Top = 374
                  Width = 290
                  Height = 21
                  TabOrder = 9
                  Text = 'Teste transfer'#234'ncia'
                end
                object edtPagamentosGARECNPJPagador: TEdit
                  Left = 11
                  Top = 38
                  Width = 150
                  Height = 21
                  TabOrder = 0
                  Text = '81797239000136'
                end
                object edtPagamentosGAREAccountHash: TEdit
                  Left = 167
                  Top = 38
                  Width = 136
                  Height = 21
                  TabOrder = 1
                  Text = 'jSz-Hm9Evi'
                end
                object edtPagamentosGAREVencimento: TDateTimePicker
                  Left = 14
                  Top = 424
                  Width = 145
                  Height = 21
                  Date = 45391.000000000000000000
                  Time = 0.899291365742101300
                  TabOrder = 10
                end
                object edtPagamentosGAREPagamento: TDateTimePicker
                  Left = 167
                  Top = 424
                  Width = 136
                  Height = 21
                  Date = 45384.000000000000000000
                  Time = 0.899291365742101300
                  TabOrder = 11
                end
                object edtPagamentosGAREValorTransferencia: TEdit
                  Left = 14
                  Top = 470
                  Width = 145
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 12
                  Text = '20'
                end
                object edtPagamentosGAREValorHonorarios: TEdit
                  Left = 14
                  Top = 515
                  Width = 145
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 14
                  Text = '0'
                end
                object edtPagamentosGAREValorNominal: TEdit
                  Left = 167
                  Top = 560
                  Width = 136
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 17
                  Text = '20'
                end
                object edtPagamentosGARETAG: TEdit
                  Left = 13
                  Top = 84
                  Width = 290
                  Height = 21
                  TabOrder = 2
                  Text = '99999'
                end
                object edtPagamentosGAREValorAcrescimo: TEdit
                  Left = 167
                  Top = 515
                  Width = 136
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 15
                  Text = '0'
                end
                object edtPagamentosGAREValorMulta: TEdit
                  Left = 14
                  Top = 560
                  Width = 145
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 16
                  Text = '0'
                end
                object edtPagamentosGAREValorJuros: TEdit
                  Left = 167
                  Top = 470
                  Width = 136
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 13
                  Text = '0'
                end
                object edtPagamentosGAREIdentContribuinte: TEdit
                  Left = 13
                  Top = 176
                  Width = 290
                  Height = 21
                  TabOrder = 4
                  Text = 'Teste contribuinte'
                end
                object edtPagamentosGAREInscrEstadual: TEdit
                  Left = 13
                  Top = 221
                  Width = 290
                  Height = 21
                  TabOrder = 5
                  Text = '123456789'
                end
                object edtPagamentosGARECodDividaAtiva: TEdit
                  Left = 13
                  Top = 269
                  Width = 290
                  Height = 21
                  TabOrder = 6
                  Text = '123456789'
                end
                object edtPagamentosGAREReferencia: TDateTimePicker
                  Left = 15
                  Top = 320
                  Width = 145
                  Height = 21
                  Date = 45391.000000000000000000
                  Time = 0.899291365742101300
                  TabOrder = 7
                end
                object edtPagamentosGAREParcela: TEdit
                  Left = 168
                  Top = 320
                  Width = 136
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 8
                  Text = '1'
                end
                object edtPagamentosGARECodPagamento: TEdit
                  Left = 12
                  Top = 130
                  Width = 290
                  Height = 21
                  TabOrder = 3
                  Text = '666666'
                end
              end
              object btnCriarPagamentoGARE: TButton
                AlignWithMargins = True
                Left = 22
                Top = 559
                Width = 310
                Height = 25
                Margins.Left = 20
                Margins.Right = 20
                Align = alBottom
                Caption = 'Cadastrar'
                TabOrder = 1
                OnClick = btnCriarPagamentoGAREClick
              end
            end
          end
          object Panel43: TPanel
            Left = 377
            Top = 0
            Width = 395
            Height = 595
            Align = alClient
            BevelOuter = bvNone
            TabOrder = 1
            object Panel44: TPanel
              AlignWithMargins = True
              Left = 24
              Top = 174
              Width = 347
              Height = 418
              Margins.Left = 24
              Margins.Right = 24
              Align = alClient
              TabOrder = 0
              object MemoResultPagamentoGARE: TMemo
                Left = 1
                Top = 1
                Width = 345
                Height = 416
                Align = alClient
                TabOrder = 0
              end
            end
            object Panel45: TPanel
              AlignWithMargins = True
              Left = 24
              Top = 3
              Width = 347
              Height = 70
              Margins.Left = 24
              Margins.Right = 24
              Align = alTop
              TabOrder = 1
              object Label166: TLabel
                Left = 1
                Top = 1
                Width = 345
                Height = 13
                Align = alTop
                Alignment = taCenter
                AutoSize = False
                Caption = 'Pagamento'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitLeft = 32
                ExplicitTop = 36
                ExplicitWidth = 331
              end
              object DBGrid15: TDBGrid
                Left = 1
                Top = 14
                Width = 345
                Height = 55
                Align = alClient
                DataSource = dsPagamentosGAREPagamento
                TabOrder = 0
                TitleFont.Charset = DEFAULT_CHARSET
                TitleFont.Color = clWindowText
                TitleFont.Height = -11
                TitleFont.Name = 'Tahoma'
                TitleFont.Style = []
              end
            end
            object Panel46: TPanel
              Left = 0
              Top = 152
              Width = 395
              Height = 19
              Align = alTop
              BevelOuter = bvNone
              TabOrder = 2
              DesignSize = (
                395
                19)
              object Label167: TLabel
                Left = 24
                Top = 3
                Width = 355
                Height = 13
                Alignment = taCenter
                Anchors = [akLeft, akTop, akRight]
                AutoSize = False
                Caption = 'Json Result'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitWidth = 331
              end
            end
            object Panel48: TPanel
              AlignWithMargins = True
              Left = 24
              Top = 79
              Width = 347
              Height = 70
              Margins.Left = 24
              Margins.Right = 24
              Align = alTop
              TabOrder = 3
              object Label174: TLabel
                Left = 1
                Top = 1
                Width = 345
                Height = 13
                Align = alTop
                Alignment = taCenter
                AutoSize = False
                Caption = 'TAGS'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitLeft = 32
                ExplicitTop = 36
                ExplicitWidth = 331
              end
              object DBGrid17: TDBGrid
                Left = 1
                Top = 14
                Width = 345
                Height = 55
                Margins.Left = 10
                Margins.Top = 10
                Margins.Right = 10
                Margins.Bottom = 10
                Align = alClient
                DataSource = dsPagamentosGARETAG
                TabOrder = 0
                TitleFont.Charset = DEFAULT_CHARSET
                TitleFont.Color = clWindowText
                TitleFont.Height = -11
                TitleFont.Name = 'Tahoma'
                TitleFont.Style = []
              end
            end
          end
        end
        object TabSheet9: TTabSheet
          Caption = 'IPVA'
          ImageIndex = 4
          object Panel47: TPanel
            Left = 0
            Top = 0
            Width = 377
            Height = 595
            Align = alLeft
            BevelOuter = bvNone
            TabOrder = 0
            object GroupBox11: TGroupBox
              AlignWithMargins = True
              Left = 20
              Top = 3
              Width = 354
              Height = 589
              Margins.Left = 20
              Align = alClient
              Caption = 'Dados'
              TabOrder = 0
              object ScrollBox5: TScrollBox
                AlignWithMargins = True
                Left = 5
                Top = 18
                Width = 344
                Height = 535
                VertScrollBar.Position = 116
                Align = alClient
                BevelInner = bvNone
                BevelOuter = bvNone
                BorderStyle = bsNone
                ParentBackground = True
                TabOrder = 0
                object Label175: TLabel
                  Left = 13
                  Top = 148
                  Width = 118
                  Height = 13
                  Caption = 'Descri'#231#227'o do Pagamento'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label177: TLabel
                  Left = 13
                  Top = -97
                  Width = 133
                  Height = 13
                  Caption = 'CPF / CNPJ do Pagador*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label178: TLabel
                  Left = 13
                  Top = 399
                  Width = 121
                  Height = 13
                  Caption = 'Data do Vencimento*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label179: TLabel
                  Left = 13
                  Top = 445
                  Width = 121
                  Height = 13
                  Caption = 'Valor do pagamento*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label180: TLabel
                  Left = 167
                  Top = -97
                  Width = 84
                  Height = 13
                  Caption = 'Account Hash*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label181: TLabel
                  Left = 167
                  Top = 399
                  Width = 119
                  Height = 13
                  Caption = 'Data do Pagamento*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label182: TLabel
                  Left = 167
                  Top = 445
                  Width = 109
                  Height = 13
                  Caption = 'Valor do Desconto*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label183: TLabel
                  Left = 13
                  Top = 495
                  Width = 84
                  Height = 13
                  Caption = 'Valor Nominal*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label184: TLabel
                  Left = 13
                  Top = -51
                  Width = 119
                  Height = 13
                  Caption = 'Identificador Local (TAG)'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label188: TLabel
                  Left = 13
                  Top = 95
                  Width = 269
                  Height = 13
                  Caption = 'Identifica'#231#227'o do Contribuinte (NIT/PIS/PASEP)*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label193: TLabel
                  Left = 12
                  Top = -5
                  Width = 105
                  Height = 13
                  Caption = 'C'#243'digo de pagamento'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label197: TLabel
                  Left = 12
                  Top = 44
                  Width = 128
                  Height = 13
                  Caption = 'Nome do contribuinte*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label189: TLabel
                  Left = 13
                  Top = 203
                  Width = 88
                  Height = 13
                  Caption = 'Ano de c'#225'lculo*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label190: TLabel
                  Left = 167
                  Top = 203
                  Width = 119
                  Height = 13
                  Caption = 'C'#243'digo do munic'#237'pio*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label191: TLabel
                  Left = 13
                  Top = 253
                  Width = 21
                  Height = 13
                  Caption = 'UF*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label192: TLabel
                  Left = 167
                  Top = 253
                  Width = 97
                  Height = 13
                  Caption = 'Placa do ve'#237'culo*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label198: TLabel
                  Left = 12
                  Top = 301
                  Width = 127
                  Height = 13
                  Caption = 'Op'#231#227'o de pagamento*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label199: TLabel
                  Left = 13
                  Top = 349
                  Width = 121
                  Height = 13
                  Caption = 'Renavam do ve'#237'culo*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label200: TLabel
                  Left = 167
                  Top = 349
                  Width = 133
                  Height = 13
                  Caption = 'Op'#231#227'o de Retirada do CRVL'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object edtPagamentosIPVADescricaoPgto: TEdit
                  Left = 13
                  Top = 167
                  Width = 290
                  Height = 21
                  TabOrder = 6
                  Text = 'Teste transfer'#234'ncia'
                end
                object edtPagamentosIPVACNPJPagador: TEdit
                  Left = 11
                  Top = -78
                  Width = 150
                  Height = 21
                  TabOrder = 0
                  Text = '81797239000136'
                end
                object edtPagamentosIPVAAccountHash: TEdit
                  Left = 167
                  Top = -78
                  Width = 136
                  Height = 21
                  TabOrder = 1
                  Text = 'jSz-Hm9Evi'
                end
                object edtPagamentosIPVAVencimento: TDateTimePicker
                  Left = 14
                  Top = 418
                  Width = 145
                  Height = 21
                  Date = 45391.000000000000000000
                  Time = 0.899291365742101300
                  TabOrder = 14
                end
                object edtPagamentosIPVAPagamento: TDateTimePicker
                  Left = 167
                  Top = 418
                  Width = 136
                  Height = 21
                  Date = 45384.000000000000000000
                  Time = 0.899291365742101300
                  TabOrder = 15
                end
                object edtPagamentosIPVAValorTransferencia: TEdit
                  Left = 14
                  Top = 464
                  Width = 145
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 16
                  Text = '20'
                end
                object edtPagamentosIPVAValorDesconto: TEdit
                  Left = 167
                  Top = 464
                  Width = 136
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 17
                  Text = '0'
                end
                object edtPagamentosIPVAValorNominal: TEdit
                  Left = 14
                  Top = 514
                  Width = 145
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 18
                  Text = '20'
                end
                object edtPagamentosIPVATAG: TEdit
                  Left = 13
                  Top = -32
                  Width = 290
                  Height = 21
                  TabOrder = 2
                  Text = '99999'
                end
                object edtPagamentosIPVAIdentContribuinte: TEdit
                  Left = 13
                  Top = 114
                  Width = 290
                  Height = 21
                  TabOrder = 5
                  Text = 'Teste contribuinte'
                end
                object edtPagamentosIPVACodPagamento: TEdit
                  Left = 12
                  Top = 14
                  Width = 290
                  Height = 21
                  TabOrder = 3
                  Text = '666666'
                end
                object edtPagamentosIPVANomeContribuinte: TEdit
                  Left = 12
                  Top = 63
                  Width = 290
                  Height = 21
                  TabOrder = 4
                  Text = 'Teste contribuinte'
                end
                object edtPagamentosIPVAAnoCalculo: TEdit
                  Left = 13
                  Top = 222
                  Width = 145
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 7
                  Text = '2024'
                end
                object edtPagamentosIPVACodMunicipio: TEdit
                  Left = 167
                  Top = 222
                  Width = 135
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 8
                  Text = '3304557'
                end
                object edtPagamentosIPVAUF: TEdit
                  Left = 13
                  Top = 272
                  Width = 145
                  Height = 21
                  TabOrder = 9
                  Text = 'RJ'
                end
                object edtPagamentosIPVAPlacaVeiculo: TEdit
                  Left = 167
                  Top = 272
                  Width = 135
                  Height = 21
                  TabOrder = 10
                  Text = 'ABC1234'
                end
                object cboPagamentosIPVAOpPgto: TComboBox
                  Left = 13
                  Top = 320
                  Width = 290
                  Height = 21
                  ItemIndex = 0
                  TabOrder = 11
                  Text = '1: Parcela '#218'nica com Desconto'
                  Items.Strings = (
                    '1: Parcela '#218'nica com Desconto'
                    '2: Parcela '#218'nica sem Desconto'
                    '3: Parcela N'#186' 1'
                    '4: Parcela N'#186' 2'
                    '5: Parcela N'#186' 3'
                    '6: Parcela N'#186' 4'
                    '7: Parcela N'#186' 5'
                    '8: Parcela N'#186' 6')
                end
                object edtPagamentosIPVARenavam: TEdit
                  Left = 13
                  Top = 368
                  Width = 145
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 12
                  Text = 'ABC1234'
                end
                object cboPagamentosIPVAOpRetirada: TComboBox
                  Left = 167
                  Top = 368
                  Width = 136
                  Height = 21
                  ItemIndex = 0
                  TabOrder = 13
                  Text = '1: Correio'
                  Items.Strings = (
                    '1: Correio'
                    '2: DETRAN / CIRETRAN')
                end
              end
              object btnCriarPagamentoIPVA: TButton
                AlignWithMargins = True
                Left = 22
                Top = 559
                Width = 310
                Height = 25
                Margins.Left = 20
                Margins.Right = 20
                Align = alBottom
                Caption = 'Cadastrar'
                TabOrder = 1
                OnClick = btnCriarPagamentoIPVAClick
              end
            end
          end
          object Panel49: TPanel
            Left = 377
            Top = 0
            Width = 395
            Height = 595
            Align = alClient
            BevelOuter = bvNone
            TabOrder = 1
            object Panel50: TPanel
              AlignWithMargins = True
              Left = 24
              Top = 174
              Width = 347
              Height = 418
              Margins.Left = 24
              Margins.Right = 24
              Align = alClient
              TabOrder = 0
              object MemoResultPagamentoIPVA: TMemo
                Left = 1
                Top = 1
                Width = 345
                Height = 416
                Align = alClient
                TabOrder = 0
              end
            end
            object Panel51: TPanel
              AlignWithMargins = True
              Left = 24
              Top = 3
              Width = 347
              Height = 70
              Margins.Left = 24
              Margins.Right = 24
              Align = alTop
              TabOrder = 1
              object Label194: TLabel
                Left = 1
                Top = 1
                Width = 345
                Height = 13
                Align = alTop
                Alignment = taCenter
                AutoSize = False
                Caption = 'Pagamento'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitLeft = 32
                ExplicitTop = 36
                ExplicitWidth = 331
              end
              object DBGrid16: TDBGrid
                Left = 1
                Top = 14
                Width = 345
                Height = 55
                Align = alClient
                DataSource = dsPagamentosIPVAPagamento
                TabOrder = 0
                TitleFont.Charset = DEFAULT_CHARSET
                TitleFont.Color = clWindowText
                TitleFont.Height = -11
                TitleFont.Name = 'Tahoma'
                TitleFont.Style = []
              end
            end
            object Panel52: TPanel
              Left = 0
              Top = 152
              Width = 395
              Height = 19
              Align = alTop
              BevelOuter = bvNone
              TabOrder = 2
              DesignSize = (
                395
                19)
              object Label195: TLabel
                Left = 24
                Top = 3
                Width = 355
                Height = 13
                Alignment = taCenter
                Anchors = [akLeft, akTop, akRight]
                AutoSize = False
                Caption = 'Json Result'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitWidth = 331
              end
            end
            object Panel53: TPanel
              AlignWithMargins = True
              Left = 24
              Top = 79
              Width = 347
              Height = 70
              Margins.Left = 24
              Margins.Right = 24
              Align = alTop
              TabOrder = 3
              object Label196: TLabel
                Left = 1
                Top = 1
                Width = 345
                Height = 13
                Align = alTop
                Alignment = taCenter
                AutoSize = False
                Caption = 'TAGS'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitLeft = 32
                ExplicitTop = 36
                ExplicitWidth = 331
              end
              object DBGrid18: TDBGrid
                Left = 1
                Top = 14
                Width = 345
                Height = 55
                Margins.Left = 10
                Margins.Top = 10
                Margins.Right = 10
                Margins.Bottom = 10
                Align = alClient
                DataSource = dsPagamentosIPVATAG
                TabOrder = 0
                TitleFont.Charset = DEFAULT_CHARSET
                TitleFont.Color = clWindowText
                TitleFont.Height = -11
                TitleFont.Name = 'Tahoma'
                TitleFont.Style = []
              end
            end
          end
        end
        object TabSheet10: TTabSheet
          Caption = 'DPVAT'
          ImageIndex = 5
          object Panel54: TPanel
            Left = 0
            Top = 0
            Width = 377
            Height = 595
            Align = alLeft
            BevelOuter = bvNone
            TabOrder = 0
            object GroupBox12: TGroupBox
              AlignWithMargins = True
              Left = 20
              Top = 3
              Width = 354
              Height = 589
              Margins.Left = 20
              Align = alClient
              Caption = 'Dados'
              TabOrder = 0
              object ScrollBox6: TScrollBox
                AlignWithMargins = True
                Left = 5
                Top = 18
                Width = 344
                Height = 535
                VertScrollBar.Position = 161
                Align = alClient
                BevelInner = bvNone
                BevelOuter = bvNone
                BorderStyle = bsNone
                ParentBackground = True
                TabOrder = 0
                object Label185: TLabel
                  Left = 13
                  Top = 103
                  Width = 118
                  Height = 13
                  Caption = 'Descri'#231#227'o do Pagamento'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label186: TLabel
                  Left = 13
                  Top = -142
                  Width = 133
                  Height = 13
                  Caption = 'CPF / CNPJ do Pagador*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label187: TLabel
                  Left = 13
                  Top = 399
                  Width = 121
                  Height = 13
                  Caption = 'Data do Vencimento*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label201: TLabel
                  Left = 13
                  Top = 445
                  Width = 121
                  Height = 13
                  Caption = 'Valor do pagamento*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label202: TLabel
                  Left = 167
                  Top = -142
                  Width = 84
                  Height = 13
                  Caption = 'Account Hash*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label203: TLabel
                  Left = 167
                  Top = 399
                  Width = 119
                  Height = 13
                  Caption = 'Data do Pagamento*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label204: TLabel
                  Left = 167
                  Top = 445
                  Width = 109
                  Height = 13
                  Caption = 'Valor do Desconto*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label205: TLabel
                  Left = 13
                  Top = 495
                  Width = 84
                  Height = 13
                  Caption = 'Valor Nominal*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label206: TLabel
                  Left = 13
                  Top = -96
                  Width = 119
                  Height = 13
                  Caption = 'Identificador Local (TAG)'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label207: TLabel
                  Left = 13
                  Top = 50
                  Width = 269
                  Height = 13
                  Caption = 'Identifica'#231#227'o do Contribuinte (NIT/PIS/PASEP)*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label208: TLabel
                  Left = 12
                  Top = -50
                  Width = 105
                  Height = 13
                  Caption = 'C'#243'digo de pagamento'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label209: TLabel
                  Left = 12
                  Top = -1
                  Width = 128
                  Height = 13
                  Caption = 'Nome do contribuinte*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label210: TLabel
                  Left = 13
                  Top = 158
                  Width = 88
                  Height = 13
                  Caption = 'Ano de c'#225'lculo*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label211: TLabel
                  Left = 167
                  Top = 158
                  Width = 119
                  Height = 13
                  Caption = 'C'#243'digo do munic'#237'pio*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label212: TLabel
                  Left = 13
                  Top = 208
                  Width = 21
                  Height = 13
                  Caption = 'UF*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label213: TLabel
                  Left = 167
                  Top = 208
                  Width = 97
                  Height = 13
                  Caption = 'Placa do ve'#237'culo*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label214: TLabel
                  Left = 12
                  Top = 301
                  Width = 127
                  Height = 13
                  Caption = 'Op'#231#227'o de pagamento*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label215: TLabel
                  Left = 13
                  Top = 349
                  Width = 121
                  Height = 13
                  Caption = 'Renavam do ve'#237'culo*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label216: TLabel
                  Left = 167
                  Top = 349
                  Width = 133
                  Height = 13
                  Caption = 'Op'#231#227'o de Retirada do CRVL'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label220: TLabel
                  Left = 13
                  Top = 254
                  Width = 45
                  Height = 13
                  Caption = 'Cidade*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object edtPagamentosDPVATDescricaoPgto: TEdit
                  Left = 13
                  Top = 122
                  Width = 290
                  Height = 21
                  TabOrder = 6
                  Text = 'Teste transfer'#234'ncia'
                end
                object edtPagamentosDPVATCNPJPagador: TEdit
                  Left = 11
                  Top = -123
                  Width = 150
                  Height = 21
                  TabOrder = 0
                  Text = '81797239000136'
                end
                object edtPagamentosDPVATAccountHash: TEdit
                  Left = 167
                  Top = -123
                  Width = 136
                  Height = 21
                  TabOrder = 1
                  Text = 'jSz-Hm9Evi'
                end
                object edtPagamentosDPVATVencimento: TDateTimePicker
                  Left = 14
                  Top = 418
                  Width = 145
                  Height = 21
                  Date = 45391.000000000000000000
                  Time = 0.899291365742101300
                  TabOrder = 15
                end
                object edtPagamentosDPVATPagamento: TDateTimePicker
                  Left = 167
                  Top = 418
                  Width = 136
                  Height = 21
                  Date = 45384.000000000000000000
                  Time = 0.899291365742101300
                  TabOrder = 16
                end
                object edtPagamentosDPVATValorTransferencia: TEdit
                  Left = 14
                  Top = 464
                  Width = 145
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 17
                  Text = '20'
                end
                object edtPagamentosDPVATValorDesconto: TEdit
                  Left = 167
                  Top = 464
                  Width = 136
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 18
                  Text = '0'
                end
                object edtPagamentosDPVATValorNominal: TEdit
                  Left = 14
                  Top = 514
                  Width = 145
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 19
                  Text = '20'
                end
                object edtPagamentosDPVATTAG: TEdit
                  Left = 13
                  Top = -77
                  Width = 290
                  Height = 21
                  TabOrder = 2
                  Text = '99999'
                end
                object edtPagamentosDPVATIdentContribuinte: TEdit
                  Left = 13
                  Top = 69
                  Width = 290
                  Height = 21
                  TabOrder = 5
                  Text = 'Teste contribuinte'
                end
                object edtPagamentosDPVATCodPagamento: TEdit
                  Left = 12
                  Top = -31
                  Width = 290
                  Height = 21
                  TabOrder = 3
                  Text = '666666'
                end
                object edtPagamentosDPVATNomeContribuinte: TEdit
                  Left = 12
                  Top = 18
                  Width = 290
                  Height = 21
                  TabOrder = 4
                  Text = 'Teste contribuinte'
                end
                object edtPagamentosDPVATAnoCalculo: TEdit
                  Left = 13
                  Top = 177
                  Width = 145
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 7
                  Text = '2024'
                end
                object edtPagamentosDPVATCodMunicipio: TEdit
                  Left = 167
                  Top = 177
                  Width = 135
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 8
                  Text = '3304557'
                end
                object edtPagamentosDPVATUF: TEdit
                  Left = 13
                  Top = 227
                  Width = 145
                  Height = 21
                  TabOrder = 9
                  Text = 'RJ'
                end
                object edtPagamentosDPVATPlacaVeiculo: TEdit
                  Left = 167
                  Top = 227
                  Width = 135
                  Height = 21
                  TabOrder = 10
                  Text = 'ABC1234'
                end
                object cboPagamentosDPVATOpPgto: TComboBox
                  Left = 13
                  Top = 320
                  Width = 290
                  Height = 21
                  ItemIndex = 0
                  TabOrder = 12
                  Text = '1: Parcela '#218'nica com Desconto'
                  Items.Strings = (
                    '1: Parcela '#218'nica com Desconto'
                    '2: Parcela '#218'nica sem Desconto'
                    '3: Parcela N'#186' 1'
                    '4: Parcela N'#186' 2'
                    '5: Parcela N'#186' 3'
                    '6: Parcela N'#186' 4'
                    '7: Parcela N'#186' 5'
                    '8: Parcela N'#186' 6')
                end
                object edtPagamentosDPVATRenavam: TEdit
                  Left = 13
                  Top = 368
                  Width = 145
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 13
                  Text = 'ABC1234'
                end
                object cboPagamentosDPVATOpRetirada: TComboBox
                  Left = 167
                  Top = 368
                  Width = 136
                  Height = 21
                  ItemIndex = 0
                  TabOrder = 14
                  Text = '1: Correio'
                  Items.Strings = (
                    '1: Correio'
                    '2: DETRAN / CIRETRAN')
                end
                object edtPagamentosDPVATCidade: TEdit
                  Left = 13
                  Top = 273
                  Width = 289
                  Height = 21
                  TabOrder = 11
                  Text = 'Rio de Janeiro'
                end
              end
              object btnCriarPagamentoDPVAT: TButton
                AlignWithMargins = True
                Left = 22
                Top = 559
                Width = 310
                Height = 25
                Margins.Left = 20
                Margins.Right = 20
                Align = alBottom
                Caption = 'Cadastrar'
                TabOrder = 1
                OnClick = btnCriarPagamentoDPVATClick
              end
            end
          end
          object Panel55: TPanel
            Left = 377
            Top = 0
            Width = 395
            Height = 595
            Align = alClient
            BevelOuter = bvNone
            TabOrder = 1
            object Panel56: TPanel
              AlignWithMargins = True
              Left = 24
              Top = 174
              Width = 347
              Height = 418
              Margins.Left = 24
              Margins.Right = 24
              Align = alClient
              TabOrder = 0
              object MemoResultPagamentoDPVAT: TMemo
                Left = 1
                Top = 1
                Width = 345
                Height = 416
                Align = alClient
                TabOrder = 0
              end
            end
            object Panel57: TPanel
              AlignWithMargins = True
              Left = 24
              Top = 3
              Width = 347
              Height = 70
              Margins.Left = 24
              Margins.Right = 24
              Align = alTop
              TabOrder = 1
              object Label217: TLabel
                Left = 1
                Top = 1
                Width = 345
                Height = 13
                Align = alTop
                Alignment = taCenter
                AutoSize = False
                Caption = 'Pagamento'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitLeft = 32
                ExplicitTop = 36
                ExplicitWidth = 331
              end
              object DBGrid19: TDBGrid
                Left = 1
                Top = 14
                Width = 345
                Height = 55
                Align = alClient
                DataSource = dsPagamentosDPVATPagamento
                TabOrder = 0
                TitleFont.Charset = DEFAULT_CHARSET
                TitleFont.Color = clWindowText
                TitleFont.Height = -11
                TitleFont.Name = 'Tahoma'
                TitleFont.Style = []
              end
            end
            object Panel58: TPanel
              Left = 0
              Top = 152
              Width = 395
              Height = 19
              Align = alTop
              BevelOuter = bvNone
              TabOrder = 2
              DesignSize = (
                395
                19)
              object Label218: TLabel
                Left = 24
                Top = 3
                Width = 355
                Height = 13
                Alignment = taCenter
                Anchors = [akLeft, akTop, akRight]
                AutoSize = False
                Caption = 'Json Result'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitWidth = 331
              end
            end
            object Panel59: TPanel
              AlignWithMargins = True
              Left = 24
              Top = 79
              Width = 347
              Height = 70
              Margins.Left = 24
              Margins.Right = 24
              Align = alTop
              TabOrder = 3
              object Label219: TLabel
                Left = 1
                Top = 1
                Width = 345
                Height = 13
                Align = alTop
                Alignment = taCenter
                AutoSize = False
                Caption = 'TAGS'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitLeft = 32
                ExplicitTop = 36
                ExplicitWidth = 331
              end
              object DBGrid20: TDBGrid
                Left = 1
                Top = 14
                Width = 345
                Height = 55
                Margins.Left = 10
                Margins.Top = 10
                Margins.Right = 10
                Margins.Bottom = 10
                Align = alClient
                DataSource = dsPagamentosDPVATTAG
                TabOrder = 0
                TitleFont.Charset = DEFAULT_CHARSET
                TitleFont.Color = clWindowText
                TitleFont.Height = -11
                TitleFont.Name = 'Tahoma'
                TitleFont.Style = []
              end
            end
          end
        end
        object TabSheet11: TTabSheet
          Caption = 'DARF'
          ImageIndex = 6
          object Panel60: TPanel
            Left = 0
            Top = 0
            Width = 377
            Height = 595
            Align = alLeft
            BevelOuter = bvNone
            TabOrder = 0
            object GroupBox13: TGroupBox
              AlignWithMargins = True
              Left = 20
              Top = 3
              Width = 354
              Height = 589
              Margins.Left = 20
              Align = alClient
              Caption = 'Dados'
              TabOrder = 0
              object ScrollBox7: TScrollBox
                AlignWithMargins = True
                Left = 5
                Top = 18
                Width = 344
                Height = 535
                Align = alClient
                BevelInner = bvNone
                BevelOuter = bvNone
                BorderStyle = bsNone
                ParentBackground = True
                TabOrder = 0
                object Label221: TLabel
                  Left = 13
                  Top = 264
                  Width = 118
                  Height = 13
                  Caption = 'Descri'#231#227'o do Pagamento'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label222: TLabel
                  Left = 13
                  Top = 19
                  Width = 133
                  Height = 13
                  Caption = 'CPF / CNPJ do Pagador*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label223: TLabel
                  Left = 11
                  Top = 471
                  Width = 121
                  Height = 13
                  Caption = 'Data do Vencimento*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label224: TLabel
                  Left = 10
                  Top = 520
                  Width = 121
                  Height = 13
                  Caption = 'Valor do pagamento*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label225: TLabel
                  Left = 167
                  Top = 19
                  Width = 84
                  Height = 13
                  Caption = 'Account Hash*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label226: TLabel
                  Left = 165
                  Top = 471
                  Width = 119
                  Height = 13
                  Caption = 'Data do Pagamento*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label227: TLabel
                  Left = 164
                  Top = 520
                  Width = 24
                  Height = 13
                  Caption = 'Taxa'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label228: TLabel
                  Left = 164
                  Top = 613
                  Width = 84
                  Height = 13
                  Caption = 'Valor Nominal*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label229: TLabel
                  Left = 13
                  Top = 65
                  Width = 119
                  Height = 13
                  Caption = 'Identificador Local (TAG)'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label230: TLabel
                  Left = 13
                  Top = 211
                  Width = 269
                  Height = 13
                  Caption = 'Identifica'#231#227'o do Contribuinte (NIT/PIS/PASEP)*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label231: TLabel
                  Left = 12
                  Top = 111
                  Width = 105
                  Height = 13
                  Caption = 'C'#243'digo de pagamento'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label232: TLabel
                  Left = 12
                  Top = 160
                  Width = 128
                  Height = 13
                  Caption = 'Nome do contribuinte*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label244: TLabel
                  Left = 12
                  Top = 317
                  Width = 103
                  Height = 13
                  Caption = 'Per'#237'odo de refer'#234'ncia'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label245: TLabel
                  Left = 167
                  Top = 317
                  Width = 99
                  Height = 13
                  Caption = 'Per'#237'odo de apura'#231#227'o'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label246: TLabel
                  Left = 12
                  Top = 365
                  Width = 154
                  Height = 13
                  Caption = 'N'#250'mero de refer'#234'ncia do tributo'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label247: TLabel
                  Left = 11
                  Top = 613
                  Width = 73
                  Height = 13
                  Caption = 'Valor dos Juros'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label248: TLabel
                  Left = 11
                  Top = 568
                  Width = 68
                  Height = 13
                  Caption = 'Valor da Multa'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label249: TLabel
                  Left = 165
                  Top = 566
                  Width = 71
                  Height = 13
                  Caption = 'Outros valores'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label250: TLabel
                  Left = 13
                  Top = 416
                  Width = 97
                  Height = 13
                  Caption = 'C'#243'digo da Instru'#231#227'o'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object edtPagamentosDARFDescricaoPgto: TEdit
                  Left = 13
                  Top = 283
                  Width = 290
                  Height = 21
                  TabOrder = 6
                  Text = 'Teste transfer'#234'ncia'
                end
                object edtPagamentosDARFCNPJPagador: TEdit
                  Left = 11
                  Top = 38
                  Width = 150
                  Height = 21
                  TabOrder = 0
                  Text = '81797239000136'
                end
                object edtPagamentosDARFAccountHash: TEdit
                  Left = 167
                  Top = 38
                  Width = 136
                  Height = 21
                  TabOrder = 1
                  Text = 'jSz-Hm9Evi'
                end
                object edtPagamentosDARFVencimento: TDateTimePicker
                  Left = 12
                  Top = 490
                  Width = 145
                  Height = 21
                  Date = 45391.000000000000000000
                  Time = 0.899291365742101300
                  TabOrder = 11
                end
                object edtPagamentosDARFPagamento: TDateTimePicker
                  Left = 165
                  Top = 490
                  Width = 136
                  Height = 21
                  Date = 45384.000000000000000000
                  Time = 0.899291365742101300
                  TabOrder = 12
                end
                object edtPagamentosDARFValorTransferencia: TEdit
                  Left = 11
                  Top = 539
                  Width = 145
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 13
                  Text = '20'
                end
                object edtPagamentosDARFValorTaxa: TEdit
                  Left = 164
                  Top = 539
                  Width = 136
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 14
                  Text = '0'
                end
                object edtPagamentosDARFValorNominal: TEdit
                  Left = 165
                  Top = 632
                  Width = 136
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 18
                  Text = '20'
                end
                object edtPagamentosDARFTAG: TEdit
                  Left = 13
                  Top = 84
                  Width = 290
                  Height = 21
                  TabOrder = 2
                  Text = '99999'
                end
                object edtPagamentosDARFIdentContribuinte: TEdit
                  Left = 13
                  Top = 230
                  Width = 290
                  Height = 21
                  TabOrder = 5
                  Text = '55551123'
                end
                object edtPagamentosDARFCodPagamento: TEdit
                  Left = 12
                  Top = 130
                  Width = 290
                  Height = 21
                  TabOrder = 3
                  Text = '666666'
                end
                object edtPagamentosDARFNomeContribuinte: TEdit
                  Left = 12
                  Top = 179
                  Width = 290
                  Height = 21
                  TabOrder = 4
                  Text = 'Teste contribuinte'
                end
                object edtPagamentosDARFPeriodoReferencia: TDateTimePicker
                  Left = 13
                  Top = 336
                  Width = 145
                  Height = 21
                  Date = 45391.000000000000000000
                  Time = 0.899291365742101300
                  TabOrder = 7
                end
                object edtPagamentosDARFPeriodoApuracao: TDateTimePicker
                  Left = 167
                  Top = 336
                  Width = 135
                  Height = 21
                  Date = 45391.000000000000000000
                  Time = 0.899291365742101300
                  TabOrder = 8
                end
                object edtPagamentosDARFNumeroReferencia: TEdit
                  Left = 13
                  Top = 384
                  Width = 290
                  Height = 21
                  TabOrder = 9
                  Text = '11223344556677889900'
                end
                object edtPagamentosDARFValorJuros: TEdit
                  Left = 12
                  Top = 632
                  Width = 145
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 17
                  Text = '20'
                end
                object edtPagamentosDARFValorMulta: TEdit
                  Left = 12
                  Top = 585
                  Width = 145
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 15
                  Text = '0'
                end
                object edtPagamentosDARFOutrosValores: TEdit
                  Left = 165
                  Top = 585
                  Width = 136
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 16
                  Text = '0'
                end
                object edtPagamentosDARFCodInstrucao: TEdit
                  Left = 13
                  Top = 433
                  Width = 290
                  Height = 21
                  TabOrder = 10
                end
              end
              object btnCriarPagamentoDARF: TButton
                AlignWithMargins = True
                Left = 22
                Top = 559
                Width = 310
                Height = 25
                Margins.Left = 20
                Margins.Right = 20
                Align = alBottom
                Caption = 'Cadastrar'
                TabOrder = 1
                OnClick = btnCriarPagamentoDARFClick
              end
            end
          end
          object Panel61: TPanel
            Left = 377
            Top = 0
            Width = 395
            Height = 595
            Align = alClient
            BevelOuter = bvNone
            TabOrder = 1
            object Panel62: TPanel
              AlignWithMargins = True
              Left = 24
              Top = 174
              Width = 347
              Height = 418
              Margins.Left = 24
              Margins.Right = 24
              Align = alClient
              TabOrder = 0
              object MemoResultPagamentoDARF: TMemo
                Left = 1
                Top = 1
                Width = 345
                Height = 416
                Align = alClient
                TabOrder = 0
              end
            end
            object Panel63: TPanel
              AlignWithMargins = True
              Left = 24
              Top = 3
              Width = 347
              Height = 70
              Margins.Left = 24
              Margins.Right = 24
              Align = alTop
              TabOrder = 1
              object Label241: TLabel
                Left = 1
                Top = 1
                Width = 345
                Height = 13
                Align = alTop
                Alignment = taCenter
                AutoSize = False
                Caption = 'Pagamento'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitLeft = 32
                ExplicitTop = 36
                ExplicitWidth = 331
              end
              object DBGrid21: TDBGrid
                Left = 1
                Top = 14
                Width = 345
                Height = 55
                Align = alClient
                DataSource = dsPagamentosDARFPagamento
                TabOrder = 0
                TitleFont.Charset = DEFAULT_CHARSET
                TitleFont.Color = clWindowText
                TitleFont.Height = -11
                TitleFont.Name = 'Tahoma'
                TitleFont.Style = []
              end
            end
            object Panel64: TPanel
              Left = 0
              Top = 152
              Width = 395
              Height = 19
              Align = alTop
              BevelOuter = bvNone
              TabOrder = 2
              DesignSize = (
                395
                19)
              object Label242: TLabel
                Left = 24
                Top = 3
                Width = 355
                Height = 13
                Alignment = taCenter
                Anchors = [akLeft, akTop, akRight]
                AutoSize = False
                Caption = 'Json Result'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitWidth = 331
              end
            end
            object Panel65: TPanel
              AlignWithMargins = True
              Left = 24
              Top = 79
              Width = 347
              Height = 70
              Margins.Left = 24
              Margins.Right = 24
              Align = alTop
              TabOrder = 3
              object Label243: TLabel
                Left = 1
                Top = 1
                Width = 345
                Height = 13
                Align = alTop
                Alignment = taCenter
                AutoSize = False
                Caption = 'TAGS'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitLeft = 32
                ExplicitTop = 36
                ExplicitWidth = 331
              end
              object DBGrid22: TDBGrid
                Left = 1
                Top = 14
                Width = 345
                Height = 55
                Margins.Left = 10
                Margins.Top = 10
                Margins.Right = 10
                Margins.Bottom = 10
                Align = alClient
                DataSource = dsPagamentosDARFTAG
                TabOrder = 0
                TitleFont.Charset = DEFAULT_CHARSET
                TitleFont.Color = clWindowText
                TitleFont.Height = -11
                TitleFont.Name = 'Tahoma'
                TitleFont.Style = []
              end
            end
          end
        end
        object TabSheet12: TTabSheet
          Caption = 'GPS'
          ImageIndex = 7
          object Panel66: TPanel
            Left = 0
            Top = 0
            Width = 377
            Height = 595
            Align = alLeft
            BevelOuter = bvNone
            TabOrder = 0
            object GroupBox14: TGroupBox
              AlignWithMargins = True
              Left = 20
              Top = 3
              Width = 354
              Height = 589
              Margins.Left = 20
              Align = alClient
              Caption = 'Dados'
              TabOrder = 0
              object ScrollBox8: TScrollBox
                AlignWithMargins = True
                Left = 5
                Top = 18
                Width = 344
                Height = 535
                Align = alClient
                BevelInner = bvNone
                BevelOuter = bvNone
                BorderStyle = bsNone
                ParentBackground = True
                TabOrder = 0
                object Label233: TLabel
                  Left = 10
                  Top = 262
                  Width = 118
                  Height = 13
                  Caption = 'Descri'#231#227'o do Pagamento'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label234: TLabel
                  Left = 13
                  Top = 19
                  Width = 133
                  Height = 13
                  Caption = 'CPF / CNPJ do Pagador*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label236: TLabel
                  Left = 10
                  Top = 366
                  Width = 95
                  Height = 13
                  Caption = 'Valor do tributo*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label237: TLabel
                  Left = 167
                  Top = 19
                  Width = 84
                  Height = 13
                  Caption = 'Account Hash*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label238: TLabel
                  Left = 164
                  Top = 315
                  Width = 119
                  Height = 13
                  Caption = 'Data do Pagamento*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label239: TLabel
                  Left = 164
                  Top = 366
                  Width = 152
                  Height = 13
                  Caption = 'Valor de Outras Entidades*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label251: TLabel
                  Left = 13
                  Top = 65
                  Width = 119
                  Height = 13
                  Caption = 'Identificador Local (TAG)'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label252: TLabel
                  Left = 10
                  Top = 209
                  Width = 269
                  Height = 13
                  Caption = 'Identifica'#231#227'o do Contribuinte (NIT/PIS/PASEP)*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label253: TLabel
                  Left = 10
                  Top = 159
                  Width = 105
                  Height = 13
                  Caption = 'C'#243'digo de pagamento'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label255: TLabel
                  Left = 9
                  Top = 315
                  Width = 103
                  Height = 13
                  Caption = 'Per'#237'odo de refer'#234'ncia'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label260: TLabel
                  Left = 165
                  Top = 412
                  Width = 71
                  Height = 13
                  Caption = 'Outros valores'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label254: TLabel
                  Left = 10
                  Top = 413
                  Width = 139
                  Height = 13
                  Caption = 'Valor da atu. Monet'#225'ria*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label235: TLabel
                  Left = 13
                  Top = 113
                  Width = 128
                  Height = 13
                  Caption = 'Forma de Pagamento*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label240: TLabel
                  Left = 165
                  Top = 459
                  Width = 84
                  Height = 13
                  Caption = 'Valor Nominal*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object edtPagamentosGPSDescricaoPgto: TEdit
                  Left = 10
                  Top = 281
                  Width = 290
                  Height = 21
                  TabOrder = 5
                  Text = 'Teste transfer'#234'ncia'
                end
                object edtPagamentosGPSCNPJPagador: TEdit
                  Left = 11
                  Top = 38
                  Width = 150
                  Height = 21
                  TabOrder = 0
                  Text = '81797239000136'
                end
                object edtPagamentosGPSAccountHash: TEdit
                  Left = 167
                  Top = 38
                  Width = 136
                  Height = 21
                  TabOrder = 1
                  Text = 'jSz-Hm9Evi'
                end
                object edtPagamentosGPSPagamento: TDateTimePicker
                  Left = 164
                  Top = 334
                  Width = 136
                  Height = 21
                  Date = 45384.000000000000000000
                  Time = 0.899291365742101300
                  TabOrder = 7
                end
                object edtPagamentosGPSValorTributo: TEdit
                  Left = 13
                  Top = 385
                  Width = 145
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 8
                  Text = '20'
                end
                object edtPagamentosGPSValorOutrasEntidades: TEdit
                  Left = 164
                  Top = 385
                  Width = 136
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 9
                  Text = '0'
                end
                object edtPagamentosGPSTAG: TEdit
                  Left = 11
                  Top = 84
                  Width = 290
                  Height = 21
                  TabOrder = 2
                  Text = '99999'
                end
                object edtPagamentosGPSIdentContribuinte: TEdit
                  Left = 10
                  Top = 228
                  Width = 290
                  Height = 21
                  TabOrder = 4
                  Text = '55551123'
                end
                object edtPagamentosGPSCodPagamento: TEdit
                  Left = 10
                  Top = 178
                  Width = 290
                  Height = 21
                  TabOrder = 3
                  Text = '666666'
                end
                object edtPagamentosGPSPeriodoReferencia: TDateTimePicker
                  Left = 10
                  Top = 334
                  Width = 145
                  Height = 21
                  Date = 45391.000000000000000000
                  Time = 0.899291365742101300
                  TabOrder = 6
                end
                object edtPagamentosGPSOutrosValores: TEdit
                  Left = 165
                  Top = 431
                  Width = 136
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 11
                  Text = '0'
                end
                object edtPagamentosGPSValorAtuMonetaria: TEdit
                  Left = 11
                  Top = 432
                  Width = 145
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 10
                  Text = '0'
                end
                object cboPagamentosGPSFormaPgto: TComboBox
                  Left = 11
                  Top = 128
                  Width = 290
                  Height = 21
                  ItemIndex = 6
                  TabOrder = 13
                  Text = '17: Tributo GPS'
                  Items.Strings = (
                    '01: Conta Corrente'
                    '03: DOC'
                    '05: Poupan'#231'a'
                    '11: Tributos com c'#243'digo de barras'
                    '13: Pagamentos de concession'#225'rias'
                    '16: Tributo DARF Normal'
                    '17: Tributo GPS'
                    '18: Tributo DARF Simples'
                    '19: IPTU/ISS/OUTROS TRIBUTOS MUNICIPAIS'
                    '21: Tributo DARJ'
                    '22: Tributo GARE SP ICMS'
                    '23: Tributo GARE SP DR'
                    '24: Tributo GARE SP ITCMD'
                    '25: IPVA'
                    '26: Licenciamento'
                    '27: DPVAT'
                    '30: T'#237'tulos de cobran'#231'a do pr'#243'prio banco'
                    '31: T'#237'tulos de cobran'#231'a de outros bancos'
                    '47 (beta)'#9'PIX QRCODE'
                    '41: TED Outra Titularidade'
                    '43: TED Mesma Titularidade'
                    '45: PIX (beta)')
                end
                object edtPagamentosGPSValorNominal: TEdit
                  Left = 165
                  Top = 474
                  Width = 136
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 12
                  Text = '20'
                end
              end
              object btnCriarPagamentoGPS: TButton
                AlignWithMargins = True
                Left = 22
                Top = 559
                Width = 310
                Height = 25
                Margins.Left = 20
                Margins.Right = 20
                Align = alBottom
                Caption = 'Cadastrar'
                TabOrder = 1
                OnClick = btnCriarPagamentoGPSClick
              end
            end
          end
          object Panel67: TPanel
            Left = 377
            Top = 0
            Width = 395
            Height = 595
            Align = alClient
            BevelOuter = bvNone
            TabOrder = 1
            object Panel68: TPanel
              AlignWithMargins = True
              Left = 24
              Top = 174
              Width = 347
              Height = 418
              Margins.Left = 24
              Margins.Right = 24
              Align = alClient
              TabOrder = 0
              object MemoResultPagamentoGPS: TMemo
                Left = 1
                Top = 1
                Width = 345
                Height = 416
                Align = alClient
                TabOrder = 0
              end
            end
            object Panel69: TPanel
              AlignWithMargins = True
              Left = 24
              Top = 3
              Width = 347
              Height = 70
              Margins.Left = 24
              Margins.Right = 24
              Align = alTop
              TabOrder = 1
              object Label262: TLabel
                Left = 1
                Top = 1
                Width = 345
                Height = 13
                Align = alTop
                Alignment = taCenter
                AutoSize = False
                Caption = 'Pagamento'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitLeft = 32
                ExplicitTop = 36
                ExplicitWidth = 331
              end
              object DBGrid23: TDBGrid
                Left = 1
                Top = 14
                Width = 345
                Height = 55
                Align = alClient
                DataSource = dsPagamentosGPSPagamento
                TabOrder = 0
                TitleFont.Charset = DEFAULT_CHARSET
                TitleFont.Color = clWindowText
                TitleFont.Height = -11
                TitleFont.Name = 'Tahoma'
                TitleFont.Style = []
              end
            end
            object Panel70: TPanel
              Left = 0
              Top = 152
              Width = 395
              Height = 19
              Align = alTop
              BevelOuter = bvNone
              TabOrder = 2
              DesignSize = (
                395
                19)
              object Label263: TLabel
                Left = 24
                Top = 3
                Width = 355
                Height = 13
                Alignment = taCenter
                Anchors = [akLeft, akTop, akRight]
                AutoSize = False
                Caption = 'Json Result'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitWidth = 331
              end
            end
            object Panel71: TPanel
              AlignWithMargins = True
              Left = 24
              Top = 79
              Width = 347
              Height = 70
              Margins.Left = 24
              Margins.Right = 24
              Align = alTop
              TabOrder = 3
              object Label264: TLabel
                Left = 1
                Top = 1
                Width = 345
                Height = 13
                Align = alTop
                Alignment = taCenter
                AutoSize = False
                Caption = 'TAGS'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitLeft = 32
                ExplicitTop = 36
                ExplicitWidth = 331
              end
              object DBGrid24: TDBGrid
                Left = 1
                Top = 14
                Width = 345
                Height = 55
                Margins.Left = 10
                Margins.Top = 10
                Margins.Right = 10
                Margins.Bottom = 10
                Align = alClient
                DataSource = dsPagamentosGPSTAG
                TabOrder = 0
                TitleFont.Charset = DEFAULT_CHARSET
                TitleFont.Color = clWindowText
                TitleFont.Height = -11
                TitleFont.Name = 'Tahoma'
                TitleFont.Style = []
              end
            end
          end
        end
        object TabSheet13: TTabSheet
          Caption = 'FGTS'
          ImageIndex = 8
          object Panel72: TPanel
            Left = 0
            Top = 0
            Width = 377
            Height = 595
            Align = alLeft
            BevelOuter = bvNone
            TabOrder = 0
            object GroupBox15: TGroupBox
              AlignWithMargins = True
              Left = 20
              Top = 3
              Width = 354
              Height = 589
              Margins.Left = 20
              Align = alClient
              Caption = 'Dados'
              TabOrder = 0
              object ScrollBox9: TScrollBox
                AlignWithMargins = True
                Left = 5
                Top = 18
                Width = 344
                Height = 535
                VertScrollBar.Position = 64
                Align = alClient
                BevelInner = bvNone
                BevelOuter = bvNone
                BorderStyle = bsNone
                ParentBackground = True
                TabOrder = 0
                object Label256: TLabel
                  Left = 10
                  Top = 294
                  Width = 118
                  Height = 13
                  Caption = 'Descri'#231#227'o do Pagamento'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label257: TLabel
                  Left = 13
                  Top = -45
                  Width = 133
                  Height = 13
                  Caption = 'CPF / CNPJ do Pagador*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label258: TLabel
                  Left = 10
                  Top = 495
                  Width = 93
                  Height = 13
                  Caption = 'Valor do l'#237'quido*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label259: TLabel
                  Left = 167
                  Top = -45
                  Width = 84
                  Height = 13
                  Caption = 'Account Hash*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label261: TLabel
                  Left = 162
                  Top = 444
                  Width = 119
                  Height = 13
                  Caption = 'Data do Pagamento*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label266: TLabel
                  Left = 13
                  Top = 1
                  Width = 119
                  Height = 13
                  Caption = 'Identificador Local (TAG)'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label267: TLabel
                  Left = 10
                  Top = 241
                  Width = 269
                  Height = 13
                  Caption = 'Identifica'#231#227'o do Contribuinte (NIT/PIS/PASEP)*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label268: TLabel
                  Left = 10
                  Top = 95
                  Width = 130
                  Height = 13
                  Caption = 'C'#243'digo de pagamento*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label269: TLabel
                  Left = 10
                  Top = 444
                  Width = 96
                  Height = 13
                  Caption = 'Data de Vencimento'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label272: TLabel
                  Left = 13
                  Top = 49
                  Width = 128
                  Height = 13
                  Caption = 'Forma de Pagamento*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label277: TLabel
                  Left = 10
                  Top = 142
                  Width = 102
                  Height = 13
                  Caption = 'C'#243'digo de Barras*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label278: TLabel
                  Left = 10
                  Top = 190
                  Width = 128
                  Height = 13
                  Caption = 'Nome do contribuinte*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label265: TLabel
                  Left = 10
                  Top = 344
                  Width = 128
                  Height = 13
                  Caption = 'Identificador do FGTS*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label270: TLabel
                  Left = 10
                  Top = 392
                  Width = 174
                  Height = 13
                  Caption = 'Lacre de Conectividade Social*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label271: TLabel
                  Left = 202
                  Top = 392
                  Width = 40
                  Height = 13
                  Caption = 'D'#237'gito*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object edtPagamentosFGTSDescricaoPgto: TEdit
                  Left = 10
                  Top = 313
                  Width = 290
                  Height = 21
                  TabOrder = 8
                  Text = 'Teste transfer'#234'ncia'
                end
                object edtPagamentosFGTSCNPJPagador: TEdit
                  Left = 11
                  Top = -26
                  Width = 150
                  Height = 21
                  TabOrder = 0
                  Text = '81797239000136'
                end
                object edtPagamentosFGTSAccountHash: TEdit
                  Left = 167
                  Top = -26
                  Width = 136
                  Height = 21
                  TabOrder = 1
                  Text = 'jSz-Hm9Evi'
                end
                object edtPagamentosFGTSPagamento: TDateTimePicker
                  Left = 162
                  Top = 463
                  Width = 136
                  Height = 21
                  Date = 45384.000000000000000000
                  Time = 0.899291365742101300
                  TabOrder = 13
                end
                object edtPagamentosFGTSValorLiquido: TEdit
                  Left = 10
                  Top = 514
                  Width = 145
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 14
                  Text = '20'
                end
                object edtPagamentosFGTSTAG: TEdit
                  Left = 11
                  Top = 20
                  Width = 290
                  Height = 21
                  TabOrder = 2
                  Text = '99999'
                end
                object edtPagamentosFGTSIdentContribuinte: TEdit
                  Left = 10
                  Top = 260
                  Width = 290
                  Height = 21
                  TabOrder = 7
                  Text = '55551123'
                end
                object edtPagamentosFGTSCodPagamento: TEdit
                  Left = 10
                  Top = 114
                  Width = 290
                  Height = 21
                  TabOrder = 4
                  Text = '666666'
                end
                object edtPagamentosFGTSVencimento: TDateTimePicker
                  Left = 10
                  Top = 463
                  Width = 145
                  Height = 21
                  Date = 45391.000000000000000000
                  Time = 0.899291365742101300
                  TabOrder = 12
                end
                object cboPagamentosFGTSFormaPgto: TComboBox
                  Left = 11
                  Top = 64
                  Width = 290
                  Height = 21
                  ItemIndex = 18
                  TabOrder = 3
                  Text = '35: FGTS'
                  Items.Strings = (
                    '01: Conta Corrente'
                    '03: DOC'
                    '05: Poupan'#231'a'
                    '11: Tributos com c'#243'digo de barras'
                    '13: Pagamentos de concession'#225'rias'
                    '16: Tributo DARF Normal'
                    '17: Tributo FGTS'
                    '18: Tributo DARF Simples'
                    '19: IPTU/ISS/OUTROS TRIBUTOS MUNICIPAIS'
                    '21: Tributo DARJ'
                    '22: Tributo GARE SP ICMS'
                    '23: Tributo GARE SP DR'
                    '24: Tributo GARE SP ITCMD'
                    '25: IPVA'
                    '26: Licenciamento'
                    '27: DPVAT'
                    '30: T'#237'tulos de cobran'#231'a do pr'#243'prio banco'
                    '31: T'#237'tulos de cobran'#231'a de outros bancos'
                    '35: FGTS'
                    '47 (beta)'#9'PIX QRCODE'
                    '41: TED Outra Titularidade'
                    '43: TED Mesma Titularidade'
                    '45: PIX (beta)')
                end
                object edtPagamentosFGTSBarrasPgto: TEdit
                  Left = 10
                  Top = 161
                  Width = 290
                  Height = 21
                  TabOrder = 5
                  Text = '26090247956065090712885200000009696810000002000'
                end
                object edtPagamentosFGTSNomeContribuinte: TEdit
                  Left = 10
                  Top = 209
                  Width = 290
                  Height = 21
                  TabOrder = 6
                  Text = 'Teste contribuinte'
                end
                object edtPagamentosFGTSIdentificadorFGTS: TEdit
                  Left = 10
                  Top = 363
                  Width = 290
                  Height = 21
                  TabOrder = 9
                  Text = '55551123'
                end
                object edtPagamentosFGTSLacre: TEdit
                  Left = 10
                  Top = 411
                  Width = 174
                  Height = 21
                  TabOrder = 10
                  Text = '55551123'
                end
                object edtPagamentosFGTSLacreDigito: TEdit
                  Left = 202
                  Top = 411
                  Width = 98
                  Height = 21
                  TabOrder = 11
                  Text = '1'
                end
              end
              object btnCriarPagamentoFGTS: TButton
                AlignWithMargins = True
                Left = 22
                Top = 559
                Width = 310
                Height = 25
                Margins.Left = 20
                Margins.Right = 20
                Align = alBottom
                Caption = 'Cadastrar'
                TabOrder = 1
                OnClick = btnCriarPagamentoFGTSClick
              end
            end
          end
          object Panel73: TPanel
            Left = 377
            Top = 0
            Width = 395
            Height = 595
            Align = alClient
            BevelOuter = bvNone
            TabOrder = 1
            object Panel74: TPanel
              AlignWithMargins = True
              Left = 24
              Top = 174
              Width = 347
              Height = 418
              Margins.Left = 24
              Margins.Right = 24
              Align = alClient
              TabOrder = 0
              object MemoResultPagamentoFGTS: TMemo
                Left = 1
                Top = 1
                Width = 345
                Height = 416
                Align = alClient
                TabOrder = 0
              end
            end
            object Panel75: TPanel
              AlignWithMargins = True
              Left = 24
              Top = 3
              Width = 347
              Height = 70
              Margins.Left = 24
              Margins.Right = 24
              Align = alTop
              TabOrder = 1
              object Label274: TLabel
                Left = 1
                Top = 1
                Width = 345
                Height = 13
                Align = alTop
                Alignment = taCenter
                AutoSize = False
                Caption = 'Pagamento'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitLeft = 32
                ExplicitTop = 36
                ExplicitWidth = 331
              end
              object DBGrid25: TDBGrid
                Left = 1
                Top = 14
                Width = 345
                Height = 55
                Align = alClient
                DataSource = dsPagamentosFGTSPagamento
                TabOrder = 0
                TitleFont.Charset = DEFAULT_CHARSET
                TitleFont.Color = clWindowText
                TitleFont.Height = -11
                TitleFont.Name = 'Tahoma'
                TitleFont.Style = []
              end
            end
            object Panel76: TPanel
              Left = 0
              Top = 152
              Width = 395
              Height = 19
              Align = alTop
              BevelOuter = bvNone
              TabOrder = 2
              DesignSize = (
                395
                19)
              object Label275: TLabel
                Left = 24
                Top = 3
                Width = 355
                Height = 13
                Alignment = taCenter
                Anchors = [akLeft, akTop, akRight]
                AutoSize = False
                Caption = 'Json Result'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitWidth = 331
              end
            end
            object Panel77: TPanel
              AlignWithMargins = True
              Left = 24
              Top = 79
              Width = 347
              Height = 70
              Margins.Left = 24
              Margins.Right = 24
              Align = alTop
              TabOrder = 3
              object Label276: TLabel
                Left = 1
                Top = 1
                Width = 345
                Height = 13
                Align = alTop
                Alignment = taCenter
                AutoSize = False
                Caption = 'TAGS'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitLeft = 32
                ExplicitTop = 36
                ExplicitWidth = 331
              end
              object DBGrid26: TDBGrid
                Left = 1
                Top = 14
                Width = 345
                Height = 55
                Margins.Left = 10
                Margins.Top = 10
                Margins.Right = 10
                Margins.Bottom = 10
                Align = alClient
                DataSource = dsPagamentosFGTSTAG
                TabOrder = 0
                TitleFont.Charset = DEFAULT_CHARSET
                TitleFont.Color = clWindowText
                TitleFont.Height = -11
                TitleFont.Name = 'Tahoma'
                TitleFont.Style = []
              end
            end
          end
        end
        object TabSheet14: TTabSheet
          Caption = 'Diversos'
          ImageIndex = 9
          object Panel78: TPanel
            Left = 0
            Top = 0
            Width = 377
            Height = 595
            Align = alLeft
            BevelOuter = bvNone
            TabOrder = 0
            object GroupBox16: TGroupBox
              AlignWithMargins = True
              Left = 20
              Top = 3
              Width = 354
              Height = 589
              Margins.Left = 20
              Align = alClient
              Caption = 'Dados'
              TabOrder = 0
              object ScrollBox10: TScrollBox
                AlignWithMargins = True
                Left = 5
                Top = 18
                Width = 344
                Height = 535
                Align = alClient
                BevelInner = bvNone
                BevelOuter = bvNone
                BorderStyle = bsNone
                ParentBackground = True
                TabOrder = 0
                object Label273: TLabel
                  Left = 10
                  Top = 310
                  Width = 118
                  Height = 13
                  Caption = 'Descri'#231#227'o do Pagamento'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label279: TLabel
                  Left = 13
                  Top = 19
                  Width = 133
                  Height = 13
                  Caption = 'CPF / CNPJ do Pagador*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label280: TLabel
                  Left = 12
                  Top = 944
                  Width = 93
                  Height = 13
                  Caption = 'Valor do l'#237'quido*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label281: TLabel
                  Left = 167
                  Top = 19
                  Width = 84
                  Height = 13
                  Caption = 'Account Hash*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label282: TLabel
                  Left = 164
                  Top = 893
                  Width = 119
                  Height = 13
                  Caption = 'Data do Pagamento*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label283: TLabel
                  Left = 13
                  Top = 65
                  Width = 119
                  Height = 13
                  Caption = 'Identificador Local (TAG)'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label284: TLabel
                  Left = 10
                  Top = 257
                  Width = 269
                  Height = 13
                  Caption = 'Identifica'#231#227'o do Contribuinte (NIT/PIS/PASEP)*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label286: TLabel
                  Left = 12
                  Top = 893
                  Width = 96
                  Height = 13
                  Caption = 'Data de Vencimento'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label287: TLabel
                  Left = 13
                  Top = 113
                  Width = 128
                  Height = 13
                  Caption = 'Forma de Pagamento*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label289: TLabel
                  Left = 10
                  Top = 206
                  Width = 128
                  Height = 13
                  Caption = 'Nome do contribuinte*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label290: TLabel
                  Left = 10
                  Top = 360
                  Width = 149
                  Height = 13
                  Caption = 'Identificador do Diversos*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label285: TLabel
                  Left = 10
                  Top = 155
                  Width = 192
                  Height = 13
                  Caption = 'Tipo de pagamento (Para remessas PIX)'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label288: TLabel
                  Left = 164
                  Top = 944
                  Width = 96
                  Height = 13
                  Caption = 'Valor do abatimento'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label312: TLabel
                  Left = 12
                  Top = 989
                  Width = 71
                  Height = 13
                  Caption = 'Valor dos juros'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label313: TLabel
                  Left = 164
                  Top = 989
                  Width = 96
                  Height = 13
                  Caption = 'Valor dos descontos'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label314: TLabel
                  Left = 12
                  Top = 1037
                  Width = 68
                  Height = 13
                  Caption = 'Valor da multa'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label315: TLabel
                  Left = 10
                  Top = 406
                  Width = 97
                  Height = 13
                  Caption = 'C'#243'digo da Instru'#231#227'o'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label291: TLabel
                  Left = 10
                  Top = 451
                  Width = 156
                  Height = 13
                  Caption = 'C'#243'digo Finalidade Complementar'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label292: TLabel
                  Left = 10
                  Top = 495
                  Width = 129
                  Height = 13
                  Caption = 'Tipo de compromisso (CEF)'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label316: TLabel
                  Left = 10
                  Top = 545
                  Width = 157
                  Height = 13
                  Caption = 'Par'#226'metro de Transmiss'#227'o (CEF)'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label317: TLabel
                  Left = 11
                  Top = 594
                  Width = 86
                  Height = 13
                  Caption = 'Tipo de chave PIX'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label318: TLabel
                  Left = 11
                  Top = 644
                  Width = 50
                  Height = 13
                  Caption = 'Chave PIX'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label319: TLabel
                  Left = 11
                  Top = 692
                  Width = 73
                  Height = 13
                  Caption = 'C'#243'digo do ISPB'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label320: TLabel
                  Left = 11
                  Top = 744
                  Width = 123
                  Height = 13
                  Caption = 'Complemento do Registro'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label321: TLabel
                  Left = 11
                  Top = 793
                  Width = 122
                  Height = 13
                  Caption = 'URL do PSP do recebedor'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label322: TLabel
                  Left = 11
                  Top = 845
                  Width = 176
                  Height = 13
                  Caption = 'C'#243'digo de identifica'#231#227'o do QR-CODE'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object edtPagamentosDiversosDescricaoPgto: TEdit
                  Left = 10
                  Top = 329
                  Width = 290
                  Height = 21
                  TabOrder = 7
                  Text = 'Teste transfer'#234'ncia'
                end
                object edtPagamentosDiversosCNPJPagador: TEdit
                  Left = 11
                  Top = 38
                  Width = 150
                  Height = 21
                  TabOrder = 0
                  Text = '81797239000136'
                end
                object edtPagamentosDiversosAccountHash: TEdit
                  Left = 167
                  Top = 38
                  Width = 136
                  Height = 21
                  TabOrder = 1
                  Text = 'jSz-Hm9Evi'
                end
                object edtPagamentosDiversosPagamento: TDateTimePicker
                  Left = 164
                  Top = 912
                  Width = 136
                  Height = 21
                  Date = 45384.000000000000000000
                  Time = 0.899291365742101300
                  TabOrder = 20
                end
                object edtPagamentosDiversosValorLiquido: TEdit
                  Left = 12
                  Top = 963
                  Width = 145
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 21
                  Text = '20'
                end
                object edtPagamentosDiversosTAG: TEdit
                  Left = 11
                  Top = 84
                  Width = 290
                  Height = 21
                  TabOrder = 2
                  Text = '99999'
                end
                object edtPagamentosDiversosIdentContribuinte: TEdit
                  Left = 10
                  Top = 276
                  Width = 290
                  Height = 21
                  TabOrder = 6
                  Text = '55551123'
                end
                object edtPagamentosDiversosVencimento: TDateTimePicker
                  Left = 12
                  Top = 912
                  Width = 145
                  Height = 21
                  Date = 45391.000000000000000000
                  Time = 0.899291365742101300
                  TabOrder = 19
                end
                object cboPagamentosDiversosFormaPgto: TComboBox
                  Left = 11
                  Top = 128
                  Width = 290
                  Height = 21
                  ItemIndex = 0
                  TabOrder = 3
                  Text = '01: Conta Corrente'
                  Items.Strings = (
                    '01: Conta Corrente'
                    '03: DOC'
                    '05: Poupan'#231'a'
                    '11: Tributos com c'#243'digo de barras'
                    '13: Pagamentos de concession'#225'rias'
                    '16: Tributo DARF Normal'
                    '17: Tributo Diversos'
                    '18: Tributo DARF Simples'
                    '19: IPTU/ISS/OUTROS TRIBUTOS MUNICIPAIS'
                    '21: Tributo DARJ'
                    '22: Tributo GARE SP ICMS'
                    '23: Tributo GARE SP DR'
                    '24: Tributo GARE SP ITCMD'
                    '25: IPVA'
                    '26: Licenciamento'
                    '27: DPVAT'
                    '30: T'#237'tulos de cobran'#231'a do pr'#243'prio banco'
                    '31: T'#237'tulos de cobran'#231'a de outros bancos'
                    '35: Diversos'
                    '47 (beta)'#9'PIX QRCODE'
                    '41: TED Outra Titularidade'
                    '43: TED Mesma Titularidade'
                    '45: PIX (beta)')
                end
                object edtPagamentosDiversosNomeContribuinte: TEdit
                  Left = 10
                  Top = 225
                  Width = 290
                  Height = 21
                  TabOrder = 5
                  Text = 'Teste contribuinte'
                end
                object edtPagamentosDiversosIdentificadorDiversos: TEdit
                  Left = 10
                  Top = 379
                  Width = 290
                  Height = 21
                  TabOrder = 8
                  Text = '55551123'
                end
                object GroupBox17: TGroupBox
                  Left = 13
                  Top = 1092
                  Width = 290
                  Height = 658
                  Caption = 'Benefici'#225'rio'
                  TabOrder = 26
                  object Label296: TLabel
                    Left = 13
                    Top = 22
                    Width = 39
                    Height = 13
                    Caption = 'Nome*'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                  end
                  object Label297: TLabel
                    Left = 13
                    Top = 70
                    Width = 66
                    Height = 13
                    Caption = 'CPF / CNPJ*'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                  end
                  object Label298: TLabel
                    Left = 13
                    Top = 117
                    Width = 205
                    Height = 13
                    Caption = 'C'#243'digo do banco (Lista incompleta)*'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                  end
                  object Label299: TLabel
                    Left = 13
                    Top = 165
                    Width = 52
                    Height = 13
                    Caption = 'Ag'#234'ncia*'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                  end
                  object Label300: TLabel
                    Left = 153
                    Top = 165
                    Width = 27
                    Height = 13
                    Caption = 'D'#237'gito'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label301: TLabel
                    Left = 13
                    Top = 256
                    Width = 40
                    Height = 13
                    Caption = 'Conta*'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                  end
                  object Label302: TLabel
                    Left = 153
                    Top = 256
                    Width = 27
                    Height = 13
                    Caption = 'D'#237'gito'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label303: TLabel
                    Left = 13
                    Top = 357
                    Width = 19
                    Height = 13
                    Caption = 'Rua'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label304: TLabel
                    Left = 203
                    Top = 357
                    Width = 37
                    Height = 13
                    Caption = 'N'#250'mero'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label305: TLabel
                    Left = 13
                    Top = 403
                    Width = 65
                    Height = 13
                    Caption = 'Complemento'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label306: TLabel
                    Left = 13
                    Top = 451
                    Width = 28
                    Height = 13
                    Caption = 'Bairro'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label307: TLabel
                    Left = 13
                    Top = 499
                    Width = 33
                    Height = 13
                    Caption = 'Cidade'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label308: TLabel
                    Left = 13
                    Top = 548
                    Width = 13
                    Height = 13
                    Caption = 'UF'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label309: TLabel
                    Left = 13
                    Top = 595
                    Width = 19
                    Height = 13
                    Caption = 'CEP'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label310: TLabel
                    Left = 13
                    Top = 210
                    Width = 195
                    Height = 13
                    Caption = 'Opera'#231#227'o da conta do benefici'#225'rio (CEF)'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label311: TLabel
                    Left = 13
                    Top = 306
                    Width = 138
                    Height = 13
                    Caption = 'Tipo da conta do benefici'#225'rio'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object edtPagamentosDiversosBeneficiarioNome: TEdit
                    Left = 13
                    Top = 41
                    Width = 262
                    Height = 21
                    TabOrder = 0
                    Text = 'Nome do Cliente'
                  end
                  object edtPagamentosDiversosBeneficiarioCPFCNPJ: TEdit
                    Left = 13
                    Top = 89
                    Width = 262
                    Height = 21
                    TabOrder = 1
                    Text = '32120303053'
                  end
                  object cboPagamentosDiversosBeneficiarioCodBanco: TComboBox
                    Left = 13
                    Top = 136
                    Width = 262
                    Height = 21
                    ItemIndex = 9
                    TabOrder = 2
                    Text = '341: Banco Ita'#250
                    Items.Strings = (
                      '001: Banco do Brasil'
                      '004: Banco do Nordeste do Brasil'
                      '033: Banco Santander'
                      '041: Banco Banrisul'
                      '104: Caixa Econ'#244'nima Federal'
                      '136: Banco Unicred'
                      '237: Banco Bradesco'
                      '260: Nubank'
                      '318: Banco BMG'
                      '341: Banco Ita'#250
                      '422: Banco Safra'
                      '745: Banco Citibank'
                      '748: Banco Sicredi'
                      '756: Banco Sicoob')
                  end
                  object edtPagamentosDiversosBeneficiarioAgencia: TEdit
                    Left = 17
                    Top = 184
                    Width = 130
                    Height = 21
                    TabOrder = 3
                    Text = '0123'
                  end
                  object edtPagamentosDiversosBeneficiarioAgenciaDigito: TEdit
                    Left = 153
                    Top = 184
                    Width = 124
                    Height = 21
                    TabOrder = 4
                  end
                  object edtPagamentosDiversosBeneficiarioConta: TEdit
                    Left = 13
                    Top = 275
                    Width = 130
                    Height = 21
                    TabOrder = 6
                    Text = '01234'
                  end
                  object edtPagamentosDiversosBeneficiarioContaDigito: TEdit
                    Left = 153
                    Top = 275
                    Width = 124
                    Height = 21
                    TabOrder = 7
                    Text = '9'
                  end
                  object edtPagamentosDiversosBeneficiarioRua: TEdit
                    Left = 17
                    Top = 376
                    Width = 180
                    Height = 21
                    TabOrder = 9
                  end
                  object edtPagamentosDiversosBeneficiarioRuaNumero: TEdit
                    Left = 203
                    Top = 376
                    Width = 72
                    Height = 21
                    TabOrder = 10
                  end
                  object edtPagamentosDiversosBeneficiarioComplemento: TEdit
                    Left = 13
                    Top = 422
                    Width = 262
                    Height = 21
                    TabOrder = 11
                  end
                  object edtPagamentosDiversosBeneficiarioBairro: TEdit
                    Left = 13
                    Top = 470
                    Width = 262
                    Height = 21
                    TabOrder = 12
                  end
                  object edtPagamentosDiversosBeneficiarioCidade: TEdit
                    Left = 13
                    Top = 518
                    Width = 262
                    Height = 21
                    TabOrder = 13
                  end
                  object edtPagamentosDiversosBeneficiarioUF: TEdit
                    Left = 13
                    Top = 566
                    Width = 262
                    Height = 21
                    TabOrder = 14
                  end
                  object edtPagamentosDiversosBeneficiarioCEP: TEdit
                    Left = 13
                    Top = 614
                    Width = 262
                    Height = 21
                    TabOrder = 15
                  end
                  object edtPagamentosDiversosBeneficiarioOperacaoContaBenef: TEdit
                    Left = 13
                    Top = 229
                    Width = 264
                    Height = 21
                    TabOrder = 5
                  end
                  object cboPagamentosDiversosBeneficiarioCodTipoContaBenef: TComboBox
                    Left = 13
                    Top = 325
                    Width = 262
                    Height = 21
                    TabOrder = 8
                    Items.Strings = (
                      '00: Sem Conta'
                      '01: Conta Corrente'
                      '02: Poupan'#231'a'
                      '99: Outros')
                  end
                end
                object edtPagamentosDiversosTipoPagamentoPIX: TEdit
                  Left = 10
                  Top = 174
                  Width = 290
                  Height = 21
                  TabOrder = 4
                end
                object edtPagamentosDiversosValorAbatimento: TEdit
                  Left = 164
                  Top = 963
                  Width = 145
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 22
                  Text = '0'
                end
                object edtPagamentosDiversosValorJuros: TEdit
                  Left = 12
                  Top = 1008
                  Width = 145
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 23
                end
                object edtPagamentosDiversosValorDesconto: TEdit
                  Left = 164
                  Top = 1008
                  Width = 145
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 24
                end
                object edtPagamentosDiversosValorMulta: TEdit
                  Left = 12
                  Top = 1056
                  Width = 145
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 25
                end
                object edtPagamentosDiversosCodigoInstrucao: TEdit
                  Left = 10
                  Top = 424
                  Width = 290
                  Height = 21
                  TabOrder = 9
                end
                object cboPagamentosDiversosCodFinalidadeComplementar: TComboBox
                  Left = 10
                  Top = 468
                  Width = 291
                  Height = 21
                  TabOrder = 10
                  Items.Strings = (
                    'CC'
                    'PP')
                end
                object cboPagamentosDiversosTipoCompromisso: TComboBox
                  Left = 10
                  Top = 514
                  Width = 291
                  Height = 21
                  TabOrder = 11
                  Items.Strings = (
                    '01: Pagamento a Fornecedor'
                    '02: Pagamento de Sal'#225'rios'
                    '03: Autopagamento'
                    '06: Sal'#225'rio Amplia'#231#227'o de Base'
                    '11: D'#233'bito em Conta')
                end
                object edtPagamentosDiversosParametroTransmissao: TEdit
                  Left = 10
                  Top = 564
                  Width = 290
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 12
                end
                object cboPagamentosDiversosTipoChavePix: TComboBox
                  Left = 11
                  Top = 613
                  Width = 291
                  Height = 21
                  TabOrder = 13
                  Items.Strings = (
                    '01: Telefone'
                    '02: E-mail'
                    '03: CPF/CNPJ'
                    '04: Chave Aleat'#243'ria'
                    '05: Dados Banc'#225'rios (apenas para o banco Sicredi)')
                end
                object edtPagamentosDiversosChavePIX: TEdit
                  Left = 11
                  Top = 663
                  Width = 290
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 14
                end
                object edtPagamentosDiversosCodISPB: TEdit
                  Left = 11
                  Top = 711
                  Width = 290
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 15
                end
                object cboPagamentosDiversosComplementoRegistro: TComboBox
                  Left = 11
                  Top = 763
                  Width = 291
                  Height = 21
                  TabOrder = 16
                  Items.Strings = (
                    '01: Conta corrente'
                    '02: Conta Pagamento'
                    '03: Conta Poupan'#231'a')
                end
                object edtPagamentosDiversosURLPSP: TEdit
                  Left = 11
                  Top = 812
                  Width = 290
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 17
                end
                object edtPagamentosDiversosCodIdentificacaoQR: TEdit
                  Left = 11
                  Top = 864
                  Width = 290
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 18
                end
              end
              object btnCriarPagamentoDiversos: TButton
                AlignWithMargins = True
                Left = 22
                Top = 559
                Width = 310
                Height = 25
                Margins.Left = 20
                Margins.Right = 20
                Align = alBottom
                Caption = 'Cadastrar'
                TabOrder = 1
                OnClick = btnCriarPagamentoDiversosClick
              end
            end
          end
          object Panel79: TPanel
            Left = 377
            Top = 0
            Width = 395
            Height = 595
            Align = alClient
            BevelOuter = bvNone
            TabOrder = 1
            object Panel80: TPanel
              AlignWithMargins = True
              Left = 24
              Top = 174
              Width = 347
              Height = 418
              Margins.Left = 24
              Margins.Right = 24
              Align = alClient
              TabOrder = 0
              object MemoResultPagamentoDiversos: TMemo
                Left = 1
                Top = 1
                Width = 345
                Height = 416
                Align = alClient
                TabOrder = 0
              end
            end
            object Panel81: TPanel
              AlignWithMargins = True
              Left = 24
              Top = 3
              Width = 347
              Height = 70
              Margins.Left = 24
              Margins.Right = 24
              Align = alTop
              TabOrder = 1
              object Label293: TLabel
                Left = 1
                Top = 1
                Width = 345
                Height = 13
                Align = alTop
                Alignment = taCenter
                AutoSize = False
                Caption = 'Pagamento'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitLeft = 32
                ExplicitTop = 36
                ExplicitWidth = 331
              end
              object DBGrid27: TDBGrid
                Left = 1
                Top = 14
                Width = 345
                Height = 55
                Align = alClient
                DataSource = dsPagamentosDiversosPagamento
                TabOrder = 0
                TitleFont.Charset = DEFAULT_CHARSET
                TitleFont.Color = clWindowText
                TitleFont.Height = -11
                TitleFont.Name = 'Tahoma'
                TitleFont.Style = []
              end
            end
            object Panel82: TPanel
              Left = 0
              Top = 152
              Width = 395
              Height = 19
              Align = alTop
              BevelOuter = bvNone
              TabOrder = 2
              DesignSize = (
                395
                19)
              object Label294: TLabel
                Left = 24
                Top = 3
                Width = 355
                Height = 13
                Alignment = taCenter
                Anchors = [akLeft, akTop, akRight]
                AutoSize = False
                Caption = 'Json Result'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitWidth = 331
              end
            end
            object Panel83: TPanel
              AlignWithMargins = True
              Left = 24
              Top = 79
              Width = 347
              Height = 70
              Margins.Left = 24
              Margins.Right = 24
              Align = alTop
              TabOrder = 3
              object Label295: TLabel
                Left = 1
                Top = 1
                Width = 345
                Height = 13
                Align = alTop
                Alignment = taCenter
                AutoSize = False
                Caption = 'TAGS'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitLeft = 32
                ExplicitTop = 36
                ExplicitWidth = 331
              end
              object DBGrid28: TDBGrid
                Left = 1
                Top = 14
                Width = 345
                Height = 55
                Margins.Left = 10
                Margins.Top = 10
                Margins.Right = 10
                Margins.Bottom = 10
                Align = alClient
                DataSource = dsPagamentosDiversosTAG
                TabOrder = 0
                TitleFont.Charset = DEFAULT_CHARSET
                TitleFont.Color = clWindowText
                TitleFont.Height = -11
                TitleFont.Name = 'Tahoma'
                TitleFont.Style = []
              end
            end
          end
        end
      end
    end
    object TabSheet16: TTabSheet
      Caption = 'Pagamentos em lote'
      ImageIndex = 4
      object PageControl3: TPageControl
        Left = 0
        Top = 0
        Width = 780
        Height = 623
        ActivePage = TabSheet19
        Align = alClient
        TabOrder = 0
        object TabSheet19: TTabSheet
          Caption = 'Geral'
          ImageIndex = 2
          object Panel98: TPanel
            Left = 0
            Top = 0
            Width = 377
            Height = 595
            Align = alLeft
            BevelOuter = bvNone
            TabOrder = 0
            object GroupBox22: TGroupBox
              AlignWithMargins = True
              Left = 20
              Top = 3
              Width = 354
              Height = 589
              Margins.Left = 20
              Align = alClient
              Caption = 'Dados'
              TabOrder = 0
              object Label405: TLabel
                Left = 19
                Top = 27
                Width = 133
                Height = 13
                Caption = 'CPF / CNPJ do Pagador*'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object Label406: TLabel
                Left = 19
                Top = 79
                Width = 47
                Height = 13
                Caption = 'Unique ID'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object edtPagamentosLoteCNPJPagador: TEdit
                Left = 18
                Top = 46
                Width = 151
                Height = 21
                TabOrder = 0
                Text = '81797239000136'
              end
              object btnConsultarPagamentoLote: TButton
                Left = 18
                Top = 143
                Width = 270
                Height = 25
                Caption = 'Consultar'
                TabOrder = 1
                OnClick = btnConsultarPagamentoLoteClick
              end
              object edtPagamentosLoteUniqueID: TEdit
                Left = 18
                Top = 98
                Width = 270
                Height = 21
                TabOrder = 2
                Text = '0f1388d0-c93a-4e34-a787-aff3aeefed3c'
              end
            end
          end
          object Panel99: TPanel
            Left = 377
            Top = 0
            Width = 395
            Height = 595
            Align = alClient
            BevelOuter = bvNone
            TabOrder = 1
            object Panel100: TPanel
              AlignWithMargins = True
              Left = 24
              Top = 376
              Width = 347
              Height = 216
              Margins.Left = 24
              Margins.Right = 24
              Align = alClient
              TabOrder = 0
              object MemoResultPagamentoConsultaLote: TMemo
                Left = 1
                Top = 1
                Width = 345
                Height = 214
                Align = alClient
                TabOrder = 0
              end
            end
            object Panel101: TPanel
              AlignWithMargins = True
              Left = 24
              Top = 3
              Width = 347
              Height = 120
              Margins.Left = 24
              Margins.Right = 24
              Align = alTop
              TabOrder = 1
              object Label407: TLabel
                Left = 1
                Top = 1
                Width = 345
                Height = 13
                Align = alTop
                Alignment = taCenter
                AutoSize = False
                Caption = 'Pagamento'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitLeft = 32
                ExplicitTop = 36
                ExplicitWidth = 331
              end
              object DBGrid35: TDBGrid
                Left = 1
                Top = 14
                Width = 345
                Height = 105
                Align = alClient
                DataSource = dsPagamentosConsultaLotePagamento
                TabOrder = 0
                TitleFont.Charset = DEFAULT_CHARSET
                TitleFont.Color = clWindowText
                TitleFont.Height = -11
                TitleFont.Name = 'Tahoma'
                TitleFont.Style = []
              end
            end
            object Panel102: TPanel
              Left = 0
              Top = 354
              Width = 395
              Height = 19
              Align = alTop
              BevelOuter = bvNone
              TabOrder = 2
              DesignSize = (
                395
                19)
              object Label408: TLabel
                Left = 24
                Top = 3
                Width = 299
                Height = 13
                Alignment = taCenter
                Anchors = [akLeft, akTop, akRight]
                AutoSize = False
                Caption = 'Json Result'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitWidth = 331
              end
            end
            object Panel103: TPanel
              AlignWithMargins = True
              Left = 24
              Top = 129
              Width = 347
              Height = 70
              Margins.Left = 24
              Margins.Right = 24
              Align = alTop
              TabOrder = 3
              object Label409: TLabel
                Left = 1
                Top = 1
                Width = 345
                Height = 13
                Align = alTop
                Alignment = taCenter
                AutoSize = False
                Caption = 'Benefici'#225'rio'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitLeft = 32
                ExplicitTop = 36
                ExplicitWidth = 331
              end
              object DBGrid36: TDBGrid
                Left = 1
                Top = 14
                Width = 345
                Height = 55
                Margins.Left = 10
                Margins.Top = 10
                Margins.Right = 10
                Margins.Bottom = 10
                Align = alClient
                DataSource = dsPagamentosConsultaLoteBeneficiario
                TabOrder = 0
                TitleFont.Charset = DEFAULT_CHARSET
                TitleFont.Color = clWindowText
                TitleFont.Height = -11
                TitleFont.Name = 'Tahoma'
                TitleFont.Style = []
              end
            end
            object Panel104: TPanel
              AlignWithMargins = True
              Left = 24
              Top = 205
              Width = 347
              Height = 70
              Margins.Left = 24
              Margins.Right = 24
              Align = alTop
              TabOrder = 4
              object Label410: TLabel
                Left = 1
                Top = 1
                Width = 345
                Height = 13
                Align = alTop
                Alignment = taCenter
                AutoSize = False
                Caption = 'Ocorr'#234'ncias'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitLeft = 32
                ExplicitTop = 36
                ExplicitWidth = 331
              end
              object DBGrid37: TDBGrid
                Left = 1
                Top = 14
                Width = 345
                Height = 55
                Margins.Left = 10
                Margins.Top = 10
                Margins.Right = 10
                Margins.Bottom = 10
                Align = alClient
                DataSource = dsPagamentosConsultaLoteOcorrencias
                TabOrder = 0
                TitleFont.Charset = DEFAULT_CHARSET
                TitleFont.Color = clWindowText
                TitleFont.Height = -11
                TitleFont.Name = 'Tahoma'
                TitleFont.Style = []
              end
            end
            object Panel105: TPanel
              AlignWithMargins = True
              Left = 24
              Top = 281
              Width = 347
              Height = 70
              Margins.Left = 24
              Margins.Right = 24
              Align = alTop
              TabOrder = 5
              object Label411: TLabel
                Left = 1
                Top = 1
                Width = 345
                Height = 13
                Align = alTop
                Alignment = taCenter
                AutoSize = False
                Caption = 'TAGS'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitLeft = 32
                ExplicitTop = 36
                ExplicitWidth = 331
              end
              object DBGrid38: TDBGrid
                Left = 1
                Top = 14
                Width = 345
                Height = 55
                Margins.Left = 10
                Margins.Top = 10
                Margins.Right = 10
                Margins.Bottom = 10
                Align = alClient
                DataSource = dsPagamentosConsultaLoteTAG
                TabOrder = 0
                TitleFont.Charset = DEFAULT_CHARSET
                TitleFont.Color = clWindowText
                TitleFont.Height = -11
                TitleFont.Name = 'Tahoma'
                TitleFont.Style = []
              end
            end
          end
        end
        object TabSheet17: TTabSheet
          Caption = 'Sal'#225'rios'
          object Panel84: TPanel
            Left = 0
            Top = 0
            Width = 377
            Height = 595
            Align = alLeft
            BevelOuter = bvNone
            TabOrder = 0
            object GroupBox18: TGroupBox
              AlignWithMargins = True
              Left = 20
              Top = 3
              Width = 354
              Height = 589
              Margins.Left = 20
              Align = alClient
              Caption = 'Dados'
              TabOrder = 0
              object ScrollBox11: TScrollBox
                AlignWithMargins = True
                Left = 5
                Top = 18
                Width = 344
                Height = 535
                VertScrollBar.Position = 866
                Align = alClient
                BevelInner = bvNone
                BevelOuter = bvNone
                BorderStyle = bsNone
                ParentBackground = True
                TabOrder = 0
                object Label323: TLabel
                  Left = 13
                  Top = -753
                  Width = 128
                  Height = 13
                  Caption = 'Forma de Pagamento*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label324: TLabel
                  Left = 13
                  Top = -711
                  Width = 118
                  Height = 13
                  Caption = 'Descri'#231#227'o do Pagamento'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label325: TLabel
                  Left = 13
                  Top = -847
                  Width = 133
                  Height = 13
                  Caption = 'CPF / CNPJ do Pagador*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label326: TLabel
                  Left = 13
                  Top = -661
                  Width = 121
                  Height = 13
                  Caption = 'Data do Vencimento*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label327: TLabel
                  Left = 13
                  Top = -615
                  Width = 121
                  Height = 13
                  Caption = 'Valor do pagamento*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label328: TLabel
                  Left = 167
                  Top = -847
                  Width = 84
                  Height = 13
                  Caption = 'Account Hash*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label329: TLabel
                  Left = 167
                  Top = -661
                  Width = 119
                  Height = 13
                  Caption = 'Data do Pagamento*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label330: TLabel
                  Left = 167
                  Top = -615
                  Width = 87
                  Height = 13
                  Caption = 'Valor do Desconto'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label331: TLabel
                  Left = 13
                  Top = -570
                  Width = 73
                  Height = 13
                  Caption = 'Valor dos Juros'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label332: TLabel
                  Left = 167
                  Top = -525
                  Width = 64
                  Height = 13
                  Caption = 'Valor Nominal'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label333: TLabel
                  Left = 14
                  Top = -476
                  Width = 157
                  Height = 13
                  Caption = 'C'#243'digo da c'#226'mara centralizadora'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label334: TLabel
                  Left = 13
                  Top = -297
                  Width = 172
                  Height = 13
                  Caption = 'Per'#237'odo ou Dia de Vencimento (CEF)'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label335: TLabel
                  Left = 14
                  Top = -249
                  Width = 129
                  Height = 13
                  Caption = 'Tipo de compromisso (CEF)'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label336: TLabel
                  Left = 14
                  Top = -198
                  Width = 157
                  Height = 13
                  Caption = 'Par'#226'metro de Transmiss'#227'o (CEF)'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label337: TLabel
                  Left = 13
                  Top = -801
                  Width = 119
                  Height = 13
                  Caption = 'Identificador Local (TAG)'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label338: TLabel
                  Left = 167
                  Top = -570
                  Width = 97
                  Height = 13
                  Caption = 'Valor do Abatimento'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label339: TLabel
                  Left = 14
                  Top = -525
                  Width = 68
                  Height = 13
                  Caption = 'Valor da Multa'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label340: TLabel
                  Left = 13
                  Top = -429
                  Width = 97
                  Height = 13
                  Caption = 'C'#243'digo da Instru'#231#227'o'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label341: TLabel
                  Left = 14
                  Top = -386
                  Width = 156
                  Height = 13
                  Caption = 'C'#243'digo Finalidade Complementar'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label342: TLabel
                  Left = 13
                  Top = -342
                  Width = 146
                  Height = 13
                  Caption = 'Indicador Forma Parcelamento'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label343: TLabel
                  Left = 14
                  Top = -154
                  Width = 197
                  Height = 13
                  Caption = 'Op'#231#245'es de transfer'#234'ncia (SICOOB / CEF)'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object edtPagamentosSalarioLoteDescricaoPgto: TEdit
                  Left = 13
                  Top = -692
                  Width = 290
                  Height = 21
                  TabOrder = 4
                  Text = 'Teste transfer'#234'ncia'
                end
                object edtPagamentosSalarioLoteCNPJPagador: TEdit
                  Left = 11
                  Top = -828
                  Width = 150
                  Height = 21
                  TabOrder = 0
                  Text = '81797239000136'
                end
                object cboPagamentosSalarioLoteFormaPgto: TComboBox
                  Left = 13
                  Top = -738
                  Width = 290
                  Height = 21
                  ItemIndex = 1
                  TabOrder = 3
                  Text = '03: DOC'
                  Items.Strings = (
                    '01: Conta Corrente'
                    '03: DOC'
                    '05: Poupan'#231'a'
                    '11: Tributos com c'#243'digo de barras'
                    '13: Pagamentos de concession'#225'rias'
                    '16: Tributo DARF Normal'
                    '17: Tributo GPS'
                    '18: Tributo DARF Simples'
                    '19: IPTU/ISS/OUTROS TRIBUTOS MUNICIPAIS'
                    '21: Tributo DARJ'
                    '22: Tributo GARE SP ICMS'
                    '23: Tributo GARE SP DR'
                    '24: Tributo GARE SP ITCMD'
                    '25: IPVA'
                    '26: Licenciamento'
                    '27: DPVAT'
                    '30: T'#237'tulos de cobran'#231'a do pr'#243'prio banco'
                    '31: T'#237'tulos de cobran'#231'a de outros bancos'
                    '47 (beta)'#9'PIX QRCODE'
                    '41: TED Outra Titularidade'
                    '43: TED Mesma Titularidade'
                    '45: PIX (beta)')
                end
                object edtPagamentosSalarioLoteAccountHash: TEdit
                  Left = 167
                  Top = -828
                  Width = 136
                  Height = 21
                  TabOrder = 1
                  Text = 'jSz-Hm9Evi'
                end
                object edtPagamentosSalarioLoteVencimento: TDateTimePicker
                  Left = 14
                  Top = -642
                  Width = 127
                  Height = 21
                  Date = 45391.000000000000000000
                  Time = 0.899291365742101300
                  TabOrder = 5
                end
                object edtPagamentosSalarioLotePagamento: TDateTimePicker
                  Left = 167
                  Top = -642
                  Width = 136
                  Height = 21
                  Date = 45384.000000000000000000
                  Time = 0.899291365742101300
                  TabOrder = 6
                end
                object edtPagamentosSalarioLoteValorTransferencia: TEdit
                  Left = 11
                  Top = -596
                  Width = 150
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 7
                  Text = '20'
                end
                object edtPagamentosSalarioLoteValorDesconto: TEdit
                  Left = 167
                  Top = -596
                  Width = 136
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 8
                  Text = '0'
                end
                object edtPagamentosSalarioLoteValorJuros: TEdit
                  Left = 13
                  Top = -551
                  Width = 150
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 9
                  Text = '0'
                end
                object edtPagamentosSalarioLoteValorNominal: TEdit
                  Left = 167
                  Top = -506
                  Width = 136
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 12
                  Text = '20'
                end
                object edtPagamentosSalarioLoteCodigoInstrucao: TEdit
                  Left = 13
                  Top = -412
                  Width = 290
                  Height = 21
                  TabOrder = 14
                end
                object edtPagamentosSalarioLotePeriodoDiaVenc: TEdit
                  Left = 13
                  Top = -280
                  Width = 290
                  Height = 21
                  TabOrder = 17
                end
                object cboPagamentosSalarioLoteTipoCompromisso: TComboBox
                  Left = 14
                  Top = -230
                  Width = 291
                  Height = 21
                  TabOrder = 18
                  Items.Strings = (
                    '01: Pagamento a Fornecedor'
                    '02: Pagamento de Sal'#225'rios'
                    '03: Autopagamento'
                    '06: Sal'#225'rio Amplia'#231#227'o de Base'
                    '11: D'#233'bito em Conta')
                end
                object edtPagamentosSalarioLoteParametroTransmissao: TEdit
                  Left = 14
                  Top = -179
                  Width = 290
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 19
                end
                object GroupBox19: TGroupBox
                  Left = 14
                  Top = -95
                  Width = 290
                  Height = 658
                  Caption = 'Benefici'#225'rio'
                  TabOrder = 20
                  object Label344: TLabel
                    Left = 13
                    Top = 22
                    Width = 39
                    Height = 13
                    Caption = 'Nome*'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                  end
                  object Label345: TLabel
                    Left = 13
                    Top = 70
                    Width = 66
                    Height = 13
                    Caption = 'CPF / CNPJ*'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                  end
                  object Label346: TLabel
                    Left = 13
                    Top = 117
                    Width = 205
                    Height = 13
                    Caption = 'C'#243'digo do banco (Lista incompleta)*'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                  end
                  object Label347: TLabel
                    Left = 13
                    Top = 165
                    Width = 52
                    Height = 13
                    Caption = 'Ag'#234'ncia*'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                  end
                  object Label348: TLabel
                    Left = 153
                    Top = 165
                    Width = 27
                    Height = 13
                    Caption = 'D'#237'gito'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label349: TLabel
                    Left = 13
                    Top = 256
                    Width = 40
                    Height = 13
                    Caption = 'Conta*'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                  end
                  object Label350: TLabel
                    Left = 153
                    Top = 256
                    Width = 27
                    Height = 13
                    Caption = 'D'#237'gito'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label351: TLabel
                    Left = 13
                    Top = 357
                    Width = 19
                    Height = 13
                    Caption = 'Rua'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label352: TLabel
                    Left = 203
                    Top = 357
                    Width = 37
                    Height = 13
                    Caption = 'N'#250'mero'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label353: TLabel
                    Left = 13
                    Top = 403
                    Width = 65
                    Height = 13
                    Caption = 'Complemento'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label354: TLabel
                    Left = 13
                    Top = 451
                    Width = 28
                    Height = 13
                    Caption = 'Bairro'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label355: TLabel
                    Left = 13
                    Top = 499
                    Width = 33
                    Height = 13
                    Caption = 'Cidade'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label356: TLabel
                    Left = 13
                    Top = 548
                    Width = 13
                    Height = 13
                    Caption = 'UF'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label357: TLabel
                    Left = 13
                    Top = 595
                    Width = 19
                    Height = 13
                    Caption = 'CEP'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label358: TLabel
                    Left = 13
                    Top = 210
                    Width = 195
                    Height = 13
                    Caption = 'Opera'#231#227'o da conta do benefici'#225'rio (CEF)'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label359: TLabel
                    Left = 13
                    Top = 306
                    Width = 138
                    Height = 13
                    Caption = 'Tipo da conta do benefici'#225'rio'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object edtPagamentosSalarioLoteBeneficiarioNome: TEdit
                    Left = 13
                    Top = 41
                    Width = 262
                    Height = 21
                    TabOrder = 0
                    Text = 'Nome do Cliente'
                  end
                  object edtPagamentosSalarioLoteBeneficiarioCPFCNPJ: TEdit
                    Left = 13
                    Top = 89
                    Width = 262
                    Height = 21
                    TabOrder = 1
                    Text = '32120303053'
                  end
                  object cboPagamentosSalarioLoteBeneficiarioCodBanco: TComboBox
                    Left = 13
                    Top = 136
                    Width = 262
                    Height = 21
                    ItemIndex = 9
                    TabOrder = 2
                    Text = '341: Banco Ita'#250
                    Items.Strings = (
                      '001: Banco do Brasil'
                      '004: Banco do Nordeste do Brasil'
                      '033: Banco Santander'
                      '041: Banco Banrisul'
                      '104: Caixa Econ'#244'nima Federal'
                      '136: Banco Unicred'
                      '237: Banco Bradesco'
                      '260: Nubank'
                      '318: Banco BMG'
                      '341: Banco Ita'#250
                      '422: Banco Safra'
                      '745: Banco Citibank'
                      '748: Banco Sicredi'
                      '756: Banco Sicoob')
                  end
                  object edtPagamentosSalarioLoteBeneficiarioAgencia: TEdit
                    Left = 17
                    Top = 184
                    Width = 130
                    Height = 21
                    TabOrder = 3
                    Text = '0123'
                  end
                  object edtPagamentosSalarioLoteBeneficiarioAgenciaDigito: TEdit
                    Left = 153
                    Top = 184
                    Width = 124
                    Height = 21
                    TabOrder = 4
                  end
                  object edtPagamentosSalarioLoteBeneficiarioConta: TEdit
                    Left = 13
                    Top = 275
                    Width = 130
                    Height = 21
                    TabOrder = 6
                    Text = '01234'
                  end
                  object edtPagamentosSalarioLoteBeneficiarioContaDigito: TEdit
                    Left = 153
                    Top = 275
                    Width = 124
                    Height = 21
                    TabOrder = 7
                    Text = '9'
                  end
                  object edtPagamentosSalarioLoteBeneficiarioRua: TEdit
                    Left = 13
                    Top = 376
                    Width = 180
                    Height = 21
                    TabOrder = 9
                  end
                  object edtPagamentosSalarioLoteBeneficiarioRuaNumero: TEdit
                    Left = 203
                    Top = 376
                    Width = 72
                    Height = 21
                    TabOrder = 10
                  end
                  object edtPagamentosSalarioLoteBeneficiarioComplemento: TEdit
                    Left = 13
                    Top = 422
                    Width = 262
                    Height = 21
                    TabOrder = 11
                  end
                  object edtPagamentosSalarioLoteBeneficiarioBairro: TEdit
                    Left = 13
                    Top = 470
                    Width = 262
                    Height = 21
                    TabOrder = 12
                  end
                  object edtPagamentosSalarioLoteBeneficiarioCidade: TEdit
                    Left = 13
                    Top = 518
                    Width = 262
                    Height = 21
                    TabOrder = 13
                  end
                  object edtPagamentosSalarioLoteBeneficiarioUF: TEdit
                    Left = 13
                    Top = 566
                    Width = 262
                    Height = 21
                    TabOrder = 14
                  end
                  object edtPagamentosSalarioLoteBeneficiarioCEP: TEdit
                    Left = 13
                    Top = 614
                    Width = 262
                    Height = 21
                    TabOrder = 15
                  end
                  object edtPagamentosSalarioLoteBeneficiarioOperacaoContaBenef: TEdit
                    Left = 13
                    Top = 229
                    Width = 264
                    Height = 21
                    TabOrder = 5
                  end
                  object cboPagamentosSalarioLoteBeneficiarioCodTipoContaBenef: TComboBox
                    Left = 13
                    Top = 325
                    Width = 262
                    Height = 21
                    TabOrder = 8
                    Items.Strings = (
                      '00: Sem Conta'
                      '01: Conta Corrente'
                      '02: Poupan'#231'a'
                      '99: Outros')
                  end
                end
                object edtPagamentosSalarioLoteTAG: TEdit
                  Left = 13
                  Top = -782
                  Width = 290
                  Height = 21
                  TabOrder = 2
                  Text = '99999'
                end
                object edtPagamentosSalarioLoteValorAbatimento: TEdit
                  Left = 167
                  Top = -551
                  Width = 136
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 10
                  Text = '0'
                end
                object edtPagamentosSalarioLoteValorMulta: TEdit
                  Left = 14
                  Top = -506
                  Width = 147
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 11
                  Text = '0'
                end
                object cboPagamentosSalarioLoteCodCamara: TComboBox
                  Left = 14
                  Top = -456
                  Width = 291
                  Height = 21
                  TabOrder = 13
                  Items.Strings = (
                    '0: Cr'#233'dito em Conta'
                    '1: Finalidade TED'
                    '2: Finalidade DOC e OP'
                    '3: TED STR'
                    '4: Boleted/ISPB'
                    '5: TED (STR/CIP) ISPB')
                end
                object cboPagamentosSalarioLoteCodFinalidadeComplementar: TComboBox
                  Left = 14
                  Top = -369
                  Width = 291
                  Height = 21
                  TabOrder = 15
                  Items.Strings = (
                    'CC'
                    'PP')
                end
                object cboPagamentosSalarioLoteCodIndicadorFormaPag: TComboBox
                  Left = 13
                  Top = -325
                  Width = 291
                  Height = 21
                  TabOrder = 16
                  Items.Strings = (
                    '1: Data Fixa'
                    '2: Periodicamente'
                    '3: Dia '#218'til')
                end
                object cboPagamentosSalarioLoteBeneficiarioCodOpTransf: TComboBox
                  Left = 14
                  Top = -135
                  Width = 291
                  Height = 21
                  TabOrder = 21
                  Items.Strings = (
                    '01: Cr'#233'dito em Conta'
                    '02: Pagamento de Aluguel/Condom'#237'nio'
                    '03: Pagamento de Duplicata/T'#237'tulos'
                    '04: Pagamento de Dividendos'
                    '05: Pagamento de Mensalidade Escolar'
                    '06: Pagamento de Sal'#225'rios'
                    '07: Pagamento a Fornecedores'
                    '08: Opera'#231#245'es de C'#226'mbios/Fundos/Bolsa de Valores'
                    '09: Repasse de Arrecada'#231#227'o/Pagamento de Tributos'
                    '10: Transfer'#234'ncia Internacional em Real'
                    '11: DOC para Poupan'#231'a'
                    '12: DOC para Dep'#243'sito Judicial'
                    '13: Outros'
                    '16: Pagamento de bolsa aux'#237'lio'
                    '17: Remunera'#231#227'o '#224' cooperado'
                    '18: Pagamento de honor'#225'rios'
                    '19: Pagamento de prebenda (Remunera'#231#227'o a padres e sacerdotes)')
                end
              end
              object btnCriarPagamentoSalarioLote: TButton
                AlignWithMargins = True
                Left = 22
                Top = 559
                Width = 310
                Height = 25
                Margins.Left = 20
                Margins.Right = 20
                Align = alBottom
                Caption = 'Cadastrar'
                TabOrder = 1
                OnClick = btnCriarPagamentoSalarioLoteClick
              end
            end
          end
          object Panel85: TPanel
            Left = 377
            Top = 0
            Width = 395
            Height = 595
            Align = alClient
            BevelOuter = bvNone
            TabOrder = 1
            object Panel86: TPanel
              AlignWithMargins = True
              Left = 24
              Top = 376
              Width = 347
              Height = 216
              Margins.Left = 24
              Margins.Right = 24
              Align = alClient
              TabOrder = 0
              object MemoResultPagamentoSalariosLote: TMemo
                Left = 1
                Top = 1
                Width = 345
                Height = 214
                Align = alClient
                TabOrder = 0
              end
            end
            object Panel87: TPanel
              AlignWithMargins = True
              Left = 24
              Top = 79
              Width = 347
              Height = 120
              Margins.Left = 24
              Margins.Right = 24
              Align = alTop
              TabOrder = 1
              object Label360: TLabel
                Left = 1
                Top = 1
                Width = 345
                Height = 13
                Align = alTop
                Alignment = taCenter
                AutoSize = False
                Caption = 'Pagamento'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitLeft = 32
                ExplicitTop = 36
                ExplicitWidth = 331
              end
              object DBGrid29: TDBGrid
                Left = 1
                Top = 14
                Width = 345
                Height = 105
                Align = alClient
                DataSource = dsPagamentosSalarioLotePagamento
                TabOrder = 0
                TitleFont.Charset = DEFAULT_CHARSET
                TitleFont.Color = clWindowText
                TitleFont.Height = -11
                TitleFont.Name = 'Tahoma'
                TitleFont.Style = []
              end
            end
            object Panel88: TPanel
              Left = 0
              Top = 354
              Width = 395
              Height = 19
              Align = alTop
              BevelOuter = bvNone
              TabOrder = 2
              DesignSize = (
                395
                19)
              object Label361: TLabel
                Left = 24
                Top = 3
                Width = 355
                Height = 13
                Alignment = taCenter
                Anchors = [akLeft, akTop, akRight]
                AutoSize = False
                Caption = 'Json Result'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitWidth = 331
              end
            end
            object Panel89: TPanel
              AlignWithMargins = True
              Left = 24
              Top = 205
              Width = 347
              Height = 70
              Margins.Left = 24
              Margins.Right = 24
              Align = alTop
              TabOrder = 3
              object Label362: TLabel
                Left = 1
                Top = 1
                Width = 345
                Height = 13
                Align = alTop
                Alignment = taCenter
                AutoSize = False
                Caption = 'Benefici'#225'rio'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitLeft = 32
                ExplicitTop = 36
                ExplicitWidth = 331
              end
              object DBGrid30: TDBGrid
                Left = 1
                Top = 14
                Width = 345
                Height = 55
                Margins.Left = 10
                Margins.Top = 10
                Margins.Right = 10
                Margins.Bottom = 10
                Align = alClient
                DataSource = dsPagamentosSalarioLoteBeneficiario
                TabOrder = 0
                TitleFont.Charset = DEFAULT_CHARSET
                TitleFont.Color = clWindowText
                TitleFont.Height = -11
                TitleFont.Name = 'Tahoma'
                TitleFont.Style = []
              end
            end
            object Panel90: TPanel
              AlignWithMargins = True
              Left = 24
              Top = 281
              Width = 347
              Height = 70
              Margins.Left = 24
              Margins.Right = 24
              Align = alTop
              TabOrder = 4
              object Label363: TLabel
                Left = 1
                Top = 1
                Width = 345
                Height = 13
                Align = alTop
                Alignment = taCenter
                AutoSize = False
                Caption = 'TAGS'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitLeft = 32
                ExplicitTop = 36
                ExplicitWidth = 331
              end
              object DBGrid31: TDBGrid
                Left = 1
                Top = 14
                Width = 345
                Height = 55
                Margins.Left = 10
                Margins.Top = 10
                Margins.Right = 10
                Margins.Bottom = 10
                Align = alClient
                DataSource = dsPagamentosSalarioLoteTAG
                TabOrder = 0
                TitleFont.Charset = DEFAULT_CHARSET
                TitleFont.Color = clWindowText
                TitleFont.Height = -11
                TitleFont.Name = 'Tahoma'
                TitleFont.Style = []
              end
            end
            object Panel106: TPanel
              AlignWithMargins = True
              Left = 24
              Top = 3
              Width = 347
              Height = 70
              Margins.Left = 24
              Margins.Right = 24
              Align = alTop
              TabOrder = 5
              object Label412: TLabel
                Left = 1
                Top = 1
                Width = 345
                Height = 13
                Align = alTop
                Alignment = taCenter
                AutoSize = False
                Caption = 'Resposta'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitLeft = 32
                ExplicitTop = 36
                ExplicitWidth = 331
              end
              object DBGrid39: TDBGrid
                Left = 1
                Top = 14
                Width = 345
                Height = 55
                Margins.Left = 10
                Margins.Top = 10
                Margins.Right = 10
                Margins.Bottom = 10
                Align = alClient
                DataSource = dsPagamentosSalarioLoteResposta
                TabOrder = 0
                TitleFont.Charset = DEFAULT_CHARSET
                TitleFont.Color = clWindowText
                TitleFont.Height = -11
                TitleFont.Name = 'Tahoma'
                TitleFont.Style = []
              end
            end
          end
        end
        object TabSheet18: TTabSheet
          Caption = 'Transfer'#234'ncia banc'#225'ria'
          ImageIndex = 1
          object Panel91: TPanel
            Left = 0
            Top = 0
            Width = 377
            Height = 595
            Align = alLeft
            BevelOuter = bvNone
            TabOrder = 0
            object GroupBox20: TGroupBox
              AlignWithMargins = True
              Left = 20
              Top = 3
              Width = 354
              Height = 589
              Margins.Left = 20
              Align = alClient
              Caption = 'Dados'
              TabOrder = 0
              object ScrollBox12: TScrollBox
                AlignWithMargins = True
                Left = 5
                Top = 18
                Width = 344
                Height = 535
                Align = alClient
                BevelInner = bvNone
                BevelOuter = bvNone
                BorderStyle = bsNone
                ParentBackground = True
                TabOrder = 0
                object Label364: TLabel
                  Left = 13
                  Top = 113
                  Width = 128
                  Height = 13
                  Caption = 'Forma de Pagamento*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label365: TLabel
                  Left = 13
                  Top = 155
                  Width = 118
                  Height = 13
                  Caption = 'Descri'#231#227'o do Pagamento'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label366: TLabel
                  Left = 13
                  Top = 19
                  Width = 133
                  Height = 13
                  Caption = 'CPF / CNPJ do Pagador*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label367: TLabel
                  Left = 13
                  Top = 205
                  Width = 96
                  Height = 13
                  Caption = 'Data do Vencimento'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label368: TLabel
                  Left = 13
                  Top = 251
                  Width = 132
                  Height = 13
                  Caption = 'Valor da transfer'#234'ncia*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label369: TLabel
                  Left = 167
                  Top = 19
                  Width = 84
                  Height = 13
                  Caption = 'Account Hash*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label370: TLabel
                  Left = 167
                  Top = 205
                  Width = 95
                  Height = 13
                  Caption = 'Data do Pagamento'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label371: TLabel
                  Left = 167
                  Top = 251
                  Width = 87
                  Height = 13
                  Caption = 'Valor do Desconto'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label372: TLabel
                  Left = 13
                  Top = 296
                  Width = 73
                  Height = 13
                  Caption = 'Valor dos Juros'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label373: TLabel
                  Left = 167
                  Top = 341
                  Width = 64
                  Height = 13
                  Caption = 'Valor Nominal'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label374: TLabel
                  Left = 14
                  Top = 390
                  Width = 157
                  Height = 13
                  Caption = 'C'#243'digo da c'#226'mara centralizadora'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label375: TLabel
                  Left = 13
                  Top = 569
                  Width = 172
                  Height = 13
                  Caption = 'Per'#237'odo ou Dia de Vencimento (CEF)'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label376: TLabel
                  Left = 14
                  Top = 617
                  Width = 129
                  Height = 13
                  Caption = 'Tipo de compromisso (CEF)'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label377: TLabel
                  Left = 14
                  Top = 668
                  Width = 157
                  Height = 13
                  Caption = 'Par'#226'metro de Transmiss'#227'o (CEF)'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label378: TLabel
                  Left = 13
                  Top = 65
                  Width = 119
                  Height = 13
                  Caption = 'Identificador Local (TAG)'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label379: TLabel
                  Left = 167
                  Top = 296
                  Width = 97
                  Height = 13
                  Caption = 'Valor do Abatimento'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label380: TLabel
                  Left = 14
                  Top = 341
                  Width = 68
                  Height = 13
                  Caption = 'Valor da Multa'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label381: TLabel
                  Left = 13
                  Top = 437
                  Width = 97
                  Height = 13
                  Caption = 'C'#243'digo da Instru'#231#227'o'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label382: TLabel
                  Left = 14
                  Top = 480
                  Width = 156
                  Height = 13
                  Caption = 'C'#243'digo Finalidade Complementar'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label383: TLabel
                  Left = 13
                  Top = 524
                  Width = 146
                  Height = 13
                  Caption = 'Indicador Forma Parcelamento'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object edtPagamentosTransferenciaLoteDescricaoPgto: TEdit
                  Left = 13
                  Top = 174
                  Width = 290
                  Height = 21
                  TabOrder = 4
                  Text = 'Teste transfer'#234'ncia'
                end
                object edtPagamentosTransferenciaLoteCNPJPagador: TEdit
                  Left = 11
                  Top = 38
                  Width = 150
                  Height = 21
                  TabOrder = 0
                  Text = '81797239000136'
                end
                object cboPagamentosTransferenciaLoteFormaPgto: TComboBox
                  Left = 13
                  Top = 128
                  Width = 290
                  Height = 21
                  ItemIndex = 1
                  TabOrder = 3
                  Text = '03: DOC'
                  Items.Strings = (
                    '01: Conta Corrente'
                    '03: DOC'
                    '05: Poupan'#231'a'
                    '11: Tributos com c'#243'digo de barras'
                    '13: Pagamentos de concession'#225'rias'
                    '16: Tributo DARF Normal'
                    '17: Tributo GPS'
                    '18: Tributo DARF Simples'
                    '19: IPTU/ISS/OUTROS TRIBUTOS MUNICIPAIS'
                    '21: Tributo DARJ'
                    '22: Tributo GARE SP ICMS'
                    '23: Tributo GARE SP DR'
                    '24: Tributo GARE SP ITCMD'
                    '25: IPVA'
                    '26: Licenciamento'
                    '27: DPVAT'
                    '30: T'#237'tulos de cobran'#231'a do pr'#243'prio banco'
                    '31: T'#237'tulos de cobran'#231'a de outros bancos'
                    '47 (beta)'#9'PIX QRCODE'
                    '41: TED Outra Titularidade'
                    '43: TED Mesma Titularidade'
                    '45: PIX (beta)')
                end
                object edtPagamentosTransferenciaLoteAccountHash: TEdit
                  Left = 167
                  Top = 38
                  Width = 136
                  Height = 21
                  TabOrder = 1
                  Text = 'jSz-Hm9Evi'
                end
                object edtPagamentosTransferenciaLoteVencimento: TDateTimePicker
                  Left = 14
                  Top = 224
                  Width = 127
                  Height = 21
                  Date = 45391.000000000000000000
                  Time = 0.899291365742101300
                  TabOrder = 5
                end
                object edtPagamentosTransferenciaLotePagamento: TDateTimePicker
                  Left = 167
                  Top = 224
                  Width = 136
                  Height = 21
                  Date = 45384.000000000000000000
                  Time = 0.899291365742101300
                  TabOrder = 6
                end
                object edtPagamentosTransferenciaLoteValorTransferenciaLote: TEdit
                  Left = 11
                  Top = 270
                  Width = 150
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 7
                  Text = '20'
                end
                object edtPagamentosTransferenciaLoteValorDesconto: TEdit
                  Left = 167
                  Top = 270
                  Width = 136
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 8
                  Text = '0'
                end
                object edtPagamentosTransferenciaLoteValorJuros: TEdit
                  Left = 13
                  Top = 315
                  Width = 150
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 9
                  Text = '0'
                end
                object edtPagamentosTransferenciaLoteValorNominal: TEdit
                  Left = 167
                  Top = 360
                  Width = 136
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 12
                  Text = '20'
                end
                object edtPagamentosTransferenciaLoteCodigoInstrucao: TEdit
                  Left = 13
                  Top = 454
                  Width = 290
                  Height = 21
                  TabOrder = 14
                end
                object edtPagamentosTransferenciaLotePeriodoDiaVenc: TEdit
                  Left = 13
                  Top = 586
                  Width = 290
                  Height = 21
                  TabOrder = 17
                end
                object cboPagamentosTransferenciaLoteTipoCompromisso: TComboBox
                  Left = 14
                  Top = 636
                  Width = 291
                  Height = 21
                  TabOrder = 18
                  Items.Strings = (
                    '01: Pagamento a Fornecedor'
                    '02: Pagamento de Sal'#225'rios'
                    '03: Autopagamento'
                    '06: Sal'#225'rio Amplia'#231#227'o de Base'
                    '11: D'#233'bito em Conta')
                end
                object edtPagamentosTransferenciaLoteParametroTransmissao: TEdit
                  Left = 14
                  Top = 687
                  Width = 290
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 19
                end
                object GroupBox21: TGroupBox
                  Left = 14
                  Top = 731
                  Width = 290
                  Height = 700
                  Caption = 'Benefici'#225'rio'
                  TabOrder = 20
                  object Label384: TLabel
                    Left = 13
                    Top = 22
                    Width = 39
                    Height = 13
                    Caption = 'Nome*'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                  end
                  object Label385: TLabel
                    Left = 13
                    Top = 70
                    Width = 66
                    Height = 13
                    Caption = 'CPF / CNPJ*'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                  end
                  object Label386: TLabel
                    Left = 13
                    Top = 117
                    Width = 205
                    Height = 13
                    Caption = 'C'#243'digo do banco (Lista incompleta)*'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                  end
                  object Label387: TLabel
                    Left = 13
                    Top = 165
                    Width = 52
                    Height = 13
                    Caption = 'Ag'#234'ncia*'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                  end
                  object Label388: TLabel
                    Left = 153
                    Top = 165
                    Width = 27
                    Height = 13
                    Caption = 'D'#237'gito'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label389: TLabel
                    Left = 13
                    Top = 256
                    Width = 40
                    Height = 13
                    Caption = 'Conta*'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                  end
                  object Label390: TLabel
                    Left = 153
                    Top = 256
                    Width = 27
                    Height = 13
                    Caption = 'D'#237'gito'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label391: TLabel
                    Left = 13
                    Top = 400
                    Width = 19
                    Height = 13
                    Caption = 'Rua'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label392: TLabel
                    Left = 203
                    Top = 400
                    Width = 37
                    Height = 13
                    Caption = 'N'#250'mero'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label393: TLabel
                    Left = 13
                    Top = 446
                    Width = 65
                    Height = 13
                    Caption = 'Complemento'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label394: TLabel
                    Left = 13
                    Top = 494
                    Width = 28
                    Height = 13
                    Caption = 'Bairro'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label395: TLabel
                    Left = 13
                    Top = 542
                    Width = 33
                    Height = 13
                    Caption = 'Cidade'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label396: TLabel
                    Left = 13
                    Top = 591
                    Width = 13
                    Height = 13
                    Caption = 'UF'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label397: TLabel
                    Left = 13
                    Top = 638
                    Width = 19
                    Height = 13
                    Caption = 'CEP'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label398: TLabel
                    Left = 13
                    Top = 210
                    Width = 195
                    Height = 13
                    Caption = 'Opera'#231#227'o da conta do benefici'#225'rio (CEF)'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label399: TLabel
                    Left = 13
                    Top = 306
                    Width = 138
                    Height = 13
                    Caption = 'Tipo da conta do benefici'#225'rio'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label400: TLabel
                    Left = 13
                    Top = 353
                    Width = 197
                    Height = 13
                    Caption = 'Op'#231#245'es de transfer'#234'ncia (SICOOB / CEF)'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object edtPagamentosTransferenciaLoteBeneficiarioNome: TEdit
                    Left = 13
                    Top = 41
                    Width = 262
                    Height = 21
                    TabOrder = 0
                    Text = 'Nome do Cliente'
                  end
                  object edtPagamentosTransferenciaLoteBeneficiarioCPFCNPJ: TEdit
                    Left = 13
                    Top = 89
                    Width = 262
                    Height = 21
                    TabOrder = 1
                    Text = '32120303053'
                  end
                  object cboPagamentosTransferenciaLoteBeneficiarioCodBanco: TComboBox
                    Left = 13
                    Top = 136
                    Width = 262
                    Height = 21
                    ItemIndex = 9
                    TabOrder = 2
                    Text = '341: Banco Ita'#250
                    Items.Strings = (
                      '001: Banco do Brasil'
                      '004: Banco do Nordeste do Brasil'
                      '033: Banco Santander'
                      '041: Banco Banrisul'
                      '104: Caixa Econ'#244'nima Federal'
                      '136: Banco Unicred'
                      '237: Banco Bradesco'
                      '260: Nubank'
                      '318: Banco BMG'
                      '341: Banco Ita'#250
                      '422: Banco Safra'
                      '745: Banco Citibank'
                      '748: Banco Sicredi'
                      '756: Banco Sicoob')
                  end
                  object edtPagamentosTransferenciaLoteBeneficiarioAgencia: TEdit
                    Left = 17
                    Top = 184
                    Width = 130
                    Height = 21
                    TabOrder = 3
                    Text = '0123'
                  end
                  object edtPagamentosTransferenciaLoteBeneficiarioAgenciaDigito: TEdit
                    Left = 153
                    Top = 184
                    Width = 124
                    Height = 21
                    TabOrder = 4
                  end
                  object edtPagamentosTransferenciaLoteBeneficiarioConta: TEdit
                    Left = 13
                    Top = 275
                    Width = 130
                    Height = 21
                    TabOrder = 6
                    Text = '01234'
                  end
                  object edtPagamentosTransferenciaLoteBeneficiarioContaDigito: TEdit
                    Left = 153
                    Top = 275
                    Width = 124
                    Height = 21
                    TabOrder = 7
                    Text = '9'
                  end
                  object edtPagamentosTransferenciaLoteBeneficiarioRua: TEdit
                    Left = 13
                    Top = 419
                    Width = 180
                    Height = 21
                    TabOrder = 10
                  end
                  object edtPagamentosTransferenciaLoteBeneficiarioRuaNumero: TEdit
                    Left = 203
                    Top = 419
                    Width = 72
                    Height = 21
                    TabOrder = 11
                  end
                  object edtPagamentosTransferenciaLoteBeneficiarioComplemento: TEdit
                    Left = 13
                    Top = 465
                    Width = 262
                    Height = 21
                    TabOrder = 12
                  end
                  object edtPagamentosTransferenciaLoteBeneficiarioBairro: TEdit
                    Left = 13
                    Top = 513
                    Width = 262
                    Height = 21
                    TabOrder = 13
                  end
                  object edtPagamentosTransferenciaLoteBeneficiarioCidade: TEdit
                    Left = 13
                    Top = 561
                    Width = 262
                    Height = 21
                    TabOrder = 14
                  end
                  object edtPagamentosTransferenciaLoteBeneficiarioUF: TEdit
                    Left = 13
                    Top = 609
                    Width = 262
                    Height = 21
                    TabOrder = 15
                  end
                  object edtPagamentosTransferenciaLoteBeneficiarioCEP: TEdit
                    Left = 13
                    Top = 657
                    Width = 262
                    Height = 21
                    TabOrder = 16
                  end
                  object edtPagamentosTransferenciaLoteBeneficiarioOperacaoContaBenef: TEdit
                    Left = 13
                    Top = 229
                    Width = 264
                    Height = 21
                    TabOrder = 5
                  end
                  object cboPagamentosTransferenciaLoteBeneficiarioCodTipoContaBenef: TComboBox
                    Left = 13
                    Top = 325
                    Width = 262
                    Height = 21
                    TabOrder = 8
                    Items.Strings = (
                      '00: Sem Conta'
                      '01: Conta Corrente'
                      '02: Poupan'#231'a'
                      '99: Outros')
                  end
                  object cboPagamentosTransferenciaLoteBeneficiarioCodOpTransf: TComboBox
                    Left = 13
                    Top = 372
                    Width = 262
                    Height = 21
                    TabOrder = 9
                    Items.Strings = (
                      '01: Cr'#233'dito em Conta'
                      '02: Pagamento de Aluguel/Condom'#237'nio'
                      '03: Pagamento de Duplicata/T'#237'tulos'
                      '04: Pagamento de Dividendos'
                      '05: Pagamento de Mensalidade Escolar'
                      '06: Pagamento de Sal'#225'rios'
                      '07: Pagamento a Fornecedores'
                      '08: Opera'#231#245'es de C'#226'mbios/Fundos/Bolsa de Valores'
                      '09: Repasse de Arrecada'#231#227'o/Pagamento de Tributos'
                      '10: Transfer'#234'ncia Internacional em Real'
                      '11: DOC para Poupan'#231'a'
                      '12: DOC para Dep'#243'sito Judicial'
                      '13: Outros'
                      '16: Pagamento de bolsa aux'#237'lio'
                      '17: Remunera'#231#227'o '#224' cooperado'
                      '18: Pagamento de honor'#225'rios'
                      '19: Pagamento de prebenda (Remunera'#231#227'o a padres e sacerdotes)')
                  end
                end
                object edtPagamentosTransferenciaLoteTAG: TEdit
                  Left = 13
                  Top = 84
                  Width = 290
                  Height = 21
                  TabOrder = 2
                  Text = '99999'
                end
                object edtPagamentosTransferenciaLoteValorAbatimento: TEdit
                  Left = 167
                  Top = 315
                  Width = 136
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 10
                  Text = '0'
                end
                object edtPagamentosTransferenciaLoteValorMulta: TEdit
                  Left = 14
                  Top = 360
                  Width = 147
                  Height = 21
                  NumbersOnly = True
                  TabOrder = 11
                  Text = '0'
                end
                object cboPagamentosTransferenciaLoteCodCamara: TComboBox
                  Left = 14
                  Top = 410
                  Width = 291
                  Height = 21
                  TabOrder = 13
                  Items.Strings = (
                    '0: Cr'#233'dito em Conta'
                    '1: Finalidade TED'
                    '2: Finalidade DOC e OP'
                    '3: TED STR'
                    '4: Boleted/ISPB'
                    '5: TED (STR/CIP) ISPB')
                end
                object cboPagamentosTransferenciaLoteCodFinalidadeComplementar: TComboBox
                  Left = 14
                  Top = 497
                  Width = 291
                  Height = 21
                  TabOrder = 15
                  Items.Strings = (
                    'CC'
                    'PP')
                end
                object cboPagamentosTransferenciaLoteCodIndicadorFormaPag: TComboBox
                  Left = 13
                  Top = 541
                  Width = 291
                  Height = 21
                  TabOrder = 16
                  Items.Strings = (
                    '1: Data Fixa'
                    '2: Periodicamente'
                    '3: Dia '#218'til')
                end
              end
              object btnCriarPagamentoTransferenciaLote: TButton
                AlignWithMargins = True
                Left = 22
                Top = 559
                Width = 310
                Height = 25
                Margins.Left = 20
                Margins.Right = 20
                Align = alBottom
                Caption = 'Cadastrar'
                TabOrder = 1
                OnClick = btnCriarPagamentoTransferenciaLoteClick
              end
            end
          end
          object Panel92: TPanel
            Left = 377
            Top = 0
            Width = 395
            Height = 595
            Align = alClient
            BevelOuter = bvNone
            TabOrder = 1
            object Panel93: TPanel
              AlignWithMargins = True
              Left = 24
              Top = 376
              Width = 347
              Height = 216
              Margins.Left = 24
              Margins.Right = 24
              Align = alClient
              TabOrder = 0
              object MemoResultPagamentoTransferenciaLote: TMemo
                Left = 1
                Top = 1
                Width = 345
                Height = 214
                Align = alClient
                TabOrder = 0
              end
            end
            object Panel94: TPanel
              AlignWithMargins = True
              Left = 24
              Top = 79
              Width = 347
              Height = 120
              Margins.Left = 24
              Margins.Right = 24
              Align = alTop
              TabOrder = 1
              object Label401: TLabel
                Left = 1
                Top = 1
                Width = 345
                Height = 13
                Align = alTop
                Alignment = taCenter
                AutoSize = False
                Caption = 'Pagamento'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitLeft = 32
                ExplicitTop = 36
                ExplicitWidth = 331
              end
              object DBGrid32: TDBGrid
                Left = 1
                Top = 14
                Width = 345
                Height = 105
                Align = alClient
                DataSource = dsPagamentosTransferenciaLotePagamento
                TabOrder = 0
                TitleFont.Charset = DEFAULT_CHARSET
                TitleFont.Color = clWindowText
                TitleFont.Height = -11
                TitleFont.Name = 'Tahoma'
                TitleFont.Style = []
              end
            end
            object Panel95: TPanel
              Left = 0
              Top = 354
              Width = 395
              Height = 19
              Align = alTop
              BevelOuter = bvNone
              TabOrder = 2
              DesignSize = (
                395
                19)
              object Label402: TLabel
                Left = 24
                Top = 3
                Width = 355
                Height = 13
                Alignment = taCenter
                Anchors = [akLeft, akTop, akRight]
                AutoSize = False
                Caption = 'Json Result'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitWidth = 331
              end
            end
            object Panel96: TPanel
              AlignWithMargins = True
              Left = 24
              Top = 205
              Width = 347
              Height = 70
              Margins.Left = 24
              Margins.Right = 24
              Align = alTop
              TabOrder = 3
              object Label403: TLabel
                Left = 1
                Top = 1
                Width = 345
                Height = 13
                Align = alTop
                Alignment = taCenter
                AutoSize = False
                Caption = 'Benefici'#225'rio'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitLeft = 32
                ExplicitTop = 36
                ExplicitWidth = 331
              end
              object DBGrid33: TDBGrid
                Left = 1
                Top = 14
                Width = 345
                Height = 55
                Margins.Left = 10
                Margins.Top = 10
                Margins.Right = 10
                Margins.Bottom = 10
                Align = alClient
                DataSource = dsPagamentosTransferenciaLoteBeneficiario
                TabOrder = 0
                TitleFont.Charset = DEFAULT_CHARSET
                TitleFont.Color = clWindowText
                TitleFont.Height = -11
                TitleFont.Name = 'Tahoma'
                TitleFont.Style = []
              end
            end
            object Panel97: TPanel
              AlignWithMargins = True
              Left = 24
              Top = 281
              Width = 347
              Height = 70
              Margins.Left = 24
              Margins.Right = 24
              Align = alTop
              TabOrder = 4
              object Label404: TLabel
                Left = 1
                Top = 1
                Width = 345
                Height = 13
                Align = alTop
                Alignment = taCenter
                AutoSize = False
                Caption = 'TAGS'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitLeft = 32
                ExplicitTop = 36
                ExplicitWidth = 331
              end
              object DBGrid34: TDBGrid
                Left = 1
                Top = 14
                Width = 345
                Height = 55
                Margins.Left = 10
                Margins.Top = 10
                Margins.Right = 10
                Margins.Bottom = 10
                Align = alClient
                DataSource = dsPagamentosTransferenciaLoteTAG
                TabOrder = 0
                TitleFont.Charset = DEFAULT_CHARSET
                TitleFont.Color = clWindowText
                TitleFont.Height = -11
                TitleFont.Name = 'Tahoma'
                TitleFont.Style = []
              end
            end
            object Panel107: TPanel
              AlignWithMargins = True
              Left = 24
              Top = 3
              Width = 347
              Height = 70
              Margins.Left = 24
              Margins.Right = 24
              Align = alTop
              TabOrder = 5
              object Label413: TLabel
                Left = 1
                Top = 1
                Width = 345
                Height = 13
                Align = alTop
                Alignment = taCenter
                AutoSize = False
                Caption = 'Resposta'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitLeft = 32
                ExplicitTop = 36
                ExplicitWidth = 331
              end
              object DBGrid40: TDBGrid
                Left = 1
                Top = 14
                Width = 345
                Height = 55
                Margins.Left = 10
                Margins.Top = 10
                Margins.Right = 10
                Margins.Bottom = 10
                Align = alClient
                DataSource = dsPagamentosTransferenciaLoteResposta
                TabOrder = 0
                TitleFont.Charset = DEFAULT_CHARSET
                TitleFont.Color = clWindowText
                TitleFont.Height = -11
                TitleFont.Name = 'Tahoma'
                TitleFont.Style = []
              end
            end
          end
        end
      end
    end
    object TabSheet20: TTabSheet
      Caption = 'Remessa'
      ImageIndex = 5
      object PageControl4: TPageControl
        Left = 0
        Top = 0
        Width = 780
        Height = 623
        ActivePage = TabSheet21
        Align = alClient
        TabOrder = 0
        object TabSheet21: TTabSheet
          Caption = 'Gerar'
          object Panel108: TPanel
            Left = 0
            Top = 0
            Width = 377
            Height = 595
            Align = alLeft
            BevelOuter = bvNone
            TabOrder = 0
            object Label414: TLabel
              Left = 21
              Top = 27
              Width = 133
              Height = 13
              Caption = 'CPF / CNPJ do Pagador*'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object Label415: TLabel
              Left = 21
              Top = 139
              Width = 110
              Height = 13
              Caption = 'Lista dos uniqueId*'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object Label416: TLabel
              Left = 21
              Top = 83
              Width = 120
              Height = 13
              Caption = 'Complemento de registro'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object edtRemessaCNPJPagador: TEdit
              Left = 19
              Top = 46
              Width = 150
              Height = 21
              TabOrder = 0
              Text = '81797239000136'
            end
            object mmoRemessaUniqueIDs: TMemo
              Left = 21
              Top = 158
              Width = 196
              Height = 211
              Lines.Strings = (
                'AAUED3'
                'D0RNAK'
                'M0YF73')
              TabOrder = 2
            end
            object edtRemessaComplemento: TEdit
              Left = 19
              Top = 102
              Width = 150
              Height = 21
              TabOrder = 1
              Text = '123'
            end
            object btnCadastrarRemessa: TButton
              Left = 19
              Top = 396
              Width = 270
              Height = 25
              Caption = 'Gerar remessa'
              TabOrder = 3
              OnClick = btnCadastrarRemessaClick
            end
          end
          object Panel109: TPanel
            Left = 377
            Top = 0
            Width = 395
            Height = 595
            Align = alClient
            BevelOuter = bvNone
            TabOrder = 1
            object Panel110: TPanel
              AlignWithMargins = True
              Left = 24
              Top = 224
              Width = 347
              Height = 368
              Margins.Left = 24
              Margins.Right = 24
              Align = alClient
              TabOrder = 0
              object MemoResultRemessa: TMemo
                Left = 1
                Top = 1
                Width = 345
                Height = 366
                Align = alClient
                TabOrder = 0
              end
            end
            object Panel111: TPanel
              AlignWithMargins = True
              Left = 24
              Top = 79
              Width = 347
              Height = 120
              Margins.Left = 24
              Margins.Right = 24
              Align = alTop
              TabOrder = 1
              object Label417: TLabel
                Left = 1
                Top = 1
                Width = 345
                Height = 13
                Align = alTop
                Alignment = taCenter
                AutoSize = False
                Caption = 'Pagamento'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitLeft = 32
                ExplicitTop = 36
                ExplicitWidth = 331
              end
              object DBGrid41: TDBGrid
                Left = 1
                Top = 14
                Width = 345
                Height = 105
                Align = alClient
                DataSource = dsRemessaPagamento
                TabOrder = 0
                TitleFont.Charset = DEFAULT_CHARSET
                TitleFont.Color = clWindowText
                TitleFont.Height = -11
                TitleFont.Name = 'Tahoma'
                TitleFont.Style = []
              end
            end
            object Panel112: TPanel
              Left = 0
              Top = 202
              Width = 395
              Height = 19
              Align = alTop
              BevelOuter = bvNone
              TabOrder = 2
              DesignSize = (
                395
                19)
              object Label418: TLabel
                Left = 24
                Top = 3
                Width = 355
                Height = 13
                Alignment = taCenter
                Anchors = [akLeft, akTop, akRight]
                AutoSize = False
                Caption = 'Json Result'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitWidth = 331
              end
            end
            object Panel115: TPanel
              AlignWithMargins = True
              Left = 24
              Top = 3
              Width = 347
              Height = 70
              Margins.Left = 24
              Margins.Right = 24
              Align = alTop
              TabOrder = 3
              object Label421: TLabel
                Left = 1
                Top = 1
                Width = 345
                Height = 13
                Align = alTop
                Alignment = taCenter
                AutoSize = False
                Caption = 'Resposta'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitTop = 0
                ExplicitWidth = 321
              end
              object DBGrid44: TDBGrid
                Left = 1
                Top = 14
                Width = 345
                Height = 55
                Margins.Left = 10
                Margins.Top = 10
                Margins.Right = 10
                Margins.Bottom = 10
                Align = alClient
                DataSource = dsRemessaResposta
                TabOrder = 0
                TitleFont.Charset = DEFAULT_CHARSET
                TitleFont.Color = clWindowText
                TitleFont.Height = -11
                TitleFont.Name = 'Tahoma'
                TitleFont.Style = []
              end
            end
          end
        end
        object TabSheet22: TTabSheet
          Caption = 'Consultar'
          ImageIndex = 1
          object Panel113: TPanel
            Left = 0
            Top = 0
            Width = 377
            Height = 595
            Align = alLeft
            BevelOuter = bvNone
            TabOrder = 0
            object Label419: TLabel
              Left = 21
              Top = 27
              Width = 133
              Height = 13
              Caption = 'CPF / CNPJ do Pagador*'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object edtConsultaRemessaCNPJPagador: TEdit
              Left = 19
              Top = 46
              Width = 150
              Height = 21
              TabOrder = 0
              Text = '81797239000136'
            end
            object btnConsultarRemessa: TButton
              Left = 23
              Top = 362
              Width = 270
              Height = 25
              Caption = 'Consultar Remessa'
              TabOrder = 1
              OnClick = btnConsultarRemessaClick
            end
            object pcTipoConsultaRemessa: TPageControl
              Left = 19
              Top = 81
              Width = 289
              Height = 264
              ActivePage = TabSheet25
              TabOrder = 2
              object TabSheet25: TTabSheet
                Caption = 'Por uniqueID'
                object Label425: TLabel
                  Left = 15
                  Top = 15
                  Width = 47
                  Height = 13
                  Caption = 'Unique ID'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object edtConsultaRemessaUniqueID: TEdit
                  Left = 15
                  Top = 34
                  Width = 218
                  Height = 21
                  TabOrder = 0
                  Text = '2236es85NMei7Xlj8jhq1'
                end
              end
              object TabSheet26: TTabSheet
                Caption = 'Por per'#237'odo'
                ImageIndex = 1
                object Label420: TLabel
                  Left = 15
                  Top = 15
                  Width = 69
                  Height = 13
                  Caption = 'Data inicial*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label422: TLabel
                  Left = 15
                  Top = 71
                  Width = 61
                  Height = 13
                  Caption = 'Data final*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label423: TLabel
                  Left = 15
                  Top = 125
                  Width = 32
                  Height = 13
                  Caption = 'P'#225'gina'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label424: TLabel
                  Left = 15
                  Top = 173
                  Width = 27
                  Height = 13
                  Caption = 'Limite'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object edtConsultaRemessaINI: TDateTimePicker
                  Left = 15
                  Top = 34
                  Width = 186
                  Height = 21
                  Date = 45386.000000000000000000
                  Time = 0.884342280092823800
                  TabOrder = 0
                end
                object edtConsultaRemessaFIM: TDateTimePicker
                  Left = 15
                  Top = 90
                  Width = 186
                  Height = 21
                  Date = 45386.000000000000000000
                  Time = 0.884342280092823800
                  TabOrder = 1
                end
                object edtConsultaRemessaPagina: TEdit
                  Left = 15
                  Top = 144
                  Width = 121
                  Height = 21
                  TabOrder = 2
                end
                object edtConsultaRemessaLimite: TEdit
                  Left = 15
                  Top = 192
                  Width = 121
                  Height = 21
                  TabOrder = 3
                end
              end
            end
          end
          object Panel114: TPanel
            Left = 377
            Top = 0
            Width = 395
            Height = 595
            Align = alClient
            BevelOuter = bvNone
            TabOrder = 1
            object Panel116: TPanel
              AlignWithMargins = True
              Left = 24
              Top = 224
              Width = 347
              Height = 368
              Margins.Left = 24
              Margins.Right = 24
              Align = alClient
              TabOrder = 0
              object MemoConsultarResultRemessa: TMemo
                Left = 1
                Top = 1
                Width = 345
                Height = 366
                Align = alClient
                TabOrder = 0
              end
            end
            object Panel117: TPanel
              AlignWithMargins = True
              Left = 24
              Top = 79
              Width = 347
              Height = 120
              Margins.Left = 24
              Margins.Right = 24
              Align = alTop
              TabOrder = 1
              object Label426: TLabel
                Left = 1
                Top = 1
                Width = 345
                Height = 13
                Align = alTop
                Alignment = taCenter
                AutoSize = False
                Caption = 'Pagamento'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitLeft = 32
                ExplicitTop = 36
                ExplicitWidth = 331
              end
              object DBGrid42: TDBGrid
                Left = 1
                Top = 14
                Width = 345
                Height = 105
                Align = alClient
                DataSource = dsConsultarRemessaPagamento
                TabOrder = 0
                TitleFont.Charset = DEFAULT_CHARSET
                TitleFont.Color = clWindowText
                TitleFont.Height = -11
                TitleFont.Name = 'Tahoma'
                TitleFont.Style = []
              end
            end
            object Panel118: TPanel
              Left = 0
              Top = 202
              Width = 395
              Height = 19
              Align = alTop
              BevelOuter = bvNone
              TabOrder = 2
              DesignSize = (
                395
                19)
              object Label427: TLabel
                Left = 24
                Top = 3
                Width = 355
                Height = 13
                Alignment = taCenter
                Anchors = [akLeft, akTop, akRight]
                AutoSize = False
                Caption = 'Json Result'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitWidth = 331
              end
            end
            object Panel119: TPanel
              AlignWithMargins = True
              Left = 24
              Top = 3
              Width = 347
              Height = 70
              Margins.Left = 24
              Margins.Right = 24
              Align = alTop
              TabOrder = 3
              object Label428: TLabel
                Left = 1
                Top = 1
                Width = 345
                Height = 13
                Align = alTop
                Alignment = taCenter
                AutoSize = False
                Caption = 'Resposta'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitLeft = 32
                ExplicitTop = 36
                ExplicitWidth = 331
              end
              object DBGrid43: TDBGrid
                Left = 1
                Top = 14
                Width = 345
                Height = 55
                Margins.Left = 10
                Margins.Top = 10
                Margins.Right = 10
                Margins.Bottom = 10
                Align = alClient
                DataSource = dsConsultarRemessaResposta
                TabOrder = 0
                TitleFont.Charset = DEFAULT_CHARSET
                TitleFont.Color = clWindowText
                TitleFont.Height = -11
                TitleFont.Name = 'Tahoma'
                TitleFont.Style = []
              end
            end
          end
        end
        object TabSheet23: TTabSheet
          Caption = 'Baixar'
          ImageIndex = 2
          object Panel120: TPanel
            Left = 0
            Top = 0
            Width = 377
            Height = 595
            Align = alLeft
            BevelOuter = bvNone
            TabOrder = 0
            object Label429: TLabel
              Left = 21
              Top = 27
              Width = 133
              Height = 13
              Caption = 'CPF / CNPJ do Pagador*'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object Label430: TLabel
              Left = 19
              Top = 79
              Width = 47
              Height = 13
              Caption = 'Unique ID'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object edtDownloadRemessaCNPJPagador: TEdit
              Left = 19
              Top = 46
              Width = 150
              Height = 21
              TabOrder = 0
              Text = '81797239000136'
            end
            object btnDownloadRemessa: TButton
              Left = 19
              Top = 146
              Width = 270
              Height = 25
              Caption = 'Baixar arquivo de remessa'
              TabOrder = 1
              OnClick = btnDownloadRemessaClick
            end
            object edtDownloadRemessaUniqueID: TEdit
              Left = 19
              Top = 98
              Width = 218
              Height = 21
              TabOrder = 2
              Text = '2236es85NMei7Xlj8jhq1'
            end
          end
          object Panel121: TPanel
            Left = 377
            Top = 0
            Width = 395
            Height = 595
            Align = alClient
            BevelOuter = bvNone
            TabOrder = 1
            object Panel122: TPanel
              AlignWithMargins = True
              Left = 24
              Top = 22
              Width = 347
              Height = 570
              Margins.Left = 24
              Margins.Right = 24
              Align = alClient
              TabOrder = 0
              object MemoBaixarResultRemessa: TMemo
                Left = 1
                Top = 1
                Width = 345
                Height = 568
                Align = alClient
                TabOrder = 0
              end
            end
            object Panel124: TPanel
              Left = 0
              Top = 0
              Width = 395
              Height = 19
              Align = alTop
              BevelOuter = bvNone
              TabOrder = 1
              DesignSize = (
                395
                19)
              object Label432: TLabel
                Left = 24
                Top = 3
                Width = 355
                Height = 13
                Alignment = taCenter
                Anchors = [akLeft, akTop, akRight]
                AutoSize = False
                Caption = 'Json Result'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitWidth = 331
              end
            end
          end
        end
        object TabSheet24: TTabSheet
          Caption = 'Cancelar'
          ImageIndex = 3
          object Panel123: TPanel
            Left = 0
            Top = 0
            Width = 377
            Height = 595
            Align = alLeft
            BevelOuter = bvNone
            TabOrder = 0
            object Label431: TLabel
              Left = 21
              Top = 27
              Width = 133
              Height = 13
              Caption = 'CPF / CNPJ do Pagador*'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object Label433: TLabel
              Left = 19
              Top = 75
              Width = 110
              Height = 13
              Caption = 'Lista dos uniqueId*'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object edtCancelarRemessaCNPJPagador: TEdit
              Left = 19
              Top = 46
              Width = 150
              Height = 21
              TabOrder = 0
              Text = '81797239000136'
            end
            object mmoRemessaCancelarUniqueIDs: TMemo
              Left = 19
              Top = 94
              Width = 196
              Height = 211
              Lines.Strings = (
                'AAUED3'
                'D0RNAK'
                'M0YF73')
              TabOrder = 1
            end
            object btnCancelarRemessa: TButton
              Left = 19
              Top = 319
              Width = 270
              Height = 25
              Caption = 'Cancelar pagamento previamente agendado'
              TabOrder = 2
              OnClick = btnCancelarRemessaClick
            end
          end
          object Panel125: TPanel
            Left = 377
            Top = 0
            Width = 395
            Height = 595
            Align = alClient
            BevelOuter = bvNone
            TabOrder = 1
            object Panel126: TPanel
              AlignWithMargins = True
              Left = 24
              Top = 224
              Width = 347
              Height = 368
              Margins.Left = 24
              Margins.Right = 24
              Align = alClient
              TabOrder = 0
              object MemoCancelarResultRemessa: TMemo
                Left = 1
                Top = 1
                Width = 345
                Height = 366
                Align = alClient
                TabOrder = 0
              end
            end
            object Panel127: TPanel
              AlignWithMargins = True
              Left = 24
              Top = 79
              Width = 347
              Height = 120
              Margins.Left = 24
              Margins.Right = 24
              Align = alTop
              TabOrder = 1
              object Label434: TLabel
                Left = 1
                Top = 1
                Width = 345
                Height = 13
                Align = alTop
                Alignment = taCenter
                AutoSize = False
                Caption = 'Pagamento'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitLeft = 32
                ExplicitTop = 36
                ExplicitWidth = 331
              end
              object DBGrid45: TDBGrid
                Left = 1
                Top = 14
                Width = 345
                Height = 105
                Align = alClient
                DataSource = dsCancelarRemessaPagamento
                TabOrder = 0
                TitleFont.Charset = DEFAULT_CHARSET
                TitleFont.Color = clWindowText
                TitleFont.Height = -11
                TitleFont.Name = 'Tahoma'
                TitleFont.Style = []
              end
            end
            object Panel128: TPanel
              Left = 0
              Top = 202
              Width = 395
              Height = 19
              Align = alTop
              BevelOuter = bvNone
              TabOrder = 2
              DesignSize = (
                395
                19)
              object Label435: TLabel
                Left = 24
                Top = 3
                Width = 355
                Height = 13
                Alignment = taCenter
                Anchors = [akLeft, akTop, akRight]
                AutoSize = False
                Caption = 'Json Result'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitWidth = 331
              end
            end
            object Panel129: TPanel
              AlignWithMargins = True
              Left = 24
              Top = 3
              Width = 347
              Height = 70
              Margins.Left = 24
              Margins.Right = 24
              Align = alTop
              TabOrder = 3
              object Label436: TLabel
                Left = 1
                Top = 1
                Width = 345
                Height = 13
                Align = alTop
                Alignment = taCenter
                AutoSize = False
                Caption = 'Resposta'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitLeft = 32
                ExplicitTop = 36
                ExplicitWidth = 331
              end
              object DBGrid46: TDBGrid
                Left = 1
                Top = 14
                Width = 345
                Height = 55
                Margins.Left = 10
                Margins.Top = 10
                Margins.Right = 10
                Margins.Bottom = 10
                Align = alClient
                DataSource = dsCancelarRemessaResposta
                TabOrder = 0
                TitleFont.Charset = DEFAULT_CHARSET
                TitleFont.Color = clWindowText
                TitleFont.Height = -11
                TitleFont.Name = 'Tahoma'
                TitleFont.Style = []
              end
            end
          end
        end
      end
    end
    object TabSheet27: TTabSheet
      Caption = 'Retorno'
      ImageIndex = 6
      object PageControl5: TPageControl
        Left = 0
        Top = 0
        Width = 780
        Height = 623
        ActivePage = TabSheet29
        Align = alClient
        TabOrder = 0
        object TabSheet28: TTabSheet
          Caption = 'Enviar'
          object Panel130: TPanel
            Left = 0
            Top = 0
            Width = 377
            Height = 595
            Align = alLeft
            BevelOuter = bvNone
            TabOrder = 0
            object Label437: TLabel
              Left = 21
              Top = 27
              Width = 133
              Height = 13
              Caption = 'CPF / CNPJ do Pagador*'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object Label438: TLabel
              Left = 19
              Top = 91
              Width = 114
              Height = 13
              Caption = 'Arquivo de retorno*'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object btnAbrirArquivoRetorno: TSpeedButton
              Left = 326
              Top = 110
              Width = 23
              Height = 22
              Caption = '...'
              OnClick = btnAbrirArquivoRetornoClick
            end
            object edtEnviarRetornoCNPJPagador: TEdit
              Left = 19
              Top = 46
              Width = 150
              Height = 21
              TabOrder = 0
              Text = '81797239000136'
            end
            object btnEnviarRetorno: TButton
              Left = 19
              Top = 170
              Width = 270
              Height = 25
              Caption = 'Enviar arquivo de retorno'
              TabOrder = 1
              OnClick = btnEnviarRetornoClick
            end
            object edtArquivoRetorno: TEdit
              Left = 19
              Top = 110
              Width = 302
              Height = 21
              ReadOnly = True
              TabOrder = 2
            end
          end
          object Panel131: TPanel
            Left = 377
            Top = 0
            Width = 395
            Height = 595
            Align = alClient
            BevelOuter = bvNone
            TabOrder = 1
            object Panel132: TPanel
              AlignWithMargins = True
              Left = 24
              Top = 128
              Width = 347
              Height = 464
              Margins.Left = 24
              Margins.Right = 24
              Align = alClient
              TabOrder = 0
              object MemoResultEnviarRetorno: TMemo
                Left = 1
                Top = 1
                Width = 345
                Height = 462
                Align = alClient
                TabOrder = 0
              end
            end
            object Panel134: TPanel
              Left = 0
              Top = 106
              Width = 395
              Height = 19
              Align = alTop
              BevelOuter = bvNone
              TabOrder = 1
              DesignSize = (
                395
                19)
              object Label440: TLabel
                Left = 24
                Top = 3
                Width = 355
                Height = 13
                Alignment = taCenter
                Anchors = [akLeft, akTop, akRight]
                AutoSize = False
                Caption = 'Json Result'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitWidth = 331
              end
            end
            object Panel135: TPanel
              AlignWithMargins = True
              Left = 24
              Top = 3
              Width = 347
              Height = 100
              Margins.Left = 24
              Margins.Right = 24
              Align = alTop
              TabOrder = 2
              object Label441: TLabel
                Left = 1
                Top = 1
                Width = 345
                Height = 13
                Align = alTop
                Alignment = taCenter
                AutoSize = False
                Caption = 'Resposta'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitLeft = 32
                ExplicitTop = 36
                ExplicitWidth = 331
              end
              object DBGrid48: TDBGrid
                Left = 1
                Top = 14
                Width = 345
                Height = 85
                Margins.Left = 10
                Margins.Top = 10
                Margins.Right = 10
                Margins.Bottom = 10
                Align = alClient
                DataSource = dsEnviarRetornoResposta
                TabOrder = 0
                TitleFont.Charset = DEFAULT_CHARSET
                TitleFont.Color = clWindowText
                TitleFont.Height = -11
                TitleFont.Name = 'Tahoma'
                TitleFont.Style = []
              end
            end
          end
        end
        object TabSheet29: TTabSheet
          Caption = 'Consultar'
          ImageIndex = 1
          object Panel133: TPanel
            Left = 0
            Top = 0
            Width = 377
            Height = 595
            Align = alLeft
            BevelOuter = bvNone
            TabOrder = 0
            object Label439: TLabel
              Left = 21
              Top = 27
              Width = 133
              Height = 13
              Caption = 'CPF / CNPJ do Pagador*'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object edtConsultaRetornoCNPJPagador: TEdit
              Left = 19
              Top = 46
              Width = 150
              Height = 21
              TabOrder = 0
              Text = '81797239000136'
            end
            object btnConsultarRetorno: TButton
              Left = 23
              Top = 362
              Width = 270
              Height = 25
              Caption = 'Consultar Retorno'
              TabOrder = 1
              OnClick = btnConsultarRetornoClick
            end
            object pcTipoConsultaRetorno: TPageControl
              Left = 19
              Top = 81
              Width = 289
              Height = 264
              ActivePage = TabSheet31
              TabOrder = 2
              object TabSheet31: TTabSheet
                Caption = 'Por uniqueID'
                object Label442: TLabel
                  Left = 15
                  Top = 15
                  Width = 47
                  Height = 13
                  Caption = 'Unique ID'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object edtConsultaRetornoUniqueID: TEdit
                  Left = 15
                  Top = 34
                  Width = 218
                  Height = 21
                  TabOrder = 0
                  Text = 'mNj6NGT_uw'
                end
              end
              object TabSheet32: TTabSheet
                Caption = 'Por per'#237'odo'
                ImageIndex = 1
                object Label443: TLabel
                  Left = 15
                  Top = 15
                  Width = 69
                  Height = 13
                  Caption = 'Data inicial*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label444: TLabel
                  Left = 15
                  Top = 71
                  Width = 61
                  Height = 13
                  Caption = 'Data final*'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object Label445: TLabel
                  Left = 15
                  Top = 125
                  Width = 32
                  Height = 13
                  Caption = 'P'#225'gina'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label446: TLabel
                  Left = 15
                  Top = 173
                  Width = 27
                  Height = 13
                  Caption = 'Limite'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object edtConsultaRetornoINI: TDateTimePicker
                  Left = 15
                  Top = 34
                  Width = 186
                  Height = 21
                  Date = 45386.000000000000000000
                  Time = 0.884342280092823800
                  TabOrder = 0
                end
                object edtConsultaRetornoFIM: TDateTimePicker
                  Left = 15
                  Top = 90
                  Width = 186
                  Height = 21
                  Date = 45386.000000000000000000
                  Time = 0.884342280092823800
                  TabOrder = 1
                end
                object edtConsultaRetornoPagina: TEdit
                  Left = 15
                  Top = 144
                  Width = 121
                  Height = 21
                  TabOrder = 2
                end
                object edtConsultaRetornoLimite: TEdit
                  Left = 15
                  Top = 192
                  Width = 121
                  Height = 21
                  TabOrder = 3
                end
              end
            end
          end
          object Panel136: TPanel
            Left = 377
            Top = 0
            Width = 395
            Height = 595
            Align = alClient
            BevelOuter = bvNone
            TabOrder = 1
            object Panel137: TPanel
              AlignWithMargins = True
              Left = 24
              Top = 224
              Width = 347
              Height = 368
              Margins.Left = 24
              Margins.Right = 24
              Align = alClient
              TabOrder = 0
              object MemoConsultarResultRetorno: TMemo
                Left = 1
                Top = 1
                Width = 345
                Height = 366
                Align = alClient
                TabOrder = 0
              end
            end
            object Panel138: TPanel
              AlignWithMargins = True
              Left = 24
              Top = 79
              Width = 347
              Height = 120
              Margins.Left = 24
              Margins.Right = 24
              Align = alTop
              TabOrder = 1
              object Label447: TLabel
                Left = 1
                Top = 1
                Width = 345
                Height = 13
                Align = alTop
                Alignment = taCenter
                AutoSize = False
                Caption = 'Pagamento'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitLeft = 32
                ExplicitTop = 36
                ExplicitWidth = 331
              end
              object DBGrid47: TDBGrid
                Left = 1
                Top = 14
                Width = 345
                Height = 105
                Align = alClient
                DataSource = dsConsultarRetornoPagamento
                TabOrder = 0
                TitleFont.Charset = DEFAULT_CHARSET
                TitleFont.Color = clWindowText
                TitleFont.Height = -11
                TitleFont.Name = 'Tahoma'
                TitleFont.Style = []
              end
            end
            object Panel139: TPanel
              Left = 0
              Top = 202
              Width = 395
              Height = 19
              Align = alTop
              BevelOuter = bvNone
              TabOrder = 2
              DesignSize = (
                395
                19)
              object Label448: TLabel
                Left = 24
                Top = 3
                Width = 355
                Height = 13
                Alignment = taCenter
                Anchors = [akLeft, akTop, akRight]
                AutoSize = False
                Caption = 'Json Result'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitWidth = 331
              end
            end
            object Panel140: TPanel
              AlignWithMargins = True
              Left = 24
              Top = 3
              Width = 347
              Height = 70
              Margins.Left = 24
              Margins.Right = 24
              Align = alTop
              TabOrder = 3
              object Label449: TLabel
                Left = 1
                Top = 1
                Width = 345
                Height = 13
                Align = alTop
                Alignment = taCenter
                AutoSize = False
                Caption = 'Resposta'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitLeft = 32
                ExplicitTop = 36
                ExplicitWidth = 331
              end
              object DBGrid49: TDBGrid
                Left = 1
                Top = 14
                Width = 345
                Height = 55
                Margins.Left = 10
                Margins.Top = 10
                Margins.Right = 10
                Margins.Bottom = 10
                Align = alClient
                DataSource = dsConsultarRetornoResposta
                TabOrder = 0
                TitleFont.Charset = DEFAULT_CHARSET
                TitleFont.Color = clWindowText
                TitleFont.Height = -11
                TitleFont.Name = 'Tahoma'
                TitleFont.Style = []
              end
            end
          end
        end
        object TabSheet30: TTabSheet
          Caption = 'Baixar'
          ImageIndex = 2
          object Panel141: TPanel
            Left = 0
            Top = 0
            Width = 377
            Height = 595
            Align = alLeft
            BevelOuter = bvNone
            TabOrder = 0
            object Label450: TLabel
              Left = 21
              Top = 27
              Width = 133
              Height = 13
              Caption = 'CPF / CNPJ do Pagador*'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object Label451: TLabel
              Left = 19
              Top = 79
              Width = 47
              Height = 13
              Caption = 'Unique ID'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object edtDownloadRetornoCNPJPagador: TEdit
              Left = 19
              Top = 46
              Width = 150
              Height = 21
              TabOrder = 0
              Text = '81797239000136'
            end
            object btnDownloadRetorno: TButton
              Left = 19
              Top = 146
              Width = 270
              Height = 25
              Caption = 'Baixar arquivo de retorno'
              TabOrder = 1
              OnClick = btnDownloadRetornoClick
            end
            object edtDownloadRetornoUniqueID: TEdit
              Left = 19
              Top = 98
              Width = 218
              Height = 21
              TabOrder = 2
              Text = 'mNj6NGT_uw'
            end
          end
          object Panel142: TPanel
            Left = 377
            Top = 0
            Width = 395
            Height = 595
            Align = alClient
            BevelOuter = bvNone
            TabOrder = 1
            object Panel143: TPanel
              AlignWithMargins = True
              Left = 24
              Top = 22
              Width = 347
              Height = 570
              Margins.Left = 24
              Margins.Right = 24
              Align = alClient
              TabOrder = 0
              object MemoBaixarResultRetorno: TMemo
                Left = 1
                Top = 1
                Width = 345
                Height = 568
                Align = alClient
                TabOrder = 0
              end
            end
            object Panel144: TPanel
              Left = 0
              Top = 0
              Width = 395
              Height = 19
              Align = alTop
              BevelOuter = bvNone
              TabOrder = 1
              DesignSize = (
                395
                19)
              object Label452: TLabel
                Left = 24
                Top = 3
                Width = 355
                Height = 13
                Alignment = taCenter
                Anchors = [akLeft, akTop, akRight]
                AutoSize = False
                Caption = 'Json Result'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitWidth = 331
              end
            end
          end
        end
      end
    end
    object TabSheet33: TTabSheet
      Caption = 'Comprovante'
      ImageIndex = 7
      object Panel145: TPanel
        Left = 0
        Top = 0
        Width = 377
        Height = 623
        Align = alLeft
        BevelOuter = bvNone
        TabOrder = 0
        object Label453: TLabel
          Left = 21
          Top = 27
          Width = 133
          Height = 13
          Caption = 'CPF / CNPJ do Pagador*'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label454: TLabel
          Left = 21
          Top = 83
          Width = 110
          Height = 13
          Caption = 'Lista dos uniqueId*'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object edtComprovanteCNPJPagador: TEdit
          Left = 19
          Top = 46
          Width = 150
          Height = 21
          TabOrder = 0
          Text = '81797239000136'
        end
        object mmoComprovanteUniqueIDs: TMemo
          Left = 21
          Top = 102
          Width = 196
          Height = 211
          Lines.Strings = (
            'AAUED3'
            'D0RNAK'
            'M0YF73')
          TabOrder = 1
        end
        object btnSolicitarComprovante: TButton
          Left = 19
          Top = 338
          Width = 270
          Height = 25
          Caption = 'Solicitar comprovante'
          TabOrder = 2
          OnClick = btnSolicitarComprovanteClick
        end
      end
      object Panel146: TPanel
        Left = 377
        Top = 0
        Width = 403
        Height = 623
        Align = alClient
        BevelOuter = bvNone
        TabOrder = 1
        object Panel147: TPanel
          Left = 0
          Top = 0
          Width = 403
          Height = 121
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 0
          DesignSize = (
            403
            121)
          object Label455: TLabel
            Left = 24
            Top = 28
            Width = 355
            Height = 13
            Alignment = taCenter
            Anchors = [akLeft, akTop, akRight]
            AutoSize = False
            Caption = 'UniqueID gerado na solicita'#231#227'o'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ExplicitWidth = 331
          end
          object btnConsultarComprovante: TButton
            Left = 24
            Top = 78
            Width = 355
            Height = 25
            Anchors = [akLeft, akTop, akRight]
            Caption = 'Consultar um comprovate'
            TabOrder = 0
            OnClick = btnConsultarComprovanteClick
          end
          object edtComprovanteUniqueIDSolicitado: TEdit
            Left = 24
            Top = 47
            Width = 355
            Height = 21
            Anchors = [akLeft, akTop, akRight]
            TabOrder = 1
            Text = 'AT7y7bpt1Jk7MDvdq1SCl'
          end
        end
        object Panel148: TPanel
          AlignWithMargins = True
          Left = 24
          Top = 335
          Width = 355
          Height = 285
          Margins.Left = 24
          Margins.Right = 24
          Align = alClient
          TabOrder = 1
          object MemoResultConsultarComprovante: TMemo
            Left = 1
            Top = 1
            Width = 353
            Height = 283
            Align = alClient
            TabOrder = 0
          end
        end
        object Panel149: TPanel
          AlignWithMargins = True
          Left = 24
          Top = 124
          Width = 355
          Height = 90
          Margins.Left = 24
          Margins.Right = 24
          Align = alTop
          TabOrder = 2
          object Label457: TLabel
            Left = 1
            Top = 1
            Width = 353
            Height = 13
            Align = alTop
            Alignment = taCenter
            AutoSize = False
            Caption = 'Resposta'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ExplicitLeft = 2
            ExplicitTop = 9
            ExplicitWidth = 329
          end
          object DBGrid50: TDBGrid
            Left = 1
            Top = 14
            Width = 353
            Height = 75
            Align = alClient
            DataSource = dsConsultarComprovanteResposta
            TabOrder = 0
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -11
            TitleFont.Name = 'Tahoma'
            TitleFont.Style = []
          end
        end
        object Panel150: TPanel
          Left = 0
          Top = 313
          Width = 403
          Height = 19
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 3
          DesignSize = (
            403
            19)
          object Label456: TLabel
            Left = 24
            Top = 3
            Width = 355
            Height = 13
            Alignment = taCenter
            Anchors = [akLeft, akTop, akRight]
            AutoSize = False
            Caption = 'Json Result'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ExplicitWidth = 331
          end
        end
        object Panel151: TPanel
          AlignWithMargins = True
          Left = 24
          Top = 220
          Width = 355
          Height = 90
          Margins.Left = 24
          Margins.Right = 24
          Align = alTop
          TabOrder = 4
          object Label458: TLabel
            Left = 1
            Top = 1
            Width = 353
            Height = 13
            Align = alTop
            Alignment = taCenter
            AutoSize = False
            Caption = 'Pagamento'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ExplicitTop = 0
            ExplicitWidth = 329
          end
          object DBGrid51: TDBGrid
            Left = 1
            Top = 14
            Width = 353
            Height = 75
            Align = alClient
            DataSource = dsConsultarComprovantePagamento
            TabOrder = 0
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -11
            TitleFont.Name = 'Tahoma'
            TitleFont.Style = []
          end
        end
      end
    end
    object TabSheet34: TTabSheet
      Caption = 'Bilhetagem'
      ImageIndex = 8
      object Panel152: TPanel
        Left = 0
        Top = 0
        Width = 377
        Height = 623
        Align = alLeft
        BevelOuter = bvNone
        TabOrder = 0
        object btnConsultarBilhetagem: TButton
          Left = 19
          Top = 279
          Width = 270
          Height = 25
          Caption = 'Consultar bilhetagem'
          TabOrder = 0
          OnClick = btnConsultarBilhetagemClick
        end
        object chkSemDataBilhetagem: TCheckBox
          Left = 19
          Top = 20
          Width = 97
          Height = 17
          Caption = 'Sem data'
          TabOrder = 1
          OnClick = chkSemDataBilhetagemClick
        end
        object pnlDadosBilhetagem: TPanel
          Left = 14
          Top = 44
          Width = 206
          Height = 214
          BevelOuter = bvNone
          TabOrder = 2
          object pnlDadosDataBilhetage: TPanel
            Left = 0
            Top = 0
            Width = 206
            Height = 108
            Align = alTop
            BevelOuter = bvNone
            TabOrder = 0
            object Label459: TLabel
              Left = 8
              Top = 2
              Width = 51
              Height = 13
              Caption = 'Data inicial'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label460: TLabel
              Left = 8
              Top = 58
              Width = 46
              Height = 13
              Caption = 'Data final'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object edtConsultaBilhetagemINI: TDateTimePicker
              Left = 8
              Top = 21
              Width = 186
              Height = 21
              Date = 45386.000000000000000000
              Time = 0.884340277778392200
              TabOrder = 0
            end
            object edtConsultaBilhetagemFIM: TDateTimePicker
              Left = 8
              Top = 77
              Width = 186
              Height = 21
              Date = 45386.000000000000000000
              Time = 0.884342280092823800
              TabOrder = 1
            end
          end
          object pnlDadosPageLimitBilhetagem: TPanel
            Left = 0
            Top = 108
            Width = 206
            Height = 101
            Align = alTop
            BevelOuter = bvNone
            TabOrder = 1
            object Label461: TLabel
              Left = 8
              Top = 4
              Width = 32
              Height = 13
              Caption = 'P'#225'gina'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label462: TLabel
              Left = 8
              Top = 52
              Width = 27
              Height = 13
              Caption = 'Limite'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object edtConsultaBilhetagemPagina: TEdit
              Left = 8
              Top = 23
              Width = 121
              Height = 21
              TabOrder = 0
            end
            object edtConsultaBilhetagemLimite: TEdit
              Left = 8
              Top = 71
              Width = 121
              Height = 21
              TabOrder = 1
            end
          end
        end
      end
      object Panel153: TPanel
        Left = 377
        Top = 0
        Width = 403
        Height = 623
        Align = alClient
        BevelOuter = bvNone
        TabOrder = 1
        object Panel155: TPanel
          AlignWithMargins = True
          Left = 24
          Top = 310
          Width = 355
          Height = 310
          Margins.Left = 24
          Margins.Right = 24
          Align = alClient
          TabOrder = 0
          object MemoResultConsultarBilhetagem: TMemo
            Left = 1
            Top = 1
            Width = 353
            Height = 308
            Align = alClient
            TabOrder = 0
          end
        end
        object Panel157: TPanel
          Left = 0
          Top = 288
          Width = 403
          Height = 19
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 1
          DesignSize = (
            403
            19)
          object Label465: TLabel
            Left = 24
            Top = 3
            Width = 355
            Height = 13
            Alignment = taCenter
            Anchors = [akLeft, akTop, akRight]
            AutoSize = False
            Caption = 'Json Result'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ExplicitWidth = 331
          end
        end
        object Panel154: TPanel
          AlignWithMargins = True
          Left = 24
          Top = 3
          Width = 355
          Height = 70
          Margins.Left = 24
          Margins.Right = 24
          Align = alTop
          TabOrder = 2
          object Label463: TLabel
            Left = 1
            Top = 1
            Width = 353
            Height = 13
            Align = alTop
            Alignment = taCenter
            AutoSize = False
            Caption = 'Resposta'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ExplicitLeft = 32
            ExplicitTop = 36
            ExplicitWidth = 331
          end
          object DBGrid52: TDBGrid
            Left = 1
            Top = 14
            Width = 353
            Height = 55
            Margins.Left = 10
            Margins.Top = 10
            Margins.Right = 10
            Margins.Bottom = 10
            Align = alClient
            DataSource = dsConsultarBilhetagemResposta
            TabOrder = 0
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -11
            TitleFont.Name = 'Tahoma'
            TitleFont.Style = []
          end
        end
        object Panel156: TPanel
          AlignWithMargins = True
          Left = 24
          Top = 185
          Width = 355
          Height = 100
          Margins.Left = 24
          Margins.Right = 24
          Align = alTop
          TabOrder = 3
          object Label464: TLabel
            Left = 1
            Top = 1
            Width = 353
            Height = 13
            Align = alTop
            Alignment = taCenter
            AutoSize = False
            Caption = 'Pagamentos'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ExplicitLeft = 32
            ExplicitTop = 36
            ExplicitWidth = 331
          end
          object DBGrid53: TDBGrid
            Left = 1
            Top = 14
            Width = 353
            Height = 85
            Align = alClient
            DataSource = dsConsultarBilhetagemPagamentos
            TabOrder = 0
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -11
            TitleFont.Name = 'Tahoma'
            TitleFont.Style = []
          end
        end
        object Panel158: TPanel
          AlignWithMargins = True
          Left = 24
          Top = 79
          Width = 355
          Height = 100
          Margins.Left = 24
          Margins.Right = 24
          Align = alTop
          TabOrder = 4
          object Label466: TLabel
            Left = 1
            Top = 1
            Width = 353
            Height = 13
            Align = alTop
            Alignment = taCenter
            AutoSize = False
            Caption = 'Pagadores'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ExplicitLeft = 32
            ExplicitTop = 36
            ExplicitWidth = 331
          end
          object DBGrid54: TDBGrid
            Left = 1
            Top = 14
            Width = 353
            Height = 85
            Align = alClient
            DataSource = dsConsultarBilhetagemPagadores
            TabOrder = 0
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -11
            TitleFont.Name = 'Tahoma'
            TitleFont.Style = []
          end
        end
      end
    end
    object TabSheet35: TTabSheet
      Caption = 'WebHooks'
      ImageIndex = 9
      object Panel159: TPanel
        Left = 0
        Top = 0
        Width = 377
        Height = 623
        Align = alLeft
        BevelOuter = bvNone
        TabOrder = 0
        object rgmetodoWebhooks: TRadioGroup
          AlignWithMargins = True
          Left = 20
          Top = 15
          Width = 354
          Height = 49
          Margins.Left = 20
          Margins.Top = 15
          Align = alTop
          Caption = 'Tipo de requisi'#231#227'o'
          Columns = 3
          ItemIndex = 0
          Items.Strings = (
            'Cadastro (POST)'
            'Atualiza'#231#227'o (PUT)'
            'Exclus'#227'o (DELETE)')
          TabOrder = 0
          OnClick = rgmetodoWebhooksClick
        end
        object GroupBox23: TGroupBox
          AlignWithMargins = True
          Left = 20
          Top = 70
          Width = 354
          Height = 550
          Margins.Left = 20
          Align = alClient
          Caption = 'Dados'
          TabOrder = 1
          object Label468: TLabel
            Left = 11
            Top = 69
            Width = 113
            Height = 13
            Caption = 'Tipo de notifica'#231#227'o*'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label469: TLabel
            Left = 11
            Top = 19
            Width = 133
            Height = 13
            Caption = 'CPF / CNPJ do Pagador*'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label470: TLabel
            Left = 11
            Top = 115
            Width = 24
            Height = 13
            Caption = 'Email'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label471: TLabel
            Left = 11
            Top = 276
            Width = 3
            Height = 13
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lblWebhooksAccountHash: TLabel
            Left = 167
            Top = 19
            Width = 153
            Height = 13
            Caption = 'UniqueID* (PUT ou DELETE)'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            Visible = False
          end
          object Label467: TLabel
            Left = 11
            Top = 155
            Width = 41
            Height = 13
            Caption = 'Email CC'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label473: TLabel
            Left = 11
            Top = 278
            Width = 19
            Height = 13
            Caption = 'URL'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label474: TLabel
            Left = 11
            Top = 326
            Width = 171
            Height = 13
            Caption = 'Telefone celular da Software House'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label475: TLabel
            Left = 11
            Top = 367
            Width = 39
            Height = 13
            Caption = 'Eventos'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object edtWebhooksTipoNotificacao: TEdit
            Left = 11
            Top = 88
            Width = 290
            Height = 21
            Color = 15000804
            ReadOnly = True
            TabOrder = 2
            Text = 'webhook'
          end
          object edtWebhooksCNPJPagador: TEdit
            Left = 10
            Top = 38
            Width = 151
            Height = 21
            TabOrder = 0
            Text = '81797239000136'
          end
          object edtWebhooksEmail: TEdit
            Left = 11
            Top = 133
            Width = 290
            Height = 21
            TabOrder = 3
          end
          object btnCadastrarAlterarWebhook: TButton
            Left = 11
            Top = 490
            Width = 290
            Height = 25
            Caption = 'Cadastrar'
            TabOrder = 9
            OnClick = btnCadastrarAlterarWebhookClick
          end
          object edtWebhooksAccountHash: TEdit
            Left = 167
            Top = 38
            Width = 134
            Height = 21
            TabOrder = 1
            Visible = False
          end
          object edtWebhooksEmailCC: TEdit
            Left = 11
            Top = 172
            Width = 290
            Height = 21
            TabOrder = 4
          end
          object edtWebhookURL: TEdit
            Left = 11
            Top = 294
            Width = 290
            Height = 21
            TabOrder = 6
            Text = 'https://seusite.com.br/tecnospeed'
          end
          object edtWebhookTelefoneSH: TEdit
            Left = 11
            Top = 342
            Width = 290
            Height = 21
            TabOrder = 7
            Text = '21912345678'
          end
          object mmoWebhookEventos: TMemo
            Left = 11
            Top = 386
            Width = 290
            Height = 87
            Lines.Strings = (
              'PAID'
              'SCHEDULED'
              'CANCELLED'
              'REJECTED'
              'REFUNDED'
              'STATEMENT')
            TabOrder = 8
          end
          object GroupBox24: TGroupBox
            Left = 11
            Top = 199
            Width = 290
            Height = 73
            Caption = 'Autentica'#231#227'o Header'
            TabOrder = 5
            object Label472: TLabel
              Left = 8
              Top = 26
              Width = 40
              Height = 13
              Caption = 'Usu'#225'rio:'
            end
            object Label476: TLabel
              Left = 14
              Top = 48
              Width = 34
              Height = 13
              Caption = 'Senha:'
            end
            object edtWebhookHeaderUser: TEdit
              Left = 53
              Top = 22
              Width = 220
              Height = 21
              TabOrder = 0
            end
            object edtWebhookHeaderPassword: TEdit
              Left = 53
              Top = 45
              Width = 220
              Height = 21
              TabOrder = 1
            end
          end
        end
      end
      object Panel160: TPanel
        Left = 377
        Top = 0
        Width = 403
        Height = 623
        Align = alClient
        BevelOuter = bvNone
        TabOrder = 1
        object Panel161: TPanel
          AlignWithMargins = True
          Left = 24
          Top = 310
          Width = 355
          Height = 310
          Margins.Left = 24
          Margins.Right = 24
          Align = alClient
          TabOrder = 0
          object MemoResultWebhooks: TMemo
            Left = 1
            Top = 1
            Width = 353
            Height = 308
            Align = alClient
            TabOrder = 0
          end
        end
        object Panel162: TPanel
          Left = 0
          Top = 288
          Width = 403
          Height = 19
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 1
          DesignSize = (
            403
            19)
          object Label477: TLabel
            Left = 24
            Top = 3
            Width = 355
            Height = 13
            Alignment = taCenter
            Anchors = [akLeft, akTop, akRight]
            AutoSize = False
            Caption = 'Json Result'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ExplicitWidth = 331
          end
        end
        object Panel163: TPanel
          AlignWithMargins = True
          Left = 24
          Top = 3
          Width = 355
          Height = 70
          Margins.Left = 24
          Margins.Right = 24
          Align = alTop
          TabOrder = 2
          object Label478: TLabel
            Left = 1
            Top = 1
            Width = 353
            Height = 13
            Align = alTop
            Alignment = taCenter
            AutoSize = False
            Caption = 'Resposta'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ExplicitLeft = 32
            ExplicitTop = 36
            ExplicitWidth = 331
          end
          object DBGrid55: TDBGrid
            Left = 1
            Top = 14
            Width = 353
            Height = 55
            Margins.Left = 10
            Margins.Top = 10
            Margins.Right = 10
            Margins.Bottom = 10
            Align = alClient
            DataSource = dsWebhookResposta
            TabOrder = 0
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -11
            TitleFont.Name = 'Tahoma'
            TitleFont.Style = []
          end
        end
        object Panel164: TPanel
          AlignWithMargins = True
          Left = 24
          Top = 185
          Width = 355
          Height = 100
          Margins.Left = 24
          Margins.Right = 24
          Align = alTop
          TabOrder = 3
          object Label480: TLabel
            Left = 1
            Top = 1
            Width = 353
            Height = 13
            Align = alTop
            Alignment = taCenter
            AutoSize = False
            Caption = 'Happen'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ExplicitTop = 0
            ExplicitWidth = 329
          end
          object DBGrid56: TDBGrid
            Left = 1
            Top = 14
            Width = 353
            Height = 85
            Align = alClient
            DataSource = dsWebhookHappen
            TabOrder = 0
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -11
            TitleFont.Name = 'Tahoma'
            TitleFont.Style = []
          end
        end
        object Panel165: TPanel
          AlignWithMargins = True
          Left = 24
          Top = 79
          Width = 355
          Height = 100
          Margins.Left = 24
          Margins.Right = 24
          Align = alTop
          TabOrder = 4
          object Label481: TLabel
            Left = 1
            Top = 1
            Width = 353
            Height = 13
            Align = alTop
            Alignment = taCenter
            AutoSize = False
            Caption = 'Headers'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ExplicitLeft = 32
            ExplicitTop = 36
            ExplicitWidth = 331
          end
          object DBGrid57: TDBGrid
            Left = 1
            Top = 14
            Width = 353
            Height = 85
            Align = alClient
            DataSource = dsWebhookHeaders
            TabOrder = 0
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -11
            TitleFont.Name = 'Tahoma'
            TitleFont.Style = []
          end
        end
      end
    end
  end
  object dsPagador: TDataSource
    Left = 998
    Top = 193
  end
  object dsContas: TDataSource
    Left = 998
    Top = 369
  end
  object dsPagamentosTituloPagamento: TDataSource
    Left = 998
    Top = 473
  end
  object dsPagamentosGeralBeneficiario: TDataSource
    Left = 998
    Top = 385
  end
  object dsPagamentosGeralOcorrencias: TDataSource
    Left = 998
    Top = 393
  end
  object dsPagamentosGeralPagamento: TDataSource
    Left = 998
    Top = 377
  end
  object dsPagamentosTituloBeneficiario: TDataSource
    Left = 998
    Top = 345
  end
  object dsPagamentosTituloTAG: TDataSource
    Left = 998
    Top = 561
  end
  object dsPagamentosGeralTAG: TDataSource
    Left = 998
    Top = 265
  end
  object dsPagamentosTransferenciaPagamento: TDataSource
    Left = 998
    Top = 545
  end
  object dsPagamentosTransferenciaBeneficiario: TDataSource
    Left = 998
    Top = 305
  end
  object dsPagamentosTransferenciaTAG: TDataSource
    Left = 998
    Top = 329
  end
  object dsPagamentosSalarioBeneficiario: TDataSource
    Left = 998
    Top = 233
  end
  object dsPagamentosSalarioPagamento: TDataSource
    Left = 998
    Top = 465
  end
  object dsPagamentosSalarioTAG: TDataSource
    Left = 998
    Top = 513
  end
  object dsPagamentosGAREPagamento: TDataSource
    Left = 998
    Top = 393
  end
  object dsPagamentosGARETAG: TDataSource
    Left = 998
    Top = 457
  end
  object dsPagamentosIPVAPagamento: TDataSource
    Left = 998
    Top = 377
  end
  object dsPagamentosIPVATAG: TDataSource
    Left = 998
    Top = 169
  end
  object dsPagamentosDPVATPagamento: TDataSource
    Left = 998
    Top = 433
  end
  object dsPagamentosDPVATTAG: TDataSource
    Left = 998
    Top = 265
  end
  object dsPagamentosDARFPagamento: TDataSource
    Left = 998
    Top = 425
  end
  object dsPagamentosDARFTAG: TDataSource
    Left = 998
    Top = 377
  end
  object dsPagamentosGPSPagamento: TDataSource
    Left = 998
    Top = 305
  end
  object dsPagamentosGPSTAG: TDataSource
    Left = 998
    Top = 385
  end
  object dsPagamentosFGTSPagamento: TDataSource
    Left = 998
    Top = 257
  end
  object dsPagamentosFGTSTAG: TDataSource
    Left = 998
    Top = 361
  end
  object dsPagamentosDiversosPagamento: TDataSource
    Left = 998
    Top = 473
  end
  object dsPagamentosDiversosTAG: TDataSource
    Left = 998
    Top = 217
  end
  object dsPagamentosSalarioLotePagamento: TDataSource
    Left = 998
    Top = 193
  end
  object dsPagamentosSalarioLoteBeneficiario: TDataSource
    Left = 998
    Top = 497
  end
  object dsPagamentosSalarioLoteTAG: TDataSource
    Left = 998
    Top = 289
  end
  object dsPagamentosTransferenciaLotePagamento: TDataSource
    Left = 998
    Top = 201
  end
  object dsPagamentosTransferenciaLoteBeneficiario: TDataSource
    Left = 998
    Top = 385
  end
  object dsPagamentosTransferenciaLoteTAG: TDataSource
    Left = 998
    Top = 249
  end
  object dsPagamentosConsultaLotePagamento: TDataSource
    Left = 998
    Top = 377
  end
  object dsPagamentosConsultaLoteBeneficiario: TDataSource
    Left = 998
    Top = 369
  end
  object dsPagamentosConsultaLoteOcorrencias: TDataSource
    Left = 998
    Top = 369
  end
  object dsPagamentosConsultaLoteTAG: TDataSource
    Left = 998
    Top = 345
  end
  object dsPagamentosTransferenciaLoteResposta: TDataSource
    Left = 998
    Top = 185
  end
  object dsPagamentosSalarioLoteResposta: TDataSource
    Left = 998
    Top = 465
  end
  object dsRemessaResposta: TDataSource
    Left = 998
    Top = 417
  end
  object dsRemessaPagamento: TDataSource
    Left = 998
    Top = 449
  end
  object dsConsultarRemessaResposta: TDataSource
    Left = 1009
    Top = 488
  end
  object dsConsultarRemessaPagamento: TDataSource
    Left = 993
    Top = 504
  end
  object SaveDialog1: TSaveDialog
    Filter = 'Arquivo de remessa|*.rem; *.txt'
    Title = 'Selecione o local para salvar o arquivo de remeesa'
    Left = 992
    Top = 440
  end
  object dsCancelarRemessaResposta: TDataSource
    Left = 1017
    Top = 464
  end
  object dsCancelarRemessaPagamento: TDataSource
    Left = 993
    Top = 336
  end
  object OpenDialog1: TOpenDialog
    Filter = 'Arquivo de retorno|*.ret; *.txt'
    Title = 'Selecione o arquivo de retorno'
    Left = 1016
    Top = 560
  end
  object dsEnviarRetornoResposta: TDataSource
    Left = 1001
    Top = 496
  end
  object dsConsultarRetornoResposta: TDataSource
    Left = 993
    Top = 376
  end
  object dsConsultarRetornoPagamento: TDataSource
    Left = 993
    Top = 464
  end
  object dsConsultarComprovanteResposta: TDataSource
    Left = 993
    Top = 424
  end
  object dsConsultarComprovantePagamento: TDataSource
    Left = 1001
    Top = 528
  end
  object dsConsultarBilhetagemResposta: TDataSource
    Left = 695
    Top = 333
  end
  object dsConsultarBilhetagemPagadores: TDataSource
    Left = 428
    Top = 384
  end
  object dsConsultarBilhetagemPagamentos: TDataSource
    Left = 396
    Top = 456
  end
  object dsWebhookResposta: TDataSource
    Left = 589
    Top = 353
  end
  object dsWebhookHeaders: TDataSource
    Left = 452
    Top = 176
  end
  object dsWebhookHappen: TDataSource
    Left = 510
    Top = 308
  end
end
