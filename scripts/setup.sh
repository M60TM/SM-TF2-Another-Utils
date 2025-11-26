# Environments
echo "SCRIPTS_PATH=sourcemod/scripting" >> $GITHUB_ENV
cd sourcemod/scripting

# Install Required Includes
cd include
wget "https://raw.githubusercontent.com/nosoop/stocksoup/master/functions.inc"