mkdir -p logs
awk 'BEGIN{for(i=1;i<=50000;i++){
 if(i==31234) print "2026-12-17T10:31:02Z ERROR migrate: relation \"orders_v2\" does not exist (db migration 0042 failed)";
 else printf "2026-12-17T10:%02d:%02dZ INFO step=%d worker=%d heartbeat ok payload=%s\n", int(i/3000)%60, i%60, i, i%8, "xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx"}}' > logs/deploy.log
echo "2026-12-17T10:31:03Z FATAL deploy aborted: exit 1" >> logs/deploy.log
