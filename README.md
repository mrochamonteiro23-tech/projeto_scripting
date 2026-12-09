# projeto_scripting

## Autores
- Matilde Monteiro
- Guilherme Amorim

## Ideia do Projeto
**Organizador Automático de Ficheiros** em Bash

A ideia principal é desenvolver um script que **facilite a organização de ficheiros**, sem que o utilizador tenha de os separar manualmente.

Podemos estruturar o projeto desta forma:

### 1\. Objetivo do projeto

Criar um script em Bash que **organize automaticamente** os ficheiros de uma pasta, separando-os por categorias de acordo com a sua extensão.

### 2\. Funcionamento

1. O utilizador executa o script.
2. Escolhe ou indica a pasta que pretende organizar.
3. O script analisa os ficheiros existentes.
4. Identifica o tipo de cada ficheiro através da extensão.
5. Cria automaticamente as pastas necessárias.
6. Move os ficheiros para as respetivas categorias.

### 3\. Categorias de ficheiros

| Categoria | Extensões |
| --- | --- |
| Documentos | .pdf, .docx, .txt, .odt |
| Imagens | .jpg, .png, .jpeg, .gif |
| Música | .mp3, .wav, .flac |
| Vídeos | .mp4, .avi, .mkv |
| Compactados | .zip, .rar, .7z |
| Outros | Restantes extensões |

### 4\. Exemplo do resultado

Antes da execução:

text

```text
Downloads/
├── trabalho.pdf
├── fotografia.jpg
├── musica.mp3
├── filme.mp4
└── ficheiro.zip
```

Depois da execução:

text

```text
Downloads/
├── Documentos/
│   └── trabalho.pdf
├── Imagens/
│   └── fotografia.jpg
├── Música/
│   └── musica.mp3
├── Vídeos/
│   └── filme.mp4
└── Compactados/
    └── ficheiro.zip
```

### 5\. Funcionalidades extra que podem valorizar o projeto

- Menu interativo no terminal.
- Verificação de pastas inexistentes.
- Evitar substituir ficheiros com o mesmo nome.
- Apresentar um resumo dos ficheiros organizados.
- Opção para sair sem realizar alterações.

## Metodologia de trabalho
Desenvolverm o projeto por etapas, utilizando comandos Bash dados nas aulas, e explorar outros quando for necessário. 

## Extra a experimentar só depois do básico funcionar
- A partir de um conjunto de ficheiros que estão numa pasta, usando os **metadados** encontrar o seu autor, e **organizá-los por autor**.
- Nos ficheiros de *imagem*, usar os metadados para encontrar as **coordenadas geográficas**. E depois se verá se houver tempo o que fazer com elas ...
