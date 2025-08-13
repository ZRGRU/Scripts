#!/bin/bash

# Script para exibir todas as combinações de cores e estilos ANSI no terminal.

echo -e "\n--- ESTILOS DE TEXTO ---"
echo -e "\e[0mNormal\e[0m"
echo -e "\e[1mNegrito\e[0m"
echo -e "\e[2mFraco/Tênue\e[0m"
echo -e "\e[3mItálico\e[0m"
echo -e "\e[4mSublinhado\e[0m"
echo -e "\e[5mPiscando\e[0m"
echo -e "\e[7mCores Invertidas\e[0m"

echo -e "\n--- CORES DE TEXTO (FOREGROUND) ---"
# Loop para cores normais (30 a 37)
for i in {30..37}; do
    echo -e -n "\e[${i}m Texto com cor ${i} \e[0m"
done
echo -e "\n"
# Loop para cores brilhantes (90 a 97)
for i in {90..97}; do
    echo -e -n "\e[${i}m Texto com cor ${i} \e[0m"
done
echo -e "\n"

echo -e "\n--- CORES DE FUNDO (BACKGROUND) ---"
# Loop para cores de fundo normais (40 a 47)
for i in {40..47}; do
    echo -e -n "\e[${i}m Fundo com cor ${i} \e[0m "
done
echo -e "\n"
# Loop para cores de fundo brilhantes (100 a 107)
for i in {100..107}; do
    echo -e -n "\e[${i}m Fundo com cor ${i} \e[0m "
done
echo -e "\n"

echo -e "\n--- COMBINAÇÕES (Estilo + Cor de Texto + Cor de Fundo) ---"
echo -e "Exemplo: Negrito, Texto Verde Brilhante, Fundo Azul"
echo -e "\e[1;92;44m sudo apt-get install pacote \e[0m"

echo -e "\nExemplo: Sublinhado, Texto Amarelo, Fundo Vermelho"
echo -e "\e[4;33;41m ATENÇÃO: Operação destrutiva! \e[0m"

echo -e "\n--- TABELA COMPLETA DE CORES DE TEXTO E FUNDO ---"
# Imprime uma tabela visual
for fgbg in 38 48 ; do # Foreground / Background
    for color in {0..255} ; do # Cores
        # Exibe o código da cor e a cor em si
        printf "\e[${fgbg};5;%sm  %3s  \e[0m" "${color}" "${color}"
        # Quebra de linha a cada 10 cores
        if [ $(( (color + 1) % 10 )) -eq 0 ] ; then
            echo
        fi
    done
    echo
done

exit 0