# Pomodoro Desktop

Um temporizador Pomodoro para Linux Desktop, criado com Flutter e Material 3.
Ele ajuda a organizar ciclos de concentração e descanso em uma interface escura,
simples e adaptável a diferentes tamanhos de janela.

## Recursos

- Temporizador de foco de 25 minutos.
- Pausa curta de 5 minutos e pausa longa de 15 minutos.
- Iniciar, pausar e reiniciar a sessão atual.
- Troca manual entre os modos de foco e pausa.
- Alternância automática ao terminar uma sessão.
- Pausa longa a cada quatro sessões de foco concluídas.
- Contador de sessões finalizadas durante a execução do aplicativo.

## Requisitos

- [Flutter SDK](https://docs.flutter.dev/get-started/install) estável, com suporte a Linux Desktop.
- Linux com os pacotes nativos de compilação e GTK 3.

Para instalar as dependências no Ubuntu/Debian:

```bash
sudo apt install -y clang cmake ninja-build g++ pkg-config libgtk-3-dev
```

Confira se o ambiente está pronto com:

```bash
flutter doctor
```

O resultado deve indicar que o dispositivo `Linux (desktop)` está disponível.

## Executar em desenvolvimento

Clone o repositório e entre na pasta do projeto:

```bash
git clone https://github.com/irineubruno/pomodoro.git
cd pomodoro
```

Baixe as dependências e execute o aplicativo Linux:

```bash
flutter pub get
flutter run -d linux
```

Durante a execução, use `r` no terminal para hot reload e `R` para reiniciar o app.

## Gerar build de produção

Para criar o pacote otimizado do Linux:

```bash
flutter build linux --release
```

O executável e os arquivos necessários ficam em:

```text
build/linux/x64/release/bundle/
```

Execute-o com:

```bash
./build/linux/x64/release/bundle/pomodoro_app
```

> O diretório `bundle` deve permanecer completo: o executável depende das bibliotecas que o acompanham.

## Qualidade

Antes de enviar alterações, execute:

```bash
flutter analyze
flutter test
```

## Estrutura

```text
lib/main.dart          Aplicativo e lógica do temporizador
test/widget_test.dart  Teste de renderização da tela inicial
linux/                 Runner e configuração nativa do Linux
pubspec.yaml           Metadados e dependências do Flutter
```

## Como o ciclo funciona

1. Inicie uma sessão de **Foco** de 25 minutos.
2. Ao terminar, o app seleciona uma **Pausa curta** de 5 minutos.
3. Depois da pausa, um novo ciclo de foco é preparado.
4. A cada quatro sessões de foco concluídas, a próxima pausa será a **Pausa longa** de 15 minutos.

O próximo temporizador é preparado automaticamente, mas não inicia sozinho. Isso permite decidir quando começar a nova sessão.

## Tecnologias

- Flutter
- Dart
- Material 3
- Flutter Linux Desktop

## Contribuições

1. Crie uma branch: `git checkout -b minha-melhoria`.
2. Faça as alterações e valide com `flutter analyze` e `flutter test`.
3. Crie um commit descritivo.
4. Envie a branch e abra um Pull Request.
