#!/bin/bash

# Bash script para criacao do swap

# ============ Definição de variáveis =================

TAMANHO_SWAP_GB=2 # Criação da variavel cetando o tamanho em swapfull, Define o swap como 2gb

TAMANHO_NECESSARIO_KB=$((TAMANHO_SWAP_GB * 1024 * 1024)) # converte para kilobyte, visto que o df lida melhor com kb

ESPACO_LIVRE_KB=$(df -k / | awk 'NR==2 {print $4}')

# =====================================================

echo -e "\n\n"

echo -e "======== Verificando recursos ==========\n"

free -h 

echo -e "\n\n========================================\n\n"

# Estrutura de if-else que compara se o espaço livre é maior que o tamanho necessário
# Se for menor, ele dispara um erro na tela e fecha o programa com exit 1, para impedir que o sistema pare
if [ "$ESPACO_LIVRE_KB" -lt "$TAMANHO_NECESSARIO_KB" ]; then

    echo -e "ERROR: SEM TAMANHO EM DISCO\n\n"

    echo "Necessario ${TAMANHO_SWAP_GB}\n\n"

    exit 1
# Se for maior, ele pergunta ao usuário se deseja cirar o swap
# Se digitar n ou N ele fecha o programa com exit 1

else  

    echo -e  "\n Ate agora tudo certo\n"

    echo -e  "\n Deseja continuar e criar o swap ?\n"    

    read -p " Sim (s) Nao (n) " opcao

    if [[ "$opcao" = "n" || "$opcao" = "N" ]]; then

        echo -e "\n Saindo do programa\n"

        exit 1

    # Se digitar qualquer coisa que não seja 'n' ou 'N' ele executa os comandos do linux usando o Sudo
    # Os comandos sleep são usados para ter um certo intervalo de tempo entre os comandos
    else 
        echo -e "\n[+] Comecando o swap\n"
        sleep 2
        
        echo -e "\n[+] Criando arquivo\n"
        sudo fallocate -l 2G /swapfile_2g 
        # fallocat, comando que tem a função de alocar um arquivo vazio de exatamente 2 gb chamado swapfile_2g 
        sleep 2
        
        echo -e "\n[+] Dando permisao pro arquivo\n"
        sudo chmod 600 /swapfile_2g
        # Comando usado para alterar as permissões do arquivo para 600 para que apenas o sistema possa ler e escrever nele
        sleep 2
        
        echo -e "\n[+] Formatando o arquivo como Swap\n"
        sudo mkswap /swapfile_2g
        sleep 2
        
        echo -e "\n[+] Aplicando o swap no sistema\n"
        sudo swapon /swapfile_2g
        # Diz para o S.O usar o arquivo SWAPFILE_2g como memória RAM extra a partir de agora
        sleep 2    
        
        echo -e "\n[+] Mostrando o swap ativo!\n"
        echo -e "\n"
        ls -la /swapfile_2g
        echo -e "\n"
        
        exit 0
    fi
fi
