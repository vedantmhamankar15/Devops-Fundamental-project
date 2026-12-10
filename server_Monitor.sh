echo "================="
echo "Server Monitoring"
echo "================="

status = (sudo systemctl is-active nginx )

if [ status -eq "active" ]
then
	echo "Nginx server is running"
else
	echo "Nginx is not running. Restarting it"

	sudo systemctl start nginx

	status=$(systemctl is-active nginx)
	if [ status -eq "active" ]
	then
		echo "Nginx server is running."
	else
		echo "Nginx faile dto restart"
	fi

	
fi
