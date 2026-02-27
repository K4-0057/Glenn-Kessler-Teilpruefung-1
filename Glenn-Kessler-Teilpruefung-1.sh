echo "a)"
mkdir -p Glenn-Kessler-Teilpruefung-1
cd Glenn-Kessler-Teilpruefung-1
git init
>README.md 
git add .
git commit -m "initialer commit von README.md"

echo "b)"
>.gitignore
echo "# Temporäre Dateien" >>.gitignore
echo "*.tmp" >>.gitignore
echo "*.temp" >>.gitignore
echo "*~" >>.gitignore
echo ".tmp/" >>.gitignore
echo "" >>.gitignore
echo "# Log-Dateien" >>.gitignore
echo "*.log" >>.gitignore
echo "logs/" >>.gitignore
echo "log/" >>.gitignore
echo "" >>.gitignore
echo "# Abhängigkeiten aus Paketmanagern" >>.gitignore
echo "node_modules/" >>.gitignore
echo "" >>.gitignore
echo "# IDE- und Editor-spezifische Dateien" >>.gitignore
echo ".vscode/" >>.gitignore
git add .gitignore
git commit -m "initialer commit von .gitignore mit grundlegenden Regeln"

echo "c)"
git branch develop
git branch feature-login
git switch develop

echo "d)"
git switch feature-login
>login.js
git add login.js 
git commit -m "Entwicklung der Login-Funktionalität abgeschlossen"
git switch develop
git merge feature-login

echo "Konflikterzeugung Teil 1" >> login.js
git add login.js
git commit -m "Konflikterzeugung Teil 1"

git switch feature-login
echo "Konflikterzeugung Teil 2" >> login.js
git add login.js
git commit -m "Konflikterzeugung Teil 2"

echo "Konfliktbehebung"
git switch develop
git merge feature-login
git merge --abort

git switch feature-login
git rebase develop
git add login.js

echo "Konfliktbehebung - final"
git rebase --continue
git switch develop
git merge feature-login
echo "Konfliktbehebung - done"

echo "e)"
git remote add origin git@github.com:K4-0057/Glenn-Kessler-Teilpruefung-1
git branch -M master main
git push -u origin main
git push origin develop
