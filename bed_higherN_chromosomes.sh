#!/bin/bash

# Description: Ce script traite un fichier BED de la façon suivante : 
#Affiche les chromosomes (1ière colonne) pour lesquels les régions ont un score (5e colonne) plus élevé que S, 
#les trie, élimine les doublons pour ne garder qu'une seule occurence de chaque chromosome 
#et écrit le résultat dans un nouveau fichier.

#Usage: bed_higherN_chromosomes.sh <filename> <S> 

# Étape 1 : trier par la 5e colonne et garder les N premières lignes
awk -v Seuil="$2" '$5 > Seuil {print $1}' $1 | sort | uniq > "S_Chromosomes_uniques_$1"

