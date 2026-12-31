import subprocess
import sys

def main():
    if len(sys.argv) > 1:
        result = subprocess.run(
            ["pkill", sys.argv[1]],
            capture_output=True,
            text=True,
        )
        if result.stdout == 0: # pkill killed waybar normally
            subprocess.Popen(sys.argv[1:])
            return 0 # kill waybar && run waybar
        elif result.stdout != 0: # pkill did not killed waybar
            subprocess.Popen(sys.argv[1:])
            return 2 # run waybar
    else:
        return 1 # failure

if __name__ == "__main__":
    sys.exit(main())

