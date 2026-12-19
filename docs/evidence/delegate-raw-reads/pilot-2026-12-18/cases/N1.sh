echo x > a.txt
for i in $(seq 1 20); do echo $i >> a.txt; git init -q -b main 2>/dev/null; git add -A; git -c user.name=t -c user.email=t@t commit -qm "change $i"; done
