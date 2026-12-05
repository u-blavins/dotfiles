eval "$(/opt/homebrew/bin/brew shellenv)"

export SDKMAN_DIR="$HOME/.sdkman"
export NVM_DIR="$HOME/.nvm"
export KICS_QUERIES_PATH="/opt/homebrew/opt/kics/share/kics/assets/queries"
export AWS_REGION="eu-west-1"
export AWS_DEFAULT_REGION="eu-west-1"

# Keep SDKMAN's current Java & JAVA_HOME available without sourcing sdkman-init.sh
if [[ -d "$SDKMAN_DIR/candidates/java/current/bin" ]]; then
  export JAVA_HOME="$SDKMAN_DIR/candidates/java/current"
  export PATH="$JAVA_HOME/bin:$PATH"
fi

# Keep NVM's default Node available on PATH without sourcing nvm.sh
if [[ -f "$NVM_DIR/alias/default" ]]; then
  _nvm_default="$(<"$NVM_DIR/alias/default")"
  _nvm_bin=("$NVM_DIR/versions/node/v${_nvm_default#v}"*/bin(N))
  [[ -d "${_nvm_bin[-1]}" ]] && export PATH="${_nvm_bin[-1]}:$PATH"
  unset _nvm_default _nvm_bin
fi
