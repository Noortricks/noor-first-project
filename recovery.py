#!/usr/bin/env python3
import os
import subprocess
import platform

CYAN = "\033[96m"
GREEN = "\033[92m"
RED = "\033[91m"
RESET = "\033[0m"

def clear():
    os.system("clear")

def adb_check():
    try:
        result = subprocess.run(
            ["adb", "version"],
            capture_output=True,
            text=True
        )
        print(GREEN + result.stdout + RESET)
    except FileNotFoundError:
        print(RED + "ADB is not installed." + RESET)

def device_check():
    try:
        result = subprocess.run(
            ["adb", "devices"],
            capture_output=True,
            text=True
        )
        print(result.stdout)
        print("ADB only accesses devices authorized for debugging.")
    except FileNotFoundError:
        print(RED + "ADB is not installed." + RESET)

def recovery_guide():
    print("""
ANDROID RECOVERY GUIDE

1. Identify your phone model.
2. Check the manufacturer's official recovery instructions.
3. A factory reset may erase your stored data.
4. Google account verification may be required after reset.
5. USB cable access alone cannot bypass the screen lock.
6. ADB requires USB debugging and prior authorization.

This tool does not remove passwords or bypass security.
""")

def system_info():
    print("System:", platform.system())
    print("Architecture:", platform.machine())
    print("Python:", platform.python_version())

def main():
    while True:
        clear()
        print(CYAN + """
=====================================
       NOOR PHONE RECOVERY
=====================================
""" + RESET)
        print("1. Check ADB")
        print("2. Check connected devices")
        print("3. Android recovery guide")
        print("4. System information")
        print("5. Exit")

        choice = input("\nSelect option: ")

        if choice == "1":
            adb_check()
            input("\nPress Enter...")
        elif choice == "2":
            device_check()
            input("\nPress Enter...")
        elif choice == "3":
            recovery_guide()
            input("\nPress Enter...")
        elif choice == "4":
            system_info()
            input("\nPress Enter...")
        elif choice == "5":
            print("Goodbye!")
            break
        else:
            print("Invalid option.")
            input("Press Enter...")

if __name__ == "__main__":
    main()
