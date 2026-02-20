unit uFrameManager;

interface

uses
  System.SysUtils, System.Classes, System.Generics.Collections,
  FMX.Types, FMX.Controls, FMX.Layouts, FMX.Ani;

type
  TFrameManager = class
  private
    FContainer: TLayout;
    FHistory: TStack<TFmxObject>;
    FCurrent: TFmxObject;

    procedure AnimarEntrada(AObj: TFmxObject);
    procedure PrepararVisual(AObj: TFmxObject);

  public
    constructor Create(AContainer: TLayout);
    destructor Destroy; override;

    // Abre um frame dentro do layout
    procedure Abrir(AObj: TFmxObject);

    // Volta para a tela anterior
    procedure Voltar;

    // Limpa histórico e esconde todas as telas
    procedure Limpar;
  end;

implementation

uses
  Vcl.Forms, System.Math, uFunctions;

{ TFrameManager }

constructor TFrameManager.Create(AContainer: TLayout);
begin
  inherited Create;
  FContainer := AContainer;
  FHistory := TStack<TFmxObject>.Create;
  FCurrent := nil;
end;

destructor TFrameManager.Destroy;
begin
  FHistory.Free;
  inherited;
end;

procedure TFrameManager.Limpar;
var
  I: Integer;
begin
  FHistory.Clear;
  FCurrent := nil;

  for I := 0 to FContainer.ControlsCount - 1 do
    FContainer.Controls[I].Visible := False;
end;

// Prepara o frame para ser exibido
procedure TFrameManager.PrepararVisual(AObj: TFmxObject);
var
  LControl: TControl;
  LScale: Single;

begin
   if not (AObj is TControl) then
      Exit;

   LControl := TControl(AObj);

   if LControl.Parent <> FContainer then
      LControl.Parent := FContainer;

   LScale := TFunctions.GetCurrentScale(LControl);

   if SameValue(LScale, 1.0, 0.01) then
   begin
      LControl.Height := 816;
      LControl.Width  := 1476;

   end
   else
   begin
      LControl.Height := 600;
      LControl.Width  := 1120;

   end;

   LControl.Align := TAlignLayout.Center;
   LControl.Visible := True;
   LControl.BringToFront;

end;

// Anima a entrada do frame
procedure TFrameManager.AnimarEntrada(AObj: TFmxObject);
begin
  if AObj is TControl then
  begin
    TControl(AObj).Opacity := 0;
    TControl(AObj).Position.X := 50;

    TAnimator.AnimateFloat(AObj, 'Opacity', 1, 0.25);
    TAnimator.AnimateFloat(AObj, 'Position.X', 0, 0.25);
  end;
end;

// Abre um novo frame
procedure TFrameManager.Abrir(AObj: TFmxObject);
begin
  // Esconde o frame atual e guarda no histórico
  if Assigned(FCurrent) then
    FHistory.Push(FCurrent);

  FCurrent := AObj;

  PrepararVisual(AObj);
  AnimarEntrada(AObj);

end;

// Volta para o frame anterior
procedure TFrameManager.Voltar;
var
  LPrev: TFmxObject;
begin
  if FHistory.Count = 0 then
  begin
    // Nenhum histórico: apenas esconde o atual
    if Assigned(FCurrent) and (FCurrent is TControl) then
      TControl(FCurrent).Visible := False;
    FCurrent := nil;
    Exit;
  end;

  // Esconde o frame atual
  if Assigned(FCurrent) and (FCurrent is TControl) then
    TControl(FCurrent).Visible := False;

  // Mostra o frame anterior
  LPrev := FHistory.Pop;
  FCurrent := LPrev;

  if Assigned(FCurrent) and (FCurrent is TControl) then
    TControl(FCurrent).Visible := True;
end;

end.

