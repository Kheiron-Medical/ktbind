import ast
import logging

def foo():  # [disallowed-name]
    print("apples")

try:
  # Using safer alternative to eval for simple expressions
  # For function calls, use proper importing or direct function references
  foo()
except Exception as e:
  logging.error(f"Error executing function: {e}")
  # Proper exception handling instead of silent pass