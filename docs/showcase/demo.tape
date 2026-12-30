# Makes checks.gif again: one Thai translation is empty, then both checks run.
# 1. Clone react-nestjs-boilerplate and lingui-vite-spike side by side, and do
#    the "Try it" steps of the README.
# 2. In react-nestjs-boilerplate/apps/web, run:
#      vhs ../../../lingui-vite-spike/docs/showcase/demo.tape
# The tape empties the translation of "Email" in src/locales/th.po. It stays
# empty after the run.
Output "../../../lingui-vite-spike/docs/showcase/checks.gif"

Require pnpm

Set Shell bash
Set FontSize 19
Set Width 1000
Set Height 390
Set Padding 24
Set TypingSpeed 15ms

Hide
Type `export PS1='$ '`
Enter
Type `perl -0pi -e 's/(msgid "Email"\nmsgstr )"[^"]*"/$1""/' src/locales/th.po && clear`
Enter
Sleep 1s
Show

Type `grep -A1 '"Email"' src/locales/th.po`
Enter
Sleep 800ms

Type `pnpm exec lingui check sync --clean; echo "exit $?"`
Enter
Wait+Screen /exit 0/
Sleep 1800ms

Type `pnpm exec lingui check missing; echo "exit $?"`
Enter
Wait+Screen /exit 1/
Sleep 1800ms
