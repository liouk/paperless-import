# paperless-import

Label a Gmail message to import its PDF attachments into Paperless-ngx.
The importer resumes interrupted work and relabels the message only after
all its PDFs succeed.

![Dry run preview showing an invoice and its tags](preview.svg)

## Install

Requires Go 1.25+, the Google Workspace CLI (`gws`) and Paperless-ngx.

```sh
go install github.com/liouk/toolshed/paperless-import@latest
```

From a checkout, run `make install` in this directory to use `~/.local/bin`.

## Quick start

1. Authenticate `gws` to read Gmail and change message labels.
2. Save the [example config](config.example.yaml) as
   `~/.config/paperless-import/config.yaml`. Set your Paperless URL and
   supply the API token through `PAPERLESS_TOKEN`.
3. Create both Gmail labels and apply the source label to one message with a PDF.

## Usage

```sh
paperless-import --dry-run --limit 1  # Preview one document
paperless-import --limit 1            # Import it
paperless-import                      # Process the rest
```

A dry run downloads PDFs and saves local state. It leaves Gmail labels
and Paperless documents unchanged.

## Configuration

Use sender rules to assign tags, correspondents and document types.
Keep the download directory and SQLite database between runs. Check
uploads marked `uncertain` in Paperless before retrying them.
