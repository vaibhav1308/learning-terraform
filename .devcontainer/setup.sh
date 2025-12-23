#!/bin/bash

# Install Azure DevOps extension only if missing
if ! az extension list | grep -q "azure-devops"; then
    echo "Installing Azure DevOps extension..."
    az extension add --name azure-devops
fi

# Apply Aliases
ALIASES="
alias tf='terraform'
alias k='kubectl'
alias apr='az pipelines run'
"

# Add to both .bashrc and .zshrc to be safe
echo "$ALIASES" >> ~/.bashrc
echo "$ALIASES" >> ~/.zshrc

echo "Setup complete!"