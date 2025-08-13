#!/bin/bash

# Caminho da pasta onde o script será salvo.
WORK_DIR="$HOME"
# Nome do arquivo de configuração que será gerado.
FILE_NAME="config_epoptes.sh"
# Caminho completo e seguro
FILE="${WORK_DIR}/${FILE_NAME}"

cat > "${FILE}" << SCRIPT_EXTERNO_EOF
#!/bin/bash
#
# Este script foi gerado automaticamente para configurar o cliente Epoptes.
# Execute-o com privilégios de root (sudo).

# --- Variáveis de Configuração Internas ---
# Se precisar mudar o IP do servidor, altere apenas esta linha.
readonly IP_SERVER="192.168.3.200"
readonly ARQUIVO_CONFIG="/etc/default/epoptes-client"

# Este echo usará a variável IP_SERVER definida DENTRO deste script.
# O '\$' garante que a expansão aconteça na segunda execução.
echo "Configurando o cliente Epoptes para conectar em \${IP_SERVER}..."

# O comando cat usará a variável ARQUIVO_CONFIG definida AQUI.
cat > "\${ARQUIVO_CONFIG}" << EOF
# The server where epoptes-client will be connecting to.
# If unset, thin client user sessions running on the server will try to connect
# to "localhost", while thin client root sessions and fat or standalone clients
# will try to connect to "server".
# LTSP automatically puts "server" in /etc/hosts for thin and fat clients,
# but you'd need to put "server" in DNS manually for standalone clients.
SERVER="\${IP_SERVER}"

# The port where the server will be listening on, and where the client will try
# to connect to. For security reasons it defaults to a system port, 789.
PORT=789

# Set Wake On LAN for devices that support it. Comment it out to disable it.
WOL=g
EOF

echo
echo "Arquivo de configuração \${ARQUIVO_CONFIG} atualizado com sucesso... ✅"
echo "Reiniciando serviço do epoptes-client! Aguarde... "

# Verifica se o serviço existe antes de tentar reiniciar
if systemctl list-units --full -all | grep -Fq 'epoptes-client.service'; then
    # Usamos sudo aqui porque o script gerado pode ser executado como usuário normal
    # que tem permissões de sudo.
    sudo systemctl restart epoptes-client.service
    echo
    echo "Prontinho 🥳! Tudo configurado e funcionando..."
else
    echo
    echo "AVISO: O serviço 'epoptes-client.service' não foi encontrado 😱. "
    echo "A configuração foi salva, mas o serviço não foi reiniciado."
fi
echo
echo "Agradeço a preferência! 😁"
echo
echo "https://github.com/ZRGRU - by Lucas Evangelista"

SCRIPT_EXTERNO_EOF

chmod +x "${FILE}"

cat << EOF

=======================================================
              SCRIPT GERADO COM SUCESSO!
=======================================================

O script de configuração foi criado em:
${FILE}

Para aplicá-lo, execute o seguinte comando no terminal:
sudo "${FILE}"

=======================================================

EOF

read -r -p "Quer executar o script agora? (s/N)" resposta
if [[ "$resposta" =~ ^[sS]$ ]];then
    sudo "${FILE}"
else
    echo "Ok, você pode executar o script mais tarde com: sudo ${FILE}"
fi