# Workbench wrapper: runs start_app.sh for Workbench versions whose
# Applications only accept Python scripts. Delete if yours accepts .sh directly.
import subprocess

subprocess.run(["bash", "backend/scripts/start_app.sh"], check=True)
