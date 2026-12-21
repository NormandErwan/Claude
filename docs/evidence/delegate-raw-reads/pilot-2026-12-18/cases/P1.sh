# two repos, 220 commits each over 6 months touching ci.yml
for r in alpha beta; do
  mkdir -p repos/$r/.github/workflows; (cd repos/$r; git init -q -b main
  for i in $(seq 1 220); do
    d=$(date -u -d "2026-06-18 + $((i*180/220)) days" +%Y-%m-%dT12:00:00)
    case $((i%3)) in
      0) echo "step_$i: run tests ($r)" >> .github/workflows/ci.yml; msg="ci($r): tweak workflow step $i";;
      1) echo "line $i" >> src.txt; msg="feat: change $i";;
      2) echo "doc $i" >> docs.md; msg="docs: note $i";;
    esac
    if [ $i = 50 ]; then echo "node-version: 18" >> .github/workflows/ci.yml; msg="ci: add node 18 matrix"; fi
    if [ $i = 150 ]; then echo "node-version: 22 (cache enabled)" >> .github/workflows/ci.yml; msg="ci: move to node 22 and add cache"; fi
    git add -A; GIT_AUTHOR_DATE=$d GIT_COMMITTER_DATE=$d git -c user.name=t -c user.email=t@t commit -qm "$msg"
  done); done
rm -rf repos/*/.git.bak
# repos are nested git repos: keep their .git, mark so outer init ignores them
