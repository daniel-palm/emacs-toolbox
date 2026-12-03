# BG Emacs Distrobox

Arch-based distrobox with Emacs (pgtk/Wayland) and evil mode. All Emacs packages are
baked into the image, so nothing is fetched from ELPA/MELPA at runtime.

Image source: https://github.com/<you>/emacs-toolbox, pulled through Artifactory's
`cpt-docker-ghcr-dev-remote`.

## Install/Setup

```sh
cp distrobox/* ~/bin/
chmod +x ~/bin/distrobox*
# add ~/bin to PATH
export PATH=$PATH:$HOME/bin
```

## Create a distrobox

```sh
distrobox create -i registry.prod.bankgirot.org/cpt-docker-ghcr-dev-remote/<you>/emacs-toolbox:main \
  -p --init -n emacs \
  --volume /etc/ssl:/etc/ssl:ro \
  --volume /usr/local/share/ca-certificates:/usr/local/share/ca-certificates:ro
```

## Enter distrobox

```sh
distrobox enter emacs
```

## Install the Emacs config (when inside container)

```sh
mkdir -p ~/.config/emacs
ln -sf "$PWD/dotfiles/emacs/init.el" ~/.config/emacs/init.el
```

Remove `~/.emacs` and `~/.emacs.d` if they exist, or Emacs will use those instead.

## Export Emacs as desktop shortcut (when inside container)

```sh
distrobox-export -a emacs
```

## Key bindings

Leader is `SPC` in normal/visual state:

| Key | Action |
|-----|--------|
| `SPC SPC` | find file in project |
| `SPC f f` / `SPC f r` | find file / recent files |
| `SPC b b` / `SPC b k` | switch buffer / kill buffer |
| `SPC /` | ripgrep in project |
| `SPC s s` | search lines in buffer |
| `SPC p p` | switch project |
| `SPC g g` | magit |
| `SPC o t` | terminal (eat) |
| `SPC w ...` | window commands (`SPC w v`, `SPC w s`, ...) |

Language servers (gopls, bash, yaml, python) start automatically via eglot.

## Adding Emacs packages

Packages can't be installed from inside the air-gapped environment. Add them to
`install-packages.el` in the GitHub repo, let the image rebuild, then recreate the box
(`distrobox rm emacs` and run the create command again).

## Enable rootless podman (when inside container)

```sh
sudo usermod --add-subuids 100000-165535 --add-subgids 100000-165535 $USER

# test podman
podman run -it -e POSTGRES_PASSWORD=test --rm artifactory.prod.bankgirot.org/int-dockertest/postgres
```
