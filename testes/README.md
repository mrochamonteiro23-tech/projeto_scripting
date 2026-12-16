# Testes do Organizador Automático de Ficheiros

Este documento apresenta os testes que podem ser realizados para verificar o funcionamento do Organizador Automático de Ficheiros.

Os testes devem ser feitos numa pasta própria, para evitar alterações aos ficheiros pessoais ou importantes.

## 1. Preparar a Pasta de Teste

Na pasta do projeto, abrir o terminal e executar os seguintes comandos:

```bash
mkdir -p teste_organizador
cd teste_organizador

touch trabalho.pdf
touch apontamentos.txt
touch fotografia.jpg
touch musica.mp3
touch video.mp4
touch arquivo.zip
touch ficheiro.xyz
touch sem_extensao
touch .oculto
```

Depois, voltar à pasta do projeto:

```bash
cd ..
```

## 2. Teste de Seleção da Pasta

1. Executar o script.
2. Escolher a opção 1 do menu.
3. Introduzir o caminho da pasta `teste_organizador`.
4. Confirmar que o programa apresenta a pasta selecionada.
5. Experimentar indicar uma pasta que não exista.

**Resultado esperado:** o programa deve aceitar uma pasta existente e apresentar uma mensagem de erro quando a pasta indicada não existir.

## 3. Teste de Simulação

1. Selecionar a pasta `teste_organizador`.
2. Escolher a opção 3 do menu.
3. Observar as categorias apresentadas.
4. Confirmar que os ficheiros continuam no local original.

**Resultado esperado:** o programa deve apresentar a organização prevista sem mover nenhum ficheiro.

## 4. Teste de Organização

1. Depois de confirmar a simulação, escolher a opção 2.
2. Verificar se são criadas as pastas necessárias.
3. Confirmar se os ficheiros foram colocados nas categorias corretas.

**Resultado esperado:**

- `trabalho.pdf` e `apontamentos.txt` em `Documentos`.
- `fotografia.jpg` em `Imagens`.
- `musica.mp3` em `Musica`.
- `video.mp4` em `Videos`.
- `arquivo.zip` em `Compactados`.
- `ficheiro.xyz`, `sem_extensao` e `.oculto` em `Outros`.

## 5. Teste de Ficheiros com o Mesmo Nome

1. Criar um ficheiro chamado `trabalho.pdf` dentro da pasta `Documentos`.
2. Criar outro ficheiro com o mesmo nome na pasta inicial `teste_organizador`.
3. Executar novamente a organização.

**Resultado esperado:** o programa não deve substituir o ficheiro existente. Deve criar um novo nome, por exemplo `trabalho_1.pdf`.

## 6. Teste das Estatísticas

1. Escolher a opção 4 do menu.
2. Consultar os valores apresentados.
3. Confirmar o número de ficheiros organizados em cada categoria.

**Resultado esperado:** o programa deve apresentar as estatísticas da última organização realizada durante a sessão.

## 7. Teste dos Relatórios

1. Escolher a opção 5 do menu.
2. Verificar o conteúdo do relatório apresentado.
3. Abrir a pasta `relatorios` para confirmar que os ficheiros foram guardados.

**Resultado esperado:** deve ser possível consultar o relatório mais recente da organização.

## 8. Teste da Organização por Autor

Esta funcionalidade necessita de ter o ExifTool instalado.

1. Escolher a opção 6 do menu.
2. Utilizar documentos PDF, DOC, DOCX ou ODT que tenham informação do autor nos metadados.
3. Verificar a criação da pasta `Por_Autor`.

**Resultado esperado:** os documentos devem ser organizados em subpastas de acordo com o autor identificado.

Quando não existe informação do autor, deve ser utilizada a pasta `Autor desconhecido`.

## 9. Teste das Coordenadas GPS

Esta funcionalidade também necessita do ExifTool.

1. Escolher a opção 7 do menu.
2. Utilizar imagens JPG, JPEG ou PNG que tenham coordenadas GPS nos metadados.
3. Confirmar os resultados apresentados no terminal.
4. Verificar o relatório criado.

**Resultado esperado:** o programa deve apresentar a latitude e a longitude das imagens que contenham essa informação.

Nota: nem todas as imagens possuem coordenadas GPS nos seus metadados.

## 10. Teste de Saída

1. Escolher a opção 0 do menu.
2. Confirmar que o programa termina.

**Resultado esperado:** o programa deve apresentar a mensagem de saída e terminar corretamente.

## 11. Registo dos Resultados

A tabela seguinte permite registar os resultados observados durante a realização dos testes.

| Teste | Resultado esperado | Resultado observado |
|---|---|---|
| Seleção de pasta | Aceitar uma pasta existente | Por preencher |
| Pasta inexistente | Apresentar mensagem de erro | Por preencher |
| Simulação | Não mover ficheiros | Por preencher |
| Organização | Separar ficheiros por categorias | Por preencher |
| Nomes repetidos | Evitar substituir ficheiros | Por preencher |
| Estatísticas | Apresentar os valores da organização | Por preencher |
| Relatórios | Permitir consultar os relatórios | Por preencher |
| Organização por autor | Separar documentos por autor | Por preencher |
| Coordenadas GPS | Apresentar coordenadas disponíveis | Por preencher |
| Saída | Terminar o programa | Por preencher |

Os resultados observados devem ser preenchidos depois de cada teste ser realizado.
