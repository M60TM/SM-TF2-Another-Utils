# Environments
echo "SCRIPTS_PATH=sourcemod/scripting" >> $GITHUB_ENV
cd sourcemod/scripting

export PLUGIN_VERSION=$(sed -En '/#define PLUGIN_VERSION\W/p' tf2_another_utils.sp)
echo "PLUGIN_VERSION<<EOF" >> $GITHUB_ENV
echo $PLUGIN_VERSION | grep -o '[0-9]*\.[0-9]*' >> $GITHUB_ENV
echo 'EOF' >> $GITHUB_ENV

sed -i -e 's/#define PLUGIN_VERSION_REVISION.*".*"/#define PLUGIN_VERSION_REVISION "'$PLUGIN_VERSION_REVISION'"/g' tf2_another_utils.sp

# Install Required Includes
cd include
wget "https://raw.githubusercontent.com/nosoop/stocksoup/master/functions.inc"