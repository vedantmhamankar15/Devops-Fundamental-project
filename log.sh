
echo "=== FAILED LOGIN ATTEMPTS ===" > log-report.txt
sudo journalctl -u ssh -u sshd | grep -i "failed" | tail -n 20 >> log-report.txt

echo -e "\n=== SSH LOGIN ACTIVITY ===" >> log-report.txt
sudo journalctl -u ssh -u sshd | grep -i "accepted" | tail -n 20 >> log-report.txt

echo -e "\n=== SYSTEM ERRORS ===" >> log-report.txt
sudo journalctl -p err -b >> log-report.txt


echo -e "\n=== WARNING MESSAGES ===" >> log-report.txt
sudo journalctl -p warning -b | tail -n 20 >> log-report.txt

