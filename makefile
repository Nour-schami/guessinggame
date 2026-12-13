.PHONY: all README.md

all: README.md

README.md:
	echo "# Guessing Game Project" > README.md
	echo "" >> README.md
	echo "Date and time: $$(date)" >> README.md
	echo "" >> README.md
	echo "Number of lines of code: $$(wc -l < guessinggame.sh)" >> README.md