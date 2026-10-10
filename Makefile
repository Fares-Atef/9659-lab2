DIR = watch_dir
MALIC_DIR = quarantine_dir
INTERVAL = 5

setup:
	mkdir -p $(MALIC_DIR)

antivirus: setup
	./antivirusd.sh $(DIR) $(MALIC_DIR) $(INTERVAL)

restore: setup
	./restore.sh $(DIR) $(MALIC_DIR)