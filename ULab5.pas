unit ULab5;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Menus, StdCtrls, ExtCtrls, Buttons, clipbrd;

type
  TForm1 = class(TForm)
    MainMenu1: TMainMenu;
    Arquivo1: TMenuItem;
    Editar1: TMenuItem;
    Abrir1: TMenuItem;
    Gravar1: TMenuItem;
    N1: TMenuItem;
    Sair1: TMenuItem;
    Copiar1: TMenuItem;
    Recortar1: TMenuItem;
    Colar1: TMenuItem;
    Panel1: TPanel;
    Memo1: TMemo;
    Panel2: TPanel;
    Label1: TLabel;
    EditBox: TEdit;
    dlgAbrir: TOpenDialog;
    dlgSalvar: TSaveDialog;
    sbAbrir: TSpeedButton;
    sbNovo: TSpeedButton;
    sbSalvar: TSpeedButton;
    Novo1: TMenuItem;
    procedure Copiar1Click(Sender: TObject);
    procedure Recortar1Click(Sender: TObject);
    procedure Colar1Click(Sender: TObject);
    procedure Sair1Click(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure Abrir1Click(Sender: TObject);
    procedure Memo1Change(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Novo1Click(Sender: TObject);
    procedure Gravar1Click(Sender: TObject);
    procedure Editar1Click(Sender: TObject);
    procedure sbAbrirClick(Sender: TObject);
    procedure sbNovoClick(Sender: TObject);
    procedure sbSalvarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;
  arquivo : string;      
implementation

{$R *.DFM}

procedure TForm1.Copiar1Click(Sender: TObject);
begin
        memo1.CopyToClipboard;
end;

procedure TForm1.Recortar1Click(Sender: TObject);
begin
        memo1.CutToClipboard;
end;

procedure TForm1.Colar1Click(Sender: TObject);
begin
        memo1.PasteFromClipboard;
end;

procedure TForm1.Sair1Click(Sender: TObject);
begin
        close;
end;

procedure TForm1.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
        if sbsalvar.Enabled then
        if messagebox(handle,pchar('Deseja perder as modificações?'),pchar('Sair'),mb_yesno + mb_iconquestion) = idno then
                canclose:=false;
end;

procedure TForm1.Abrir1Click(Sender: TObject);
        var ret : integer;
begin
        if sbsalvar.Enabled then
        begin
                ret := messagebox(handle,pchar('Deseja perder as alterações em '+Arquivo+'?'),pchar('Novo'),mb_yesnocancel+mb_iconquestion);
                if (ret = idno) or (ret = idcancel) then exit;
        end;
        dlgabrir.Filter := 'Arquivos de texto|*.txt';
        if dlgabrir.Execute then
        begin
                arquivo:=dlgabrir.filename;
                memo1.Lines.LoadFromFile(arquivo);
                caption := 'M C Bezerra Bloco de notas - ['+arquivo+']';
                sbsalvar.Enabled:=false;
                Gravar1.Enabled:=false;
        end;
end;

procedure TForm1.Memo1Change(Sender: TObject);
begin
        if not sbsalvar.Enabled then
        begin
                sbsalvar.Enabled:=true;
                Gravar1.Enabled:=true;
        end;
end;

procedure TForm1.FormShow(Sender: TObject);
begin
        arquivo:='[Intitulado]';
        sbsalvar.Enabled:=false;
        gravar1.Enabled:=false;
        caption := 'M C Bezerra Bloco de notas - [Intitulado]';
end;

procedure TForm1.Novo1Click(Sender: TObject);
        var ret : integer;
begin
        if sbsalvar.Enabled then
        begin
                ret := messagebox(handle,pchar('Deseja perder as alterações em '+Arquivo+'?'),pchar('Novo'),mb_yesnocancel+mb_iconquestion);
                if (ret = idno) or (ret = idcancel) then exit;
        end;
        arquivo:='[Intitulado]';
        memo1.Lines.Clear;
        caption := 'M C Bezerra Bloco de notas - [Intitulado]';
        sbsalvar.Enabled:=false;
        Gravar1.Enabled:=false;
end;

procedure TForm1.Gravar1Click(Sender: TObject);
begin
        if arquivo='[Intitulado]' then
        begin
                dlgsalvar.Options:=[ofOverwritePrompt]; 
                dlgsalvar.DefaultExt:='TXT';
                dlgsalvar.Filter:='Arquivos de texto|*.txt';
                if dlgsalvar.Execute then
                begin
                        arquivo:=dlgsalvar.FileName;
                        memo1.Lines.SaveToFile(arquivo);
                        sbsalvar.Enabled:=false;
                        gravar1.Enabled:=false;
                        caption := 'M C Bezerra Bloco de notas - ['+arquivo+']';
                end;
        end
        else
        begin
                memo1.Lines.SaveToFile(arquivo);
                sbsalvar.Enabled:=false;
                gravar1.Enabled:=false;
                caption := 'M C Bezerra Bloco de notas - ['+arquivo+']';
        end;
end;

procedure TForm1.Editar1Click(Sender: TObject);
begin
        if Clipboard.HasFormat(CF_TEXT) then
                colar1.Enabled := true
        else
                colar1.Enabled := false;
        if length(memo1.SelText)>0 then
        begin
                copiar1.Enabled:=true;
                recortar1.Enabled:=true;
        end
        else
        begin
                copiar1.Enabled:=false;
                recortar1.Enabled:=false;
        end;
end;

procedure TForm1.sbAbrirClick(Sender: TObject);
begin
        Abrir1Click(nil);
end;

procedure TForm1.sbNovoClick(Sender: TObject);
begin
        Novo1Click(nil);
end;

procedure TForm1.sbSalvarClick(Sender: TObject);
begin
        Gravar1Click(nil);
end;

end.
