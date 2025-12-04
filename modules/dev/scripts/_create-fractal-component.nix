''
if [[ $# -lt 1 ]]; then
  echo "Usage: $(basename "$0") <name>"

  exit 1
fi

name="$1"

if [[ -d $name ]]; then
  echo "Component $name already exists. Aborting."

  exit 1
fi

mkdir -p "$name"

cat > "$name/$name.config.yml" << EOF
context: []
variants: []
EOF

touch "$name/$name.twig"
''
