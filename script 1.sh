#!/bin/bash

# Organizador Automatico de Ficheiros

echo "===================================="
echo "       ORGANIZADOR DE FICHEIROS"
echo "===================================="

read -p "Indica a pasta que pretendes organizar: " pasta

# Verificar se a pasta existe
if [ ! -d "$pasta" ]
then
    echo "Erro: A pasta indicada nao existe."
    exit 1
fi

# Inicializar os contadores
documentos=0
imagens=0
musica=0
videos=0
outros=0

echo ""
echo "A iniciar a organizacao..."
echo ""

# Percorrer os ficheiros da pasta
for ficheiro in "$pasta"/*
do
    if [ -f "$ficheiro" ]
    then
        nome="${ficheiro##*/}"
        extensao="${nome##*.}"

        # Identificar a categoria do ficheiro
        case "$extensao" in

            pdf|doc|docx|txt|odt|pptx)
                categoria="Documentos"
                documentos=$((documentos + 1))
                ;;

            jpg|jpeg|png|gif|bmp)
                categoria="Imagens"
                imagens=$((imagens + 1))
                ;;

            mp3|wav|flac)
                categoria="Musica"
                musica=$((musica + 1))
                ;;

            mp4|avi|mkv|mov)
                categoria="Videos"
                videos=$((videos + 1))
                ;;

            *)
                categoria="Outros"
                outros=$((outros + 1))
                ;;
        esac

        # Criar a pasta da categoria
        if [ ! -d "$pasta/$categoria" ]
        then
            mkdir "$pasta/$categoria"
            echo "Pasta criada: $categoria"
        fi

        # Verificar se ja existe um ficheiro com o mesmo nome
        destino="$pasta/$categoria/$nome"

        if [ -e "$destino" ]
        then
            echo "Aviso: Ja existe um ficheiro chamado $nome."
            echo "Ficheiro ignorado."
        else
            mv "$ficheiro" "$destino"
            echo "Ficheiro organizado: $nome -> $categoria"
        fi
    fi
done

# Apresentar o resumo final
echo ""
echo "===================================="
echo "        RESUMO DA ORGANIZACAO"
echo "===================================="

echo "Documentos: $documentos"
echo "Imagens: $imagens"
echo "Musica: $musica"
echo "Videos: $videos"
echo "Outros: $outros"

total=$((documentos + imagens + musica + videos + outros))

echo "------------------------------------"
echo "Total de ficheiros analisados: $total"
echo "Organizacao terminada!"
echo "===================================="

