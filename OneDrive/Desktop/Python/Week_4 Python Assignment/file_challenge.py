def modify_file(input_file, output_file):
    """Reads a file, modifies its content, and writes to a new file."""
    try:
        with open(input_file, "r") as infile:
            content = infile.read()

        # Example modification: make all text uppercase
        modified_content = content.upper()

        with open(output_file, "w") as outfile:
            outfile.write(modified_content)

        print(f"✅ File has been modified and saved to '{output_file}'")

    except FileNotFoundError:
        print(f"❌ Error: The file '{input_file}' does not exist.")
    except Exception as e:
        print(f"⚠️ An error occurred: {e}")


def read_file_with_error_handling():
    """Reads a file while handling common errors."""
    try:
        filename = input("Enter filename to open: ")
        with open(filename, "r") as f:
            print("\n📄 File content:\n")
            print(f.read())
    except FileNotFoundError:
        print("❌ File not found! Please check the name and try again.")
    except PermissionError:
        print("❌ You don’t have permission to read this file.")
    except Exception as e:
        print(f"⚠️ Unexpected error: {e}")


def main():
    while True:
        print("\n=== File Handling Challenge Menu ===")
        print("1. 🖋️ Read a file and write modified version")
        print("2. 🧪 Read a file with error handling")
        print("3. ❌ Exit")
        
        choice = input("Choose an option (1-3): ")

        if choice == "1":
            input_file = input("Enter the name of the file to read: ")
            output_file = "modified_" + input_file
            modify_file(input_file, output_file)

        elif choice == "2":
            read_file_with_error_handling()

        elif choice == "3":
            print("👋 Exiting program. Goodbye!")
            break
        else:
            print("⚠️ Invalid choice. Please try again.")


# Run program
if __name__ == "__main__":
    main()
