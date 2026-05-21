from webdriver_manager.chrome import ChromeDriverManager
import os

class DriverManager:
    """Simple Robot library to install chromedriver using webdriver-manager."""

    def install_chromedriver(self):
        """
        Downloads ChromeDriver and prepends its directory to PATH so SeleniumLibrary can open Chrome.
        Returns the full path to the downloaded chromedriver binary.
        """
        path = ChromeDriverManager().install()
        dirpath = os.path.dirname(path)
        os.environ["PATH"] = dirpath + os.pathsep + os.environ.get("PATH", "")
        return path
