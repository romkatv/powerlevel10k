# Run with zsh -f tests/nvm-default.zsh.
source ${0:A:h:h}/powerlevel10k.zsh-theme || exit 1
setopt extended_glob

NVM_DIR=$(mktemp -d) || exit 1
trap 'rm -rf -- "$NVM_DIR"' EXIT
mkdir -p $NVM_DIR/alias $NVM_DIR/versions/node/v22.{1.0,10.0} || exit 1

# A partial version matches complete components, not a string prefix.
for default expected in 22.1 v22.1.0 v22.1 v22.1.0 22 v22.10.0; do
  print -r -- $default >$NVM_DIR/alias/default || exit 1
  if ! _p9k_nvm_ls_default || [[ $_p9k__ret != $expected ]]; then
    print -u2 -r -- "$default: expected $expected, got $_p9k__ret"
    exit 1
  fi
done
