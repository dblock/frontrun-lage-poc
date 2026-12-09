# Records demo.gif and demo.mp4. Run `vhs demo/demo.tape` from the repository root, on a clean checkout.
Output "demo/demo.gif"
Output "demo/demo.mp4"

Set Shell "bash"
Set FontSize 20
Set Width 1440
Set Height 900
Set Margin 30
Set MarginFill "#1e1e2e"
Set Padding 20
Set TypingSpeed 15ms
Set Theme "Catppuccin Mocha"

Hide
Type "export PS1='$ ' FORCE_COLOR=1 && npm install --silent --no-audit --no-fund && clear"
Enter
Sleep 15s
Show

Type "# Four packages: tools stands alone, app and ui use core. A full run tests them all and lets frontrun record coverage."
Enter
Type "npx lage test --reset-cache 2>&1 | grep -E 'done|success:'"
Enter
Wait /\$\s*$/
Sleep 1s

Type "# Nothing changed, so lage skips every package."
Enter
Type "npx lage test 2>&1 | grep -E 'skipped|Took'"
Enter
Wait /\$\s*$/
Sleep 1s

Hide
Type "clear"
Enter
Sleep 500ms
Show

Type "# Break core: slugify stops trimming. the core test is too weak to notice."
Enter
Type "sed -i '' 's/toLowerCase().trim()/toLowerCase()/' packages/core/src/index.js"
Enter
Type "git diff --color -U0 packages | tail -2"
Enter
Wait /\$\s*$/
Sleep 1s

Type "# Lage runs only what the change reaches, and frontrun picks the tests that cover it."
Enter
Type "FRONTRUN_ONLY=likely npx lage test --since HEAD --continue --reset-cache --log-level verbose 2>&1 | grep -E 'frontrun: running|FAIL|done|success:'"
Enter
Wait /\$\s*$/
Sleep 2s
Type "# tools never ran. core and ui passed. app ran 1 of 3 files, and that one failed first."
Enter
Sleep 2s

Hide
Type "clear"
Enter
Sleep 500ms
Show

Type "# Undo it. Lage restores every result from its cache."
Enter
Type "git checkout -- packages/core/src/index.js"
Enter
Type "npx lage test 2>&1 | grep -E 'skipped|Took'"
Enter
Wait /\$\s*$/
Sleep 2s

Hide
Type "git checkout -- packages/core/src/index.js"
Enter
Sleep 1s
