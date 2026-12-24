# Fetch configuration from config dir

for f in ~/.config/zshrc/*; do
    if [ ! -d "$f" ]; then
        c=$(echo "$f" | sed -e "s=.config/zshrc=.config/zshrc/custom=")
        [[ -f "$c" ]] && source "$c" || source "$f"
    fi
done

# Android SDK / emulator (everything lives in ~/Android)
export ANDROID_HOME="$HOME/Android/Sdk"
export ANDROID_USER_HOME="$HOME/Android/home"
export ANDROID_AVD_HOME="$ANDROID_USER_HOME/avd"
export PATH="$HOME/Android/bin:$ANDROID_HOME/platform-tools:$ANDROID_HOME/emulator:$ANDROID_HOME/cmdline-tools/latest/bin:$PATH"

# opencode
export PATH=/home/gaxx/.opencode/bin:$PATH
