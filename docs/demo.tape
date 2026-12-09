# Records docs/demo.gif for the README: one sentence to an open bootstrap PR.
# Needs vhs (https://github.com/charmbracelet/vhs), a logged-in Claude Code with the kit
# installed, and gh authenticated. Run it from an empty folder: `vhs path/to/demo.tape`.
# Kickoff creates a real GitHub repository: delete it afterwards if it was only for the demo.

Output docs/demo.gif
Set Shell bash
Set FontSize 16
Set Width 1400
Set Height 800
Set Theme "Catppuccin Mocha"
Set TypingSpeed 40ms

Type "claude"
Enter
Sleep 4s

Type "/kit:kickoff"
Enter
Sleep 3s

Type "A CLI that turns a folder of receipts into a monthly expense report, for freelancers."
Enter
Sleep 30s

# Round 1 and round 2: keep the recommended answers.
Enter
Sleep 2s
Enter
Sleep 20s

Type "go"
Enter
# Kickoff applies the templates, runs the checks and opens the PR: speed this part up in
# editing, or raise the sleep until the PR link shows.
Sleep 240s
