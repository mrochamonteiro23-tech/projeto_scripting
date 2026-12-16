Organizador Automático de Ficheiros
Disciplina: Tecnologias de Scripting e Automação  
Autores: Matilde Monteiro e Guilherme Amorim  
Linguagem: Bash
Objetivo
O projeto consiste num script em Bash que organiza automaticamente os ficheiros de uma pasta. O programa identifica a extensão de cada ficheiro, cria as pastas necessárias e move os ficheiros para a categoria correspondente.
Funcionalidades
Menu interativo no terminal.
Seleção de uma pasta e verificação de que existe.
Organização automática por extensão.
Modo de simulação, sem mover ficheiros.
Criação automática das pastas de destino.
Proteção contra nomes repetidos: acrescenta um número ao novo nome em vez de substituir o ficheiro existente.
Resumo da organização e criação de relatórios.
Consulta das estatísticas da última organização realizada durante a sessão.
Consulta do relatório mais recente.
Extras para organizar documentos por autor e consultar coordenadas GPS através dos metadados.
Categorias e extensões reconhecidas
Categoria	Extensões
Documentos	pdf, doc, docx, txt, odt, ppt, pptx, xls, xlsx
Imagens	jpg, jpeg, png, gif, bmp, svg, webp
Música	mp3, wav, flac, aac, ogg
Vídeos	mp4, avi, mkv, mov, wmv
Compactados	zip, rar, 7z, tar, gz
Outros	Ficheiros sem extensão ou com extensões não reconhecidas
A identificação das extensões não distingue maiúsculas de minúsculas.
Requisitos
Linux com Bash.
Comandos habituais do sistema, como `find`, `sort`, `sed`, `tr` e `tee`.
ExifTool, necessário apenas para as funcionalidades extra de metadados.
Em Ubuntu/Debian, instalar o ExifTool com:
```bash
sudo apt update
sudo apt install libimage-exiftool-perl
```
Como executar
No terminal, abrir a pasta do projeto e executar:
```bash
chmod +x "script 1.sh"
./"script 1.sh"
```
Também é possível iniciar o programa diretamente com Bash:
```bash
bash "script 1.sh"
```
Opções do menu
Opção	Ação
1	Escolher a pasta que será organizada.
2	Organizar os ficheiros, movendo-os para as categorias.
3	Simular a organização, sem mover ficheiros.
4	Consultar as estatísticas da última organização da sessão.
5	Ver o relatório mais recente.
6	Organizar documentos por autor através dos metadados.
7	Consultar coordenadas GPS disponíveis nos metadados das imagens.
0	Sair do programa.
Recomendação: experimentar primeiro a opção 3 numa pasta de teste. Depois de confirmar o resultado, utilizar a opção 2.
Relatórios
O programa cria uma pasta chamada `relatorios`, junto ao script. Aí são guardados os relatórios das organizações e das consultas GPS, com a data e hora no nome do ficheiro.
Funcionalidades extra
Organização por autor
A opção 6 utiliza o ExifTool para tentar obter o autor/criador nos metadados de documentos PDF, DOC, DOCX e ODT. Os documentos encontrados são colocados em `Por_Autor`, dentro de uma subpasta com o nome do autor. Quando não existe essa informação, é utilizada a pasta `Autor desconhecido`.
Coordenadas GPS
A opção 7 consulta os metadados das imagens JPG, JPEG e PNG à procura de latitude e longitude. Os resultados encontrados são apresentados no terminal e guardados num relatório. Nem todas as imagens têm coordenadas GPS; a informação depende dos metadados existentes no ficheiro.
Limitações conhecidas
A organização principal analisa os ficheiros diretamente dentro da pasta escolhida; não percorre subpastas.
As estatísticas são mantidas apenas durante a execução atual do programa.
As opções 6 e 7 dependem da instalação do ExifTool e da existência dos respetivos metadados.
A opção de autor considera documentos na pasta inicial e na pasta `Documentos`; a consulta GPS considera imagens na pasta inicial e na pasta `Imagens`.
Testes
As instruções e os casos de teste estão em testes/README.md.
Estrutura do repositório
```text
projeto_scripting/
├── README.md
├── script 1.sh
└── testes/
    └── README.md
```
