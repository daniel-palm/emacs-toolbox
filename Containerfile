FROM ghcr.io/ublue-os/arch-toolbox:latest

# Everything comes from the official Arch repos, so no AUR/build user is needed.
RUN pacman -Syu --noconfirm \
        emacs-wayland \
        ttf-jetbrains-mono \
        noto-fonts-cjk \
        glibc-locales \
        xdg-user-dirs \
        curl \
        openssh \
        git \
        ripgrep \
        fd \
        fzf \
        jq \
        go-yq \
        direnv \
        podman \
        fuse-overlayfs \
        systemd \
        shellcheck \
        gopls \
        bash-language-server \
        yaml-language-server \
        python-lsp-server && \
    pacman -S --clean --clean --noconfirm && \
    rm -rf /var/cache/pacman/pkg/*

# Emacs packages are baked in system-wide: the air-gapped side has no ELPA/MELPA access.
# /usr/share/emacs/site-lisp/elpa is on Emacs' default package-directory-list,
# so every user gets them activated automatically at startup.
COPY install-packages.el /tmp/install-packages.el
RUN emacs --batch -l /tmp/install-packages.el && \
    rm -rf /tmp/* /root/.emacs.d /root/.config/emacs
