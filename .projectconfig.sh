#! /usr/bin/env bash
# Project configuration file
export PROJECT_NAME="Sphinx Projects: Sphinx-Docrefs"
export PROJECT_ROOT=$PWD

pushd ..
Set-Venv
popd

alias showdoc='browser $PROJECT_ROOT/docs/_build/html/index.html'

# Enable project specific configurations if there are any

# Point to git config. Uncomment and configure as needed
# config_override_var GIT_CONFIG_GLOBAL ../gitconfig

# Point to pylint config - only one of these should be there. Uncomment as needed
# config_override_var PYLINTRC ../.pylintrc
# config_override_var PYLINTRC ../pylintrc
# config_override_var PYLINTRC ../.pylintrc.toml
# config_override_var PYLINTRC ../pylintrc.toml

