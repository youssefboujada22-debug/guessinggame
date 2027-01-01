all: README.md

README.md: guessinggame.sh Makefile
	echo "# Jeu de devinettes" > README.md
	echo "" >> README.md
	echo "Date et heure d'exécution de make : $$(date)" >> README.md
	echo "" >> README.md
	echo "Nombre de lignes de code dans guessinggame.sh : $$(wc -l < guessinggame.sh)" >> README.md

clean:
	rm -f README.md
