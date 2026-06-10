#!/bin/bash

readonly STOCK_FILE="estoque.txt"

init() {
    touch "$STOCK_FILE"
}

add_product() {
    read -p "ID: " id
    read -p "Nome: " name
    read -p "Quantidade: " quantity

    echo "$id;$name;$quantity" >> "$STOCK_FILE"

    echo "Produto cadastrado."
}

list_products() {
    echo
    echo "=== ESTOQUE ==="

    printf "%-10s %-20s %-10s\n" "ID" "NOME" "QTD"

    while IFS=";" read -r id name quantity; do
        printf "%-10s %-20s %-10s\n" "$id" "$name" "$quantity"
    done < "$STOCK_FILE"
}

find_product() {
    read -p "ID: " id

    if product=$(grep "^${id};" "$STOCK_FILE"); then
        IFS=";" read -r id name quantity <<< "$product"

        echo
        echo "ID: $id"
        echo "Nome: $name"
        echo "Quantidade: $quantity"
    else
        echo "Produto não encontrado."
    fi
}

remove_product() {
    read -p "ID: " id

    grep -v "^${id};" "$STOCK_FILE" > temp.txt
    mv temp.txt "$STOCK_FILE"

    echo "Produto removido."
}

show_menu() {
    echo
    echo "===== SISTEMA DE ESTOQUE ====="
    echo "1 - Adicionar produto"
    echo "2 - Listar produtos"
    echo "3 - Buscar produto"
    echo "4 - Remover produto"
    echo "5 - Sair"
}

main() {
    init

    while true; do
        show_menu

        read -p "Opção: " option

        case "$option" in
            1) add_product ;;
            2) list_products ;;
            3) find_product ;;
            4) remove_product ;;
            5) exit 0 ;;
            *) echo "Opção inválida." ;;
        esac
    done
}

main