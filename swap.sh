#!/bin/bash


#Bash script para criacao do swap

TAMANHO_SWAP_GB=2 #criacao da variavel cetando o tamanho em swapfull

TAMANHO_NECESSARIO_KB=$((TAMANHO_SWAP_GB * 1024 * 1024)) # converte pra kilobyte ja que o df lida melhor com kb

ESPACO_LIVRE_KB=$( df -k / | awk 'NR==2 {print $4}')


echo -e "\n\n"


echo -e "======== Verificando recursos ==========\n"

free -h 

echo -e "\n\n========================================\n\n"


if [	"$ESPACO_LIVRE_KB" -lt "$TAMANHO_NECESSARIO_KB"  ]; then

	echo -e "ERROR: SEM TAMANHO EM DISCO\n\n"

	echo  "Necessario ${TAMANHO_SWAP_GB}\n\n"

	exit 1

else  

	echo -e  "\n Ate agora tudo certo\n"

	echo -e  "\n Deseja continuar e criar o swap ?\n"	

	read  -p " Sim (s) Nao (n) " opcao

	if [[ "$opcao" = "n" || "$opcao" = "N" ]]; then

	echo -e "\n Saindo do programa\n"

	exit 1

else 

	echo -e "\n[+] Comecando o swap\n "
sleep 2
	echo -e "\n[+] Criando arquivo\n"
	sudo fallocate -l 2G /swapfile_2g
sleep 2
	echo -e "\n[+] Dando permisao pro arquivo\n"
	sudo chmod 600 /swapfile_2g
sleep 2
	echo -e "\n[+] Aplicando o swap no sistema\n "
	sudo swapon /swapfile_2g
sleep 2	
        echo -e "\n[+] Mostrando o swap ativo!\n"

	echo -e "\n"
	ls -la /swapfile_2g
	echo -e "\n"

exit 0
	fi
fi
