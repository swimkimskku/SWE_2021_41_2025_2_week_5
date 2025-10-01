#!/bin/bash

# 파일이 들어 있는 디렉토리 (상대경로)
FILES_DIR="./files"

# files 디렉토리 안의 파일들을 하나씩 확인
for file in "$FILES_DIR"/*; do
    # 파일명이 맞는지 확인 (폴더 무시)
    if [ -f "$file" ]; then
        echo "---------------"
        # 파일 이름만 추출 (경로 제외)
        filename=$(basename "$file")
        echo $filename

        # 첫 글자 추출 후 소문자로 변환
        first_char=$(echo "${filename:0:1}" | tr '[:upper:]' '[:lower:]')
        echo $first_char

        # 파일 이동
        mv "$file" "./$first_char/"
    fi
done
