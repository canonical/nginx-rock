set allow-duplicate-recipes
set allow-duplicate-variables
import? 'rocks.just'

[private]
@default:
  just --list
  echo ""
  echo "For help with a specific recipe, run: just --usage <recipe>"

# Disabled: the chiselled folders get nginx from the Ubuntu archive, not from upstream tags
[group("maintenance")]
@update:
  echo "× 'just update' is disabled for this rock: it would write the newest upstream nginx tag into 'version', but the image holds the version the Ubuntu archive ships for the build-base. Edit 'version' by hand to match 'nginx -v' in the packed image." >&2
  exit 1

# Disabled: a new folder must match the nginx version the Ubuntu archive ships
[group("maintenance")]
@add-version version:
  echo "× 'just add-version' is disabled for this rock: a folder named after an upstream line would not contain that version. Add a folder only for the nginx version the Ubuntu archive ships for its build-base." >&2
  exit 1

# Disabled: nginx is a C project, so there is no Go module to scan
[group("security")]
@govulncheck version=latest_version:
  echo "× 'just govulncheck' does not apply to this rock: nginx is not a Go project. Use 'just scan' for the image's vulnerabilities." >&2
  exit 1
