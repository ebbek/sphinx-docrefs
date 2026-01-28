#! /usr/bin/env bash
# Project configuration file
export PROJECT_NAME="Sphinx: docrefs"
export PROJECT_ROOT=$PWD

if [ $USER == "ebbek" ] || [ $USER == "ebkr" ] || [ $USER == "ebbe" ]
then
   # Enable project specific configurations if there are any

   # Point to git config. Uncomment and configure as needed
   # config_override_var GIT_CONFIG_GLOBAL $PROJECT_ROOT/../gitconfig

   # Point to pylint config - only one of these should be there. Uncomment as needed
   # config_override_var PYLINTRC ../.pylintrc
   # config_override_var PYLINTRC ../pylintrc
   # config_override_var PYLINTRC ../.pylintrc.toml
   # config_override_var PYLINTRC ../pylintrc.toml

   alias show-doc='$BROWSER $PROJECT_ROOT/doc/_build/html/index.html'

   # We have some additional requirements
   export PROJECT_REQUIREMENTS_TXT=$PROJECT_ROOT/../requirements.txt

   set-venv -s $PROJECT_ROOT/..
fi
