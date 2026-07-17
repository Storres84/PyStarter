"""
Core Installer
PyStarter v0.1.0
"""

from pathlib import Path


class Installer:
    """
    Coordinates the complete project creation process.

    This class is responsible for collecting user input and
    orchestrating the creation of a new Python project.
    """

    def __init__(self):
        """Initialize the installer."""
        self.project_name = ""
        self.project_path = Path()
        self.project_type = "python"

    def run(self):
        """
        Execute the installer workflow.
        """
        self.show_banner()
        self.ask_project_information()
        self.show_summary()

    def show_banner(self):
        """Display the application banner."""
        print("=" * 50)
        print("           PyStarter")
        print("      Professional Project Generator")
        print("=" * 50)
        print()

    def ask_project_information(self):
        """Ask the user for project information."""
        self.project_name = input("Project name: ")

        path = input("Project path: ")

        self.project_path = Path(path)

    def show_summary(self):
        """Display the project summary."""
        print("\nProject Summary")
        print("------------------------")
        print(f"Name : {self.project_name}")
        print(f"Path : {self.project_path}")
        print(f"Type : {self.project_type}")
