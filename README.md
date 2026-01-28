# Trivy-License Vulnerable Repository

This repository contains intentionally vulnerable dependencies with problematic licenses for testing Trivy-License scanner.

## Purpose

This repository is designed to demonstrate how Trivy-License detects license violations in dependencies. It includes multiple dependency files with packages that have various problematic licenses.

## License Vulnerabilities Included

1. **GPL-3.0** - Strong copyleft license requiring source code distribution
2. **AGPL-3.0** - Strong network copyleft license
3. **LGPL-3.0** - Lesser GNU license with linking requirements
4. **SSPL-1.0** - Server Side Public License (MongoDB)
5. **BUSL-1.1** - Business Source License (restrictive)
6. **CC-BY-NC-4.0** - Non-commercial Creative Commons license
7. **CC-BY-SA-4.0** - Share-alike license requiring derivative works under same license
8. **EUPL-1.2** - European Union Public License (copyleft)
9. **MPL-2.0** - Mozilla Public License (weak copyleft)
10. **Proprietary license** - Non-OSI approved license

## Files

- `package.json` - Node.js dependencies with various problematic licenses
- `requirements.txt` - Python dependencies with license issues
- `go.mod` - Go module with GPL-licensed packages
- `Cargo.toml` - Rust crate with mixed licenses
- `pom.xml` - Maven project with problematic Java dependencies
- `Gemfile` - Ruby gems with restrictive licenses
- `.csproj` - .NET project with non-compliant packages

## Usage

Run Trivy-License against this repository:

```bash
trivy fs --scanners license trivy-license-vulnerable-repo/
```

## Expected Results

Trivy should detect license violations across multiple dependency files, covering a range of license types and severities.

## File Structure

```
trivy-license-vulnerable-repo/
├── README.md
├── package.json
├── package-lock.json
├── node_modules/ (containing packages with various licenses)
├── requirements.txt
├── go-app/go.mod
├── go-app/internal/ (GPL and AGPL license files)
├── rust-app/Cargo.toml
├── java-app/pom.xml
├── ruby-app/Gemfile
├── dotnet-app/TrivyLicenseVulnerable.csproj
└── test_scan.sh
```

## Testing

Run the test script to see expected results:

```bash
./test_scan.sh
```

## Note

This repository is for educational and testing purposes only. The packages referenced may not actually exist or may have different licenses in reality.