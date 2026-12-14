#!/bin/bash
src="shop"
prefix="shop_copy"

if [ ! -d "$src" ]; then
  echo "Ошибка: папки $src нет"
  exit 1
fi

name="${prefix}_$(date +%F).tar.gz"
tar -czf "$name" "$src"
count=$(ls "$src" | wc -l)
echo "Архив создан: $name, файлов в папке: $count"
