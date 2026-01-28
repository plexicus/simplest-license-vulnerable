module trivy-license-vulnerable-go

go 1.21

require (
    github.com/agpl-package v1.0.0
    github.com/gpl-package v1.0.0
)

replace (
    github.com/agpl-package => ./internal/agpl
    github.com/gpl-package => ./internal/gpl
)