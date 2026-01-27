# Configuration file for the Sphinx documentation builder.
#
# For the full list of built-in configuration values, see the documentation:
# https://www.sphinx-doc.org/en/master/usage/configuration.html

import pathlib
import sys

# -- Project information -----------------------------------------------------
# https://www.sphinx-doc.org/en/master/usage/configuration.html#project-information

project = 'sphinx-docrefs'
copyright = '2026, Ebbe Kristensen'
author = 'Ebbe Kristensen'
release = '0.1.0'

# -- Breathe configuration ---------------------------------------------------
sys.path.append( f"{pathlib.Path.cwd() / "ext" / "breathe"}" )
breathe_projects = { "myproject": pathlib.Path.cwd() / "_doxygen" }
breathe_default_project = "sphinx-docrefs"

# -- General configuration ---------------------------------------------------
# https://www.sphinx-doc.org/en/master/usage/configuration.html#general-configuration

extensions = [
    'myst_parser',
    'breathe',
    ]

templates_path = ['_templates']
exclude_patterns = ['_build', 'Thumbs.db', '.DS_Store']

# -- Options for HTML output -------------------------------------------------
# https://www.sphinx-doc.org/en/master/usage/configuration.html#options-for-html-output

html_theme = 'pydata_sphinx_theme'
html_static_path = ['_static']
