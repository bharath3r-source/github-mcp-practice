# github-mcp-practice (Robot Framework + Selenium)

This is a starter Robot Framework project to test https://rahulshettyacademy.com using Selenium.

Files created
- requirements.txt — Python deps
- tests/search.robot — sample test
- tests/resources/common.resource — shared keywords & settings
- tests/libs/driver_manager.py — small Python Robot library to auto-download ChromeDriver

How to run (PowerShell)
1) Create and activate a Python venv (Windows PowerShell):
   python -m venv .venv
   .\.venv\Scripts\Activate.ps1

2) Install dependencies:
   pip install -r requirements.txt

3) Run the sample test:
   robot tests\search.robot

Notes
- The helper library uses webdriver-manager to download ChromeDriver and prepends its location to PATH so SeleniumLibrary's Open Browser can find it automatically.
- If your system blocks script execution, run PowerShell as Admin or enable execution for the session:
  Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
