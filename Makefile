repos.txt: $(wildcard */.git)
	ls -d $^ | xargs -I{} -n1  git -C {} remote get-url origin > $@

