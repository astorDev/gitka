feature-branch: check-default-branch
	git switch --create $(BRANCH)

check-feature-branch:
	test "$$(git default-branch)" != "$$(git branch --show-current)" || throw "Current branch is default ($$(git branch --show-current)). This is likely a mistake, feature branch should not be the default branch."

pr: check-feature-branch do-pr

check-default-branch:
	test "$$(git default-branch)" == "$$(git branch --show-current)" || throw "Current branch is not default ($$(git branch --show-current)). This is likely a mistake, operation should be performed from the default branch."

full-pr: feature-branch do-pr

do-pr:
	git save "$(TITLE)"
	gh pr create --title "$(TITLE)" --body "" || true
	gh pr view --web