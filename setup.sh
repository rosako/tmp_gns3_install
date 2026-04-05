sudo tee /etc/systemd/system/gns3-server.service << EOF
[Unit]
Description=GNS3 Server
After=network.target

[Service]
Type=simple
User=$(whoami)
ExecStart=/home/$(whoami)/gns3-env/bin/gns3server
Restart=on-failure

[Install]
WantedBy=multi-user.target
EOF

sudo systemctl daemon-reload
sudo systemctl enable gns3-server
sudo systemctl start gns3-server
