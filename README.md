# Fuhry Neovim Debian Repo

Automatic Debian APT repository for the latest [Neovim](https://github.com/neovim/neovim) builds (amd64 + arm64).

### 🧩 Add this repo

```bash
sudo curl -fsSL https://fuhrysteve.github.io/neovim-debian-repo/public.gpg | sudo tee /usr/share/keyrings/fuhry-neovim.gpg >/dev/null
echo "deb [arch=amd64,arm64 signed-by=/usr/share/keyrings/fuhry-neovim.gpg] https://fuhrysteve.github.io/neovim-debian-repo stable main" | sudo tee /etc/apt/sources.list.d/fuhry-neovim.list
sudo apt update
sudo apt install neovim
