''
if [[ $# -lt 1 ]]; then
  echo "Usage: $(basename "$0") <name>"

  exit 1
fi

name="$1"

if [[ -d $name ]]; then
  echo "Module $name already exists. Aborting."

  exit 1
fi

mkdir "$name" && cd "$name"

mkdir -p "tests/modules/''${name}_test"
mkdir -p src/{Action,Controller,Plugin/Block,Plugin/Form,Repository}
mkdir -p tests/src/{Functional,Kernel,Unit}

touch "''${name}".{routing,services}.yml

cat > "$name.info.yml" << EOF
name: $name
description: TODO
core_version_requirement: ^10 || ^11
dependencies: []
package: TODO
EOF
''
