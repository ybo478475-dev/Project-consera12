.PHONY: all clean FORCE

all: README.md

README.md: FORCE
	@printf "# Guessing Game\n\n" > README.md
	@printf "Date and time make was run: %s\n\n" "$$(date '+%Y-%m-%d %H:%M:%S')" >> README.md
	@printf "Number of lines in guessinggame.sh: %s\n" "$$(wc -l < guessinggame.sh | tr -d ' ')" >> README.md

clean:
	rm -f README.md
