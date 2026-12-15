FROM hub.osg-htc.org/pelican-ci/pelican-dev:latest-itb

# Shell tooling and GitHub tooling
RUN dnf install -y fzf zsh zsh-autosuggestions zsh-syntax-highlighting git gh \
 && dnf clean all \
 && test -x /usr/bin/gh

# Install gh wrapper
COPY gh-wrapper.sh /usr/local/bin/gh
RUN chmod 755 /usr/local/bin/gh

# Git is already installed. Change SSH to HTTPS for all git remotes
RUN git config --system credential.https://github.com.helper '!/usr/local/bin/gh auth git-credential' \
 && git config --system url."https://github.com/".insteadOf "git@github.com:" \
 && git config --system --add url."https://github.com/".insteadOf "ssh://git@github.com/"

# Non-root user at uid 1000 with zsh as login shell
# (replaces the common-utils feature and the sudo usermod)
ARG USERNAME=vscode
ARG UID=1000
RUN groupadd -g ${UID} ${USERNAME} \
 && useradd -m -u ${UID} -g ${UID} -s /usr/bin/zsh ${USERNAME} \
 && mkdir -p /home/${USERNAME}/go /home/${USERNAME}/.claude /home/${USERNAME}/.local/bin \
 && chown -R ${USERNAME}:${USERNAME} /home/${USERNAME}

USER ${USERNAME}
ENV GOPATH=/home/${USERNAME}/go \
    PATH=/usr/local/go/bin:/home/${USERNAME}/go/bin:/home/${USERNAME}/.local/bin:${PATH}

# Go debugger (was the team's postCreateCommand)
RUN go install github.com/go-delve/delve/cmd/dlv@latest

COPY --chown=${USERNAME}:${USERNAME} zshrc /home/${USERNAME}/.zshrc

WORKDIR /workspaces/pelican
