# Robot Framework Tests on SauceDemo

The goal of this project was to automate UI tests using the SauceDemo website and Robot Framework.

## Technologies used

- Python
- Robot Framework
- Browser Library
- GitHub Actions

## Tests included

This project covers:

- Login
- SauceDemo users' special behavior
- Shopping Cart
- Checkout

## How to run tests?

Install dependencies:
    ```bash
    pip install -r requirements.txt
    rfbrowser init
    ```
Run tests:
    ```bash
    robot -d results tests/
    ```
Run a specific group of tests:
    ```bash
    robot -d results -i login tests/
    ```
The tags available are: 'login', 'cart', 'checkout', 'positive', 'negative', 'problem-user' and 'visual-user'.

## Continuous Integration

These tests are automatically run on every push and pull request by GitHub Actions.