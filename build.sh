#!/bin/bash

# Caminho do diretório do projeto
PROJECT_DIR="/Users/ubiracy.santos.ext/Projetos/g2s-elo-app-android/"
# Diretório de saída do APK
OUTPUT_DIR="$PROJECT_DIR/app/build/outputs/apk/"
# Nome do arquivo APK gerado
APK_NAME="app-homologacao-release.apk"
# ID da pasta no Google Drive onde o APK será enviado
DRIVE_FOLDER_ID="16qLJgUAAjlj8qbAxnrG5rPT4BEfayF3H"

# Navegar até o diretório do projeto
cd $PROJECT_DIR

# Limpar builds anteriores
./gradlew clean

# Construir o APK em modo release para o flavor especificado
./gradlew assembleHomologacaoRelease

# Verificar se o APK foi gerado com sucesso
if [ -f "$OUTPUT_DIR/$APK_NAME" ]; then
  echo "APK gerado com sucesso: $OUTPUT_DIR/$APK_NAME"
else
  echo "Falha ao gerar o APK"
  exit 1
fi

# Fazer o upload do APK para o Google Drive
gdrive upload -p $DRIVE_FOLDER_ID "$OUTPUT_DIR/$APK_NAME"

# Verificar se o upload foi bem-sucedido
if [ $? -eq 0 ]; then
  echo "APK enviado com sucesso para o Google Drive"
else
  echo "Falha ao enviar o APK para o Google Drive"
  exit 1
fi
