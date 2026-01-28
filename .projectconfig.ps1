#! /usr/bin/env pwsh
# Project configuration file
$Env:PROJECT_NAME = "Sphinx: docrefs"
$Env:PROJECT_ROOT = $PWD

if ( $Env:USERNAME -eq "ebkr" || $Env:USERNAME -eq "ebbek" || $Env:USERNAME -eq "ebbe" )
{
   # Enable project specific configurations if there are any

   # Point to git config. Uncomment and configure as needed
   # config_override_var GIT_CONFIG_GLOBAL (Join-Path -Path ".." -ChildPath "gitconfig")

   # Point to pylint config - only one of these should be there. Uncomment as needed
   # config_override_var PYLINTRC (Join-Path -Path ".." -ChildPath ".pylintrc")
   # config_override_var PYLINTRC (Join-Path -Path ".." -ChildPath "pylintrc")
   # config_override_var PYLINTRC (Join-Path -Path ".." -ChildPath ".pylintrc.toml")
   # config_override_var PYLINTRC (Join-Path -Path ".." -ChildPath "pylintrc.toml")

   # This alias relies on the .html file association being configured properly
   Set-Alias -Name Show-Doc -Value (Join-Path -Path $Env:PROJECT_ROOT -ChildPath "doc" -AdditionalChildPath "_build","html","index.html")

   # We have some additional requirements
   $Env:PROJECT_REQUIREMENTS_TXT = Join-Path -Path $Env:PROJECT_ROOT -ChildPath ".." -AdditionalChildPath "requirements.txt"

   Set-Venv -StartPath (Join-Path -Path $Env:PROJECT_ROOT -ChildPath "..")
}