# guile-anthropic

guile-anthropic is a pure [Guile Scheme](https://www.gnu.org/software/guile/) client library for the [Anthropic API](https://docs.anthropic.com/en/home).

## Project structure

```
module/
  anthropic/
    client.scm        ; public: make-client, send-message, send-message/stream
    http.scm          ; low-level HTTP utilities, headers, JSON encoding
    messages.scm      ; /v1/messages (non-streaming)
    streaming.scm     ; /v1/messages (streaming) – stubbed for now
    types.scm         ; request/response shapes – initial stubs
    errors.scm        ; condition helpers and error mapping
    auth.scm          ; API key and version header resolution
    utils.scm         ; small helpers
    version.scm       ; library version constant
    private/
      json.scm        ; JSON adapter (expects guile-json)
      sse.scm         ; SSE parsing – stubbed for now

tests/
  run.scm             ; SRFI-64 test runner (single entrypoint)
  *.scm               ; module-level test suites

examples/
  basic.scm           ; minimal non-streaming call
  streaming.scm       ; streaming usage (not implemented yet)

doc/
  manual.texi         ; user manual (skeleton)

scripts/
  format, lint        ; formatting/lint helpers

.github/workflows/ci.yml  ; CI to build and run tests
GNUmakefile               ; build/test targets (uses guild)
guix.scm                  ; dev environment manifest
```

## Documentation

- In-repo manual: `doc/manual.texi` (skeleton; will expand as the API matures)
- Examples: `examples/basic.scm` and `examples/streaming.scm`

## Requirements

- Guile 3.0.x
- `guile-json` (JSON support used by `module/anthropic/private/json.scm`)
- `make` (for convenience targets)

## Installation (from source)

You can use the library directly from the repository by adding `module/` to your `GUILE_LOAD_PATH`:

```sh
export GUILE_LOAD_PATH="$(pwd)/module${GUILE_LOAD_PATH:+:$GUILE_LOAD_PATH}"
```

Or run with `-L module` when invoking Guile:

```sh
guile -L module examples/basic.scm
```

## Quick start

```sh
export ANTHROPIC_API_KEY=sk-ant-...   # required
guile -L module examples/basic.scm
```

Programmatic usage:

```scheme
(use-modules (anthropic client))

(let* ((client (make-client))
       (response (send-message client
                  `((model . "claude-3-5-sonnet-20240620")
                    (max_tokens . 64)
                    (messages . (((role . "user") (content . "Hello"))))))))
  (write response)
  (newline))
```

## Configuration

- `ANTHROPIC_API_KEY` (required): API key for the Anthropic API
- `ANTHROPIC_VERSION` (optional): defaults to `2023-06-01`

You can override `base-url` and `anthropic-version` via `make-client` keyword arguments.

## Building and testing

```sh
make test      # compile and run SRFI-64 test suite
make build     # compile modules with guild
```

## Contributing

See `CONTRIBUTING.md`. Please add tests for new functionality and run `make test` before submitting changes.

## License

guile-anthropic is licensed under the [MIT License](/LICENSE.md).

