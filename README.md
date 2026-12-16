# Organizador Automático de Ficheiros

**Disciplina:** Tecnologias de Scripting e Automação  
**Autores:** Matilde Monteiro e Guilherme Amorim  
**Linguagem:** Bash

## 1. Objetivo do Projeto

O projeto consiste no desenvolvimento de um script em Bash que permite organizar automaticamente os ficheiros de uma pasta.

O programa identifica a extensão de cada ficheiro, cria as pastas necessárias e move os ficheiros para a respetiva categoria.

O objetivo é facilitar a organização de ficheiros, evitando que o utilizador tenha de os separar manualmente.

## 2. Funcionalidades

O programa disponibiliza as seguintes funcionalidades:

- Menu interativo no terminal.
- Seleção de uma pasta e verificação de que existe.
- Organização automática dos ficheiros por extensão.
- Modo de simulação, que permite visualizar o resultado sem mover os ficheiros.
- Criação automática das pastas de destino.
- Proteção contra ficheiros com o mesmo nome, acrescentando um número ao novo ficheiro em vez de substituir o existente.
- Apresentação de um resumo dos ficheiros organizados.
- Criação e consulta de relatórios.
- Consulta das estatísticas da última organização realizada durante a sessão.
- Funcionalidades extra para organizar documentos por autor e consultar coordenadas GPS através dos metadados.

## 3. Categorias de Ficheiros

O programa identifica as extensões e organiza os ficheiros nas seguintes categorias:

| Categoria | Extensões |
|---|---|
| Documentos | pdf, doc, docx, txt, odt, ppt, pptx, xls, xlsx |
| Imagens | jpg, jpeg, png, gif, bmp, svg, webp |
| Música | mp3, wav, flac, aac, ogg |
| Vídeos | mp4, avi, mkv, mov, wmv |
| Compactados | zip, rar, 7z, tar, gz |
| Outros | Ficheiros sem extensão ou com extensões não reconhecidas |

A identificação das extensões não distingue letras maiúsculas de minúsculas.

## 4. Requisitos

Para executar o programa são necessários:

- Um sistema Linux com Bash.
- Comandos habituais do sistema, como `find`, `sort`, `sed`, `tr` e `tee`.
- ExifTool, necessário apenas para as funcionalidades extra relacionadas com metadados.

Em Ubuntu ou Debian, o ExifTool pode ser instalado através dos seguintes comandos:

```bash
sudo apt update
sudo apt install libimage-exiftool-perl
```

## 5. Como Executar o Programa

No terminal, abrir a pasta onde se encontra o projeto e executar os seguintes comandos:

Dar permissão de execução ao script:

```bash
chmod +x "script 1.sh"
```

Iniciar o programa:

```bash
./"script 1.sh"
```

Também é possível executar diretamente através do Bash:

```bash
bash "script 1.sh"
```

## 6. Opções do Menu

O programa apresenta um menu interativo com as seguintes opções:

| Opção | Funcionalidade |
|---|---|
| 1 | Escolher a pasta que será organizada. |
| 2 | Organizar os ficheiros, movendo-os para as respetivas categorias. |
| 3 | Simular a organização, sem mover os ficheiros. |
| 4 | Consultar as estatísticas da última organização da sessão. |
| 5 | Consultar o relatório mais recente. |
| 6 | Organizar documentos por autor através dos metadados. |
| 7 | Consultar coordenadas GPS disponíveis nos metadados das imagens. |
| 0 | Sair do programa. |

**Recomendação:** antes de organizar os ficheiros, é aconselhável utilizar primeiro a opção 3, que permite simular a organização sem alterar a pasta original.

Depois de confirmar o resultado, pode ser utilizada a opção 2.

## 7. Relatórios

O programa cria automaticamente uma pasta chamada `relatorios`, junto ao script.

Nesta pasta são guardados os relatórios das organizações realizadas e das consultas GPS, incluindo a data e a hora no nome dos ficheiros.

## 8. Funcionalidades Extra

### 8.1. Organização de Documentos por Autor

A opção 6 utiliza o ExifTool para tentar obter o nome do autor ou criador através dos metadados de documentos PDF, DOC, DOCX e ODT.

Os documentos encontrados são organizados dentro da pasta `Por_Autor`, sendo criada uma subpasta para cada autor.

Quando não existe informação sobre o autor nos metadados, é utilizada a pasta `Autor desconhecido`.

### 8.2. Consulta de Coordenadas GPS

A opção 7 permite consultar os metadados de imagens JPG, JPEG e PNG à procura de coordenadas geográficas.

Quando existem coordenadas GPS, o programa apresenta a latitude e a longitude no terminal e guarda os resultados num relatório.

Nem todas as imagens possuem esta informação. A sua existência depende dos metadados guardados no próprio ficheiro.

## 9. Limitações Conhecidas

- A organização principal analisa os ficheiros que estão diretamente dentro da pasta escolhida, não percorrendo as respetivas subpastas.
- As estatísticas são mantidas apenas durante a execução atual do programa.
- As opções 6 e 7 dependem da instalação do ExifTool e da existência dos respetivos metadados.
- A opção de organização por autor considera documentos na pasta inicial e na pasta `Documentos`.
- A consulta GPS considera imagens na pasta inicial e na pasta `Imagens`.

## 10. Testes

As instruções de utilização e os casos de teste estão disponíveis no ficheiro [testes/README.md](testes/README.md).

Este documento apresenta os passos necessários para testar as funcionalidades do programa e registar os resultados obtidos.

## 11. Estrutura do Repositório

```text
projeto_scripting/
├── README.md
├── script 1.sh
└── testes/
    └── README.md
```
