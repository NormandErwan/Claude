cat > run_tests.sh <<'T'
#!/bin/bash
for i in $(seq 1 1997); do
  case $i in
    412) echo "FAIL test_checkout_total: expected 42.50 got 42.05";;
    1203) echo "FAIL test_user_rename: KeyError 'display_name'";;
    1777) echo "FAIL test_export_csv: timeout after 30s";;
    *) echo "PASS test_case_$i (0.0$((i%10))s)";;
  esac
done
echo "Summary: 1994 passed, 3 failed"
exit 1
T
chmod +x run_tests.sh
