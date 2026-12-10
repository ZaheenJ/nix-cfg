if (( $# < 3 || $# > 4 )); then
  printf 'Usage: age_fe FOLDER [ARCHIVE]\n       age_fd ARCHIVE [DIRECTORY]\n' >&2
  exit 2
fi

operation=$1
identity=$2
input=$(realpath -e -- "$3")
case "$operation" in
  encrypt)
    if [[ ! -d $input ]]; then
      printf 'Expected a directory: %s\n' "$input" >&2
      exit 1
    fi
    output=${4:-"$input.tar.age"}
    ;;
  decrypt)
    output=${4:-"${input%.tar.age}.restored"}
    ;;
  *) exit 2 ;;
esac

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

staging=$(mktemp -d -- "$parent/.age-folder.XXXXXXXX")
trap 'rm -rf -- "$staging"' EXIT

if [[ $operation == encrypt ]]; then
  tar -C "$input" -cf - . | age -e -i "$identity" -o "$staging/output"
else
  mkdir -- "$staging/output"
  age -d -i "$identity" "$input" | tar --ignore-zeros -C "$staging/output" -xf -
fi

# Publish the output after both commands in the pipeline succeed.
mv -T --update=none-fail -- "$staging/output" "$output"
