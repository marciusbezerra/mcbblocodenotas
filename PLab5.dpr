program PLab5;

uses
  Forms,
  ULab5 in 'ULab5.pas' {Form1};

{$R *.RES}

begin
  Application.Initialize;
  Application.Title := 'M C Bezerra Bloco de notas';
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
