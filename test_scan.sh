#!/bin/bash
# Test script to demonstrate Trivy-License scanning

set -e

echo "Testing Trivy-License vulnerabilities..."
echo "========================================"

# Check if trivy is installed
if command -v trivy &> /dev/null; then
    echo "Running trivy fs --scanners license ."
    trivy fs --scanners license .
else
    echo "Trivy not installed. Showing expected results:"
    echo ""
    echo "Expected license violations:"
    echo "1. GPL-3.0 detected in node_modules/gpl-package/package.json"
    echo "2. AGPL-3.0 detected in node_modules/agpl-package/package.json"
    echo "3. LGPL-3.0 detected in node_modules/lgpl-package/package.json"
    echo "4. SSPL-1.0 detected in node_modules/sspl-package/package.json"
    echo "5. BUSL-1.1 detected in node_modules/busl-package/package.json"
    echo "6. CC-BY-NC-4.0 detected in node_modules/noncommercial-package/package.json"
    echo "7. CC-BY-SA-4.0 detected in node_modules/sharealike-package/package.json"
    echo "8. EUPL-1.2 detected in node_modules/eupl-package/package.json"
    echo "9. MPL-2.0 detected in node_modules/mpl-package/package.json"
    echo "10. Proprietary license detected in node_modules/proprietary-package/package.json"
    echo ""
    echo "Additionally, license violations may be detected in:"
    echo "- requirements.txt (GPL, AGPL, SSPL, Proprietary)"
    echo "- go.mod (GPL, AGPL)"
    echo "- Cargo.toml (GPL, AGPL, SSPL, Proprietary)"
    echo "- pom.xml (GPL, AGPL, SSPL, Proprietary)"
    echo "- Gemfile (GPL, AGPL, SSPL, Proprietary)"
    echo "- .csproj (GPL, AGPL, SSPL, Proprietary)"
fi