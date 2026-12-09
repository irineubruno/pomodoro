# Pomodoro Desktop — telas e guia de uso

Aplicativo de temporizador para Linux desenvolvido com Flutter, Dart e Material 3.
Organize períodos de concentração de 25 minutos e descansos de 5 minutos.

Repositório: [irineubruno/pomodoro](https://github.com/irineubruno/pomodoro).

## 1. Tela de foco

![Temporizador de foco](images/01-foco.png)

O aplicativo inicia no modo **Tempo de Foco**, com 25 minutos. Clique no botão
com o ícone de reprodução para iniciar a contagem regressiva.

## 2. Temporizador em execução

![Contagem regressiva em execução](images/02-em-execucao.png)

Durante a contagem, o botão principal mostra o ícone de pausa. O tempo diminui
a cada segundo. Clique nesse botão para interromper a contagem temporariamente.

## 3. Sessão pausada

![Sessão pausada](images/03-pausado.png)

Ao pausar, o tempo restante é preservado. Clique em reproduzir para continuar.
O botão com a seta circular reinicia o tempo do modo atual e interrompe a contagem.

## 4. Pausa curta

![Temporizador de pausa curta](images/04-pausa-curta.png)

Clique em **Pular para Pausa** para preparar um descanso de 5 minutos.
O botão **Voltar para Foco** retorna ao período de concentração.
Trocar o modo reinicia o tempo e deixa a contagem parada até você iniciá-la.

Quando uma sessão termina, o aplicativo prepara automaticamente o outro modo.
O próximo período deve ser iniciado manualmente. O aplicativo atual não inclui
pausa longa, histórico ou contador de sessões; o estado fica em memória durante a execução.

## Executar localmente

Instale o Flutter SDK com suporte a Linux Desktop. No Ubuntu/Debian, instale
também as ferramentas nativas:

```bash
sudo apt install -y clang cmake ninja-build g++ pkg-config libgtk-3-dev
```

Clone e execute:

```bash
git clone https://github.com/irineubruno/pomodoro.git
cd pomodoro
flutter doctor
flutter pub get
flutter run -d linux
```

Durante o desenvolvimento, pressione `r` no terminal para hot reload ou `R`
para reiniciar o aplicativo.

## Validar e gerar uma versão de produção

```bash
flutter analyze
flutter test
flutter build linux --release
./build/linux/x64/release/bundle/pomodoro_app
```

Para distribuir a versão Linux, mantenha a pasta `bundle` completa, incluindo
as bibliotecas e os arquivos de dados.

## Arquivos principais

| Caminho | Conteúdo |
| --- | --- |
| `lib/main.dart` | Interface e lógica do temporizador |
| `test/widget_test.dart` | Teste da tela inicial |
| `linux/` | Configuração nativa do aplicativo Linux |
| `docs/images/` | Capturas reais da janela do aplicativo |
| `pubspec.yaml` | Dependências e metadados |

## Enviar alterações ao GitHub

Na raiz do projeto, depois de revisar as alterações:

```bash
git status
git add README.md docs/
git commit -m "Documenta aplicativo com capturas de tela"
git push -u origin main
```

As imagens usam caminhos relativos, de modo que o GitHub as exibe junto com
este documento. Envie a pasta `docs/images/` junto com os arquivos Markdown.
