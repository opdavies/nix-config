''
if [[ $# -eq 0 ]]; then
  echo "Usage: $(basename "$0") <name>"

  exit 1
fi

name="$1"

if [[ -d $name ]]; then
  echo "Package $name already exists. Aborting."

  exit 1
fi

mkdir "$name" && cd "$name"

mkdir -p cmd internal

cat > main.go << EOM
package main

func main() {

}
EOM
''
