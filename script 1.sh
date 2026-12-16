#!/bin/bash
# ==================================================
# ORGANIZADOR AUTOMATICO DE FICHEIROS
# Autores: Matilde Monteiro e Guilherme Amorim
# ==================================================

# Caminho do programa e da pasta onde ficam guardados os relatorios
PASTA_SCRIPT="$(cd "$(dirname "$0")" && pwd)"
PASTA_RELATORIOS="$PASTA_SCRIPT/relatorios"

# Estatisticas da ultima organizacao
documentos=0
imagens=0
musica=0
videos=0
compactados=0
outros=0
total=0
erros=0
pasta=""

# --------------------------------------------------
# Mostrar as opcoes disponiveis
# --------------------------------------------------
mostrar_menu() {
    echo
    echo "======================================"
    echo "       ORGANIZADOR DE FICHEIROS"
    echo "======================================"
    echo "1 - Escolher pasta"
    echo "2 - Organizar ficheiros"
    echo "3 - Simular organizacao"
    echo "4 - Consultar estatisticas"
    echo "5 - Ver ultimo relatorio"
    echo "6 - Organizar documentos por autor (EXTRA)"
    echo "7 - Consultar coordenadas GPS (EXTRA)"
    echo "0 - Sair"
    echo "======================================"
}

# Pedir uma pasta e confirmar que existe
escolher_pasta() {
    local caminho
    read -r -p "Indica o caminho da pasta: " caminho

    if [[ ! -d "$caminho" ]]; then
        echo "Erro: a pasta indicada nao existe."
        return 1
    fi

    pasta="$(cd "$caminho" && pwd)"
    echo "Pasta selecionada: $pasta"
}

# Identificar a categoria atraves da extensao do ficheiro
identificar_categoria() {
    local nome="$1"
    local extensao

    # Ficheiros sem extensao (ou ficheiros ocultos sem extensao) vao para Outros
    if [[ "$nome" != *.* || "$nome" == .* && "$nome" != *.*.* ]]; then
        echo "Outros"
        return
    fi

    extensao="${nome##*.}"
    extensao="$(printf '%s' "$extensao" | tr '[:upper:]' '[:lower:]')"

    case "$extensao" in
        pdf|doc|docx|txt|odt|ppt|pptx|xls|xlsx) echo "Documentos" ;;
        jpg|jpeg|png|gif|bmp|svg|webp) echo "Imagens" ;;
        mp3|wav|flac|aac|ogg) echo "Musica" ;;
        mp4|avi|mkv|mov|wmv) echo "Videos" ;;
        zip|rar|7z|tar|gz) echo "Compactados" ;;
        *) echo "Outros" ;;
    esac
}

# Devolver um caminho alternativo caso ja exista um ficheiro com o mesmo nome
escolher_destino() {
    local destino="$1" nome="$2" pasta_destino="$3"
    local base extensao numero

    if [[ ! -e "$destino" ]]; then
        printf '%s\n' "$destino"
        return
    fi

    if [[ "$nome" == *.* && "$nome" != .* ]]; then
        base="${nome%.*}"
        extensao=".${nome##*.}"
    else
        base="$nome"
        extensao=""
    fi

    numero=1
    while [[ -e "$pasta_destino/${base}_$numero$extensao" ]]; do
        numero=$((numero + 1))
    done
    printf '%s\n' "$pasta_destino/${base}_$numero$extensao"
}

# Organizar ou apenas simular a organizacao dos ficheiros da pasta principal
organizar_ficheiros() {
    local modo="$1" ficheiro nome categoria destino pasta_categoria relatorio

    if [[ -z "$pasta" || ! -d "$pasta" ]]; then
        echo "Primeiro tens de escolher uma pasta."
        return 1
    fi

    documentos=0; imagens=0; musica=0; videos=0
    compactados=0; outros=0; total=0; erros=0
    mkdir -p "$PASTA_RELATORIOS"
    relatorio="$PASTA_RELATORIOS/relatorio_$(date +%Y%m%d_%H%M%S)_$$.txt"
    {
        echo "Relatorio da organizacao"
        echo "Pasta: $pasta"
        echo "Data: $(date)"
        echo "Modo: $modo"
    } > "$relatorio"

    # nullglob evita que o padrao literal seja processado se a pasta estiver vazia.
    # dotglob inclui tambem ficheiros ocultos.
    shopt -s nullglob dotglob
    for ficheiro in "$pasta"/*; do
        # Ignorar diretorias e processar apenas ficheiros diretamente na pasta escolhida.
        [[ -f "$ficheiro" ]] || continue

        nome="${ficheiro##*/}"
        categoria="$(identificar_categoria "$nome")"
        pasta_categoria="$pasta/$categoria"
        total=$((total + 1))

        case "$categoria" in
            Documentos) documentos=$((documentos + 1)) ;;
            Imagens) imagens=$((imagens + 1)) ;;
            Musica) musica=$((musica + 1)) ;;
            Videos) videos=$((videos + 1)) ;;
            Compactados) compactados=$((compactados + 1)) ;;
            Outros) outros=$((outros + 1)) ;;
        esac

        if [[ "$modo" == "simular" ]]; then
            echo "[SIMULACAO] $nome -> $categoria"
            echo "$nome -> $categoria (simulacao)" >> "$relatorio"
        else
            mkdir -p "$pasta_categoria"
            destino="$(escolher_destino "$pasta_categoria/$nome" "$nome" "$pasta_categoria")"
            if mv -- "$ficheiro" "$destino"; then
                echo "[OK] $nome -> $categoria"
                echo "$nome -> $categoria" >> "$relatorio"
            else
                echo "[ERRO] Nao foi possivel mover $nome"
                echo "ERRO: $nome" >> "$relatorio"
                erros=$((erros + 1))
            fi
        fi
    done
    shopt -u nullglob dotglob

    echo
    echo "========== RESUMO =========="
    echo "Documentos: $documentos"
    echo "Imagens: $imagens"
    echo "Musica: $musica"
    echo "Videos: $videos"
    echo "Compactados: $compactados"
    echo "Outros: $outros"
    echo "Total: $total"
    echo "Erros: $erros"
    echo "============================"
    {
        echo "Documentos: $documentos"
        echo "Imagens: $imagens"
        echo "Musica: $musica"
        echo "Videos: $videos"
        echo "Compactados: $compactados"
        echo "Outros: $outros"
        echo "Total: $total"
        echo "Erros: $erros"
    } >> "$relatorio"
    echo "Relatorio guardado em: $relatorio"
}

# Extra 1: organizar documentos em subpastas com o nome do autor dos metadados
organizar_por_autor() {
    local ficheiro nome autor pasta_autor destino encontrados=0
    if ! command -v exiftool >/dev/null 2>&1; then
        echo "ExifTool nao esta instalado. Instala-o com: sudo apt install libimage-exiftool-perl"
        return 1
    fi
    if [[ -z "$pasta" || ! -d "$pasta" ]]; then
        echo "Primeiro tens de escolher uma pasta."
        return 1
    fi

    mkdir -p "$pasta/Por_Autor"
    shopt -s nullglob
    # Procurar documentos ainda na pasta inicial e os que ja foram para Documentos.
    for ficheiro in "$pasta"/*.pdf "$pasta"/*.doc "$pasta"/*.docx "$pasta"/*.odt \
                    "$pasta/Documentos"/*.pdf "$pasta/Documentos"/*.doc "$pasta/Documentos"/*.docx "$pasta/Documentos"/*.odt; do
        [[ -f "$ficheiro" ]] || continue
        nome="${ficheiro##*/}"
        autor="$(exiftool -s3 -Author -Creator -Artist "$ficheiro" 2>/dev/null | sed -n '1p')"
        [[ -n "$autor" ]] || autor="Autor desconhecido"
        # Remover caracteres que poderiam criar caminhos inesperados.
        autor="$(printf '%s' "$autor" | tr '/:' '__' | tr -d '\n')"
        pasta_autor="$pasta/Por_Autor/$autor"
        mkdir -p "$pasta_autor"
        destino="$(escolher_destino "$pasta_autor/$nome" "$nome" "$pasta_autor")"
        if mv -- "$ficheiro" "$destino"; then
            echo "$nome -> Por_Autor/$autor"
            encontrados=$((encontrados + 1))
        else
            echo "Erro ao organizar $nome"
        fi
    done
    shopt -u nullglob
    echo "Documentos organizados por autor: $encontrados"
}

# Extra 2: consultar coordenadas GPS guardadas nos metadados das imagens
consultar_coordenadas() {
    local ficheiro nome latitude longitude encontrados=0 relatorio
    if ! command -v exiftool >/dev/null 2>&1; then
        echo "ExifTool nao esta instalado. Instala-o com: sudo apt install libimage-exiftool-perl"
        return 1
    fi
    if [[ -z "$pasta" || ! -d "$pasta" ]]; then
        echo "Primeiro tens de escolher uma pasta."
        return 1
    fi

    mkdir -p "$PASTA_RELATORIOS"
    relatorio="$PASTA_RELATORIOS/coordenadas_$(date +%Y%m%d_%H%M%S)_$$.txt"
    echo "Coordenadas GPS das imagens" > "$relatorio"
    shopt -s nullglob
    # Verificar imagens na pasta inicial e na categoria Imagens.
    for ficheiro in "$pasta"/*.jpg "$pasta"/*.jpeg "$pasta"/*.png \
                    "$pasta/Imagens"/*.jpg "$pasta/Imagens"/*.jpeg "$pasta/Imagens"/*.png; do
        [[ -f "$ficheiro" ]] || continue
        nome="${ficheiro##*/}"
        latitude="$(exiftool -s3 -GPSLatitude -n "$ficheiro" 2>/dev/null)"
        longitude="$(exiftool -s3 -GPSLongitude -n "$ficheiro" 2>/dev/null)"
        if [[ -n "$latitude" && -n "$longitude" ]]; then
            printf 'Imagem: %s\nLatitude: %s\nLongitude: %s\n\n' "$nome" "$latitude" "$longitude" | tee -a "$relatorio"
            encontrados=$((encontrados + 1))
        else
            echo "Sem coordenadas GPS: $nome"
        fi
    done
    shopt -u nullglob
    echo "Imagens com coordenadas encontradas: $encontrados"
    echo "Relatorio guardado em: $relatorio"
}

# Mostrar as estatisticas da ultima organizacao executada nesta sessao
consultar_estatisticas() {
    echo
    echo "========== ESTATISTICAS =========="
    echo "Documentos: $documentos"
    echo "Imagens: $imagens"
    echo "Musica: $musica"
    echo "Videos: $videos"
    echo "Compactados: $compactados"
    echo "Outros: $outros"
    echo "Total: $total"
    echo "Erros: $erros"
    echo "=================================="
}

# Mostrar o relatorio mais recente sem dar erro se ainda nao existir nenhum
ver_relatorio() {
    local ficheiro
    ficheiro="$(find "$PASTA_RELATORIOS" -maxdepth 1 -type f -name '*.txt' -printf '%T@ %p\n' 2>/dev/null | sort -nr | head -n 1 | cut -d' ' -f2-)"
    if [[ -z "$ficheiro" ]]; then
        echo "Ainda nao existem relatorios."
    else
        cat "$ficheiro"
    fi
}

# Ciclo que mantem o menu ativo ate o utilizador escolher Sair
while true; do
    mostrar_menu
    read -r -p "Escolhe uma opcao: " opcao
    case "$opcao" in
        1) escolher_pasta ;;
        2) organizar_ficheiros "organizar" ;;
        3) organizar_ficheiros "simular" ;;
        4) consultar_estatisticas ;;
        5) ver_relatorio ;;
        6) organizar_por_autor ;;
        7) consultar_coordenadas ;;
        0) echo "A sair do programa..."; break ;;
        *) echo "Opcao invalida. Tenta novamente." ;;
    esac
done
