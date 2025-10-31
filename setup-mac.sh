#!/bin/bash
set -e

echo "🚀 Setting up your MacBook development environment..."

# 1️⃣ Install Homebrew (if not installed)
if ! command -v brew &>/dev/null; then
  echo "📦 Installing Homebrew..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
else
  echo "✅ Homebrew already installed."
fi

echo "🔄 Updating Homebrew..."
brew update

# 2️⃣ Essential CLI tools
echo "🧩 Installing essential command-line tools..."
brew install git wget curl tree htop neofetch

# 3️⃣ DevOps & Cloud tools
echo "☁️ Installing cloud & DevOps tools..."
brew install azure-cli kubectl helm terraform kustomize kubectx

# 4️⃣ Terminal & shell enhancements
echo "💻 Installing iTerm2 and Oh My Zsh..."
brew install --cask iterm2

# Install Oh My Zsh if not installed
if [ ! -d "$HOME/.oh-my-zsh" ]; then
  echo "🎨 Installing Oh My Zsh..."
  sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
fi

# Add useful plugins
echo "🔧 Adding zsh plugins..."
brew install zsh-autosuggestions zsh-syntax-highlighting
echo "source $(brew --prefix)/share/zsh-autosuggestions/zsh-autosuggestions.zsh" >> ~/.zshrc
echo "source $(brew --prefix)/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" >> ~/.zshrc

# 5️⃣ Developer tools & SDKs
echo "⚙️ Installing development SDKs..."
brew install node nvm
brew install --cask dotnet-sdk
# brew install --cask visual-studio-code
brew install --cask postman
brew install --cask docker
brew install lens

# 6️⃣ Productivity tools
echo "🧠 Installing productivity tools..."
brew install --cask raycast
brew install --cask rectangle
brew install --cask alt-tab

# 7️⃣ Configure git
echo "🪶 Configuring Git..."
git config --global user.name "Hieu Dang Thanh"
git config --global user.email "thanhhieu0706@outlook.com"
git config --global core.editor "code --wait"
git config --global init.defaultBranch main

# Setup Powershell
echo "⚡ Installing PowerShell..."
brew install --cask powershell

# 8️⃣ Optional utilities
echo "🔍 Installing optional utilities..."
brew install jq yq httpie watch

# 9️⃣ Cleanup
echo "🧹 Cleaning up..."
brew cleanup

echo "✅ Setup complete! Please restart your terminal (or run 'source ~/.zshrc')."
echo "🌟 Your Mac is now ready for fullstack + cloud development!"
