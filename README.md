# op-dotenv

[direnv](https://direnv.net/) helper that resolves [1Password secret references](https://developer.1password.com/docs/cli/secret-references/) from `.env.op` files.

Write your secrets as `op://` URIs, and `op_dotenv` will resolve them into environment variables via a single `op inject` call.

## Prerequisites

- [1Password CLI (`op`)](https://developer.1password.com/docs/cli/get-started/)
- [direnv](https://direnv.net/docs/installation.html)

## Install

```bash
curl -fsSL https://raw.githubusercontent.com/RyogaK/op-dotenv/main/install.sh | bash
```

This places `op_dotenv.sh` into `~/.config/direnv/lib/`, where direnv automatically loads it.

To update, run the same command again.

## Uninstall

```bash
rm ~/.config/direnv/lib/op_dotenv.sh
```

## Usage

### 1. Create `.env.op`

```dotenv
DATABASE_URL=op://Development/Database/url
API_KEY=op://Development/MyService/credential
```

### 2. Reference in `.envrc`

```bash
op_dotenv
```

With options:

```bash
# Specify a 1Password account
op_dotenv --account my.1password.com

# Specify a custom file path
op_dotenv path/to/.env.op
```

### 3. Allow direnv

```bash
direnv allow
```

Your secrets are now available as environment variables.

## How it works

1. Reads `.env.op` (a dotenv-style file with `op://` secret references)
2. Runs `op run --env-file` to resolve all secret references
3. Captures the environment via `direnv dump` and exports it

Only requires one biometric/password prompt regardless of how many secrets you have.

## Tips

- Add `.env.op` to `.gitignore` if the vault paths themselves are sensitive, or commit it if they are not (the file contains no actual secrets).
- `op_dotenv` calls `watch_file` so direnv will reload automatically when `.env.op` changes.

## License

MIT
