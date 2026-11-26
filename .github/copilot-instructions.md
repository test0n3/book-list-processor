# Book List Processor

## Project overview

This is a small Ruby command-line utility that cleans book and audiobook
filename lists.

The project goal is to:

- Read a text file containing filenames, such as `input.txt` or the
  `*_list.txt` files.
- Remove ebook and media extensions.
- Extract the usable title from filenames.
- Normalize titles for comparison.
- Remove duplicate titles.
- Write cleaned, de-duplicated titles to a text output file.

The script is currently a single Ruby entry point: `process_list.rb`.

## Development conventions

- Use Ruby compatible with `.ruby-version` (Ruby 4.0.10).
- Keep the implementation small and dependency-free unless a dependency is
  explicitly needed.
- Preserve existing filenames and text encoding as much as possible.
- Preserve the original title text in output while using normalized titles only
  for duplicate comparison.
- Prefer pure helper methods for parsing and normalization so behavior can be
  tested independently.
- Remove dead/debug code and temporary print statements when implementing
  substantial changes.

## Filename normalization

The supported ebook and media extensions are:

- `epub`, `mobi`, `pdf`, `chm`, `azw3`, `mp4`, `mp3`, `lit`, `txt`

Normalize titles for duplicate detection with Unicode NFKC normalization,
lowercasing, punctuation removal, whitespace collapse, and trimming.

Do not remove `-` or other separators from output titles; they may be meaningful.
The extraction of a title from a line and the normalization used for comparison
are separate operations.

## Running the project

Run the current script with:

```console
ruby process_list.rb
```

The script reads `input.txt` by default and writes `unique_input.txt`.
The content of the resulting file `unique_input.txt` should be similar to `test_unique_input.txt`.

## Tasks and validation

Before concluding a change:

1. Run the script against `input.txt`.
2. Verify the output contains no duplicate normalized titles.
3. Verify ebook/media extensions are removed where expected.
4. Run `ruby -c process_list.rb` for syntax validation.

To test the output for file `input.txt`, compare `unique_input.txt` with `test_unique_input.txt`.
