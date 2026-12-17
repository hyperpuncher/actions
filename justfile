set shell := ["bash", "-euo", "pipefail", "-c"]

default:
	@just --list

fmt:
	shfmt -w release-notes
	bun fmt .github

check:
	shellcheck release-notes/notes.sh release-notes/tests/run.sh
	actionlint

test:
	bash release-notes/tests/run.sh
