#!/bin/sh
# Envia este projeto para o GitHub. Uso: sh publicar-github.sh
set -e
cd "$(dirname "$0")"
command -v git >/dev/null || { echo "Instale o git: sudo apt install git"; exit 1; }
[ -d .git ] || { git init -q; git symbolic-ref HEAD refs/heads/main; }

git config user.name "Vagner Fonseca"
git config user.email "vagner@vagner.net.br"

# 1) define o endereço do repositório
P=n; V=--private; CRIAR=; URL=
if git remote get-url origin >/dev/null 2>&1; then
  U=$(git remote get-url origin)
elif command -v gh >/dev/null; then
  gh auth status >/dev/null 2>&1 || gh auth login
  printf "Nome do repositório [cad-eletrico]: "; read -r R; R=${R:-cad-eletrico}
  printf "Repositório PÚBLICO? A planta da casa ficará visível a todos. (s/N): "; read -r P
  case "$P" in s|S) V=--public ;; esac
  LOGIN=$(gh api user -q .login); URL="https://github.com/$LOGIN/$R"; CRIAR=1
else
  echo "Crie um repositório VAZIO em https://github.com/new"
  printf "Cole o endereço dele (SSH ou HTTPS): "; read -r U
  git remote add origin "$U"
fi
[ -n "$URL" ] || URL=$(printf '%s' "$U" | sed -e 's#^git@github.com:#https://github.com/#' -e 's#\.git$##')

# 2) coloca o link do código-fonte no aplicativo
sed "s|REPO_URL|$URL|g" app/index.html > app/index.tmp && mv app/index.tmp app/index.html

# 3) grava e envia
git add .
git diff --cached --quiet || git commit -qm "CAD Elétrico: atualização"
if [ -n "$CRIAR" ]; then
  gh repo create "$R" $V --source=. --remote=origin --description "Aplicação simples de desenho vetorial de Planta Elétrica básica para projetos residenciais"
  if [ "$V" = --public ]; then
    gh api -X POST "repos/$LOGIN/$R/pages" -f build_type=workflow >/dev/null 2>&1 \
      || echo "Ative o Pages em Settings > Pages > Source: GitHub Actions."
  fi
fi
git push -u origin main
echo "Enviado: $URL"
