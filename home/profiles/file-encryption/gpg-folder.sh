if (( $# < 2 || $# > 3 )) || [[ $1 != encrypt && $1 != decrypt ]]; then
  printf 'Usage: gpg-folder encrypt FOLDER [ARCHIVE]\n       gpg-folder decrypt ARCHIVE [DIRECTORY]\n' >&2
  exit 2
fi

operation=$1
input=$(realpath -e -- "$2")
if [[ $operation == encrypt ]]; then
  if [[ ! -d $input ]]; then
    printf 'Expected a directory: %s\n' "$input" >&2
    exit 1
  fi
  output=${3:-"$input.tar.gpg"}
else
  output=${3:-"${input%.tar.gpg}.restored"}
fi

parent=$(realpath -e -- "$(dirname -- "$output")")
output="${parent%/}/$(basename -- "$output")"
if [[ -e $output || -L $output ]]; then
  printf 'Output already exists: %s\n' "$output" >&2
  exit 1
fi
if [[ $operation == encrypt && $output == "${input%/}/"* ]]; then
  printf 'Choose an archive path outside the folder: %s\n' "$output" >&2
  exit 1
fi

staging=$(mktemp -d -- "$parent/.gpg-folder.XXXXXXXX")
trap 'rm -rf -- "$staging"' EXIT

if [[ $operation == encrypt ]]; then
  tar -C "$input" -cf - . | gpg --no-symkey-cache --symmetric --output "$staging/output"
else
  mkdir -- "$staging/output"
  gpg --no-symkey-cache --decrypt "$input" | tar --ignore-zeros -C "$staging/output" -xf -
fi

# Publish the output after both commands in the pipeline succeed.
mv -T --update=none-fail -- "$staging/output" "$output"
