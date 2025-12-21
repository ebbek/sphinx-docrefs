#! /usr/bin/env pwsh
# Project configuration file
$Env:PROJECT_NAME = "Sphinx Projects: Sphinx-Docrefs"
$Env:PROJECT_ROOT = $PWD

pushd ..
Set-Venv
popd

function showdoc()
{
   browser (Join-Path -Path $Env:PROJECT_ROOT -ChildPath docs -AdditionalChildPath _build,html,index.html)
}

# Enable project specific configurations if there are any

# Point to git config. Uncomment and configure as needed
# config_override_var GIT_CONFIG_GLOBAL (Join-Path -Path ".." -ChildPath "gitconfig")

# Point to pylint config - only one of these should be there. Uncomment as needed
# config_override_var PYLINTRC (Join-Path -Path ".." -ChildPath ".pylintrc")
# config_override_var PYLINTRC (Join-Path -Path ".." -ChildPath "pylintrc")
# config_override_var PYLINTRC (Join-Path -Path ".." -ChildPath ".pylintrc.toml")
# config_override_var PYLINTRC (Join-Path -Path ".." -ChildPath "pylintrc.toml")

