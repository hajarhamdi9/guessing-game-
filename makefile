README.md: guessinggame.sh makefile
	@echo "# Guessing Game Project" > README.md
	@echo "" >> README.md
	@echo "## Project Information" >> README.md
	@echo "" >> README.md
	@echo "- Date and time: $$(date)" >> README.md
	@echo "- Lines of code: $$(wc -l < guessinggame.sh)" >> README.md
	@echo "" >> README.md
	@echo "## Description" >> README.md
	@echo "A Bash game where the user guesses the number of files in the current directory." >> README.md

.PHONY: clean

clean:
	rm -f README.md
