DIST_FOLDER = Dist
GAME_LOVE = ${DIST_FOLDER}/game.love
EXCLUDE_ZIP = Dist/**\* .git/**\* Makefile .gitignore .editorconfig .luarc.json .make.lua _web/**\* Docs/**\* Tester/**\* story/**\*

main:
	@rm -rf ${DIST_FOLDER}
	@mkdir ${DIST_FOLDER}
	@zip -rq0 ${GAME_LOVE} . -x ${EXCLUDE_ZIP}
	@termux-share -d ${GAME_LOVE}

open:
	@termux-share -d ${GAME_LOVE}
