# What is a virtual environment
What is a virtual environment in a context of CHICKEN?
...

# Installation

## Gentoo Linux

```sh
# Enable and update our overlay
sudo eselect enable riru
sudo emaint sync -r riru

# Configure USE-flags and install the program
sudo euse -p dev-chicken/coop -E iddqd
sudo emerge -av dev-chicken/coop
```

## MacOS

```sh
# Enable and update our brew tap
brew tap github.com/pkulev/brew
...

# Install the program
brew install chicken-coop
```

# Usage

## Create a virtual environment

```sh
# Create a default virtual environment in the .coop directory:
coop

# Or set a directory of your choice:
coop .venv
```

## Activation
To activate a virtual environment use one of generated scripts in `.coop/bin` directory
(choose the one appropriate for you shell):
```sh
# bash
source .coop/bin/activate

# fish
source .coop/bin/activate.fish
```

These scripts alter some CHICKEN variables while saving their old values to restore the state later.
The list of supported variables:

- **TBA**

## Work on your project
With an activated environment chicken compiler will search the eggs (user-installed modules) and
default CHICKEN libraries in the `.venv/lib/chicken-5.4.0` directory, as well as `chicken-install`
and `chicken-uninstall` programs will do their thing on that directory.

## Deactivation
For every shell script a `deactivate` function will be defined, so just call it to restore
the previous environment variables' values:

```sh
deactivate
```

# TDODO
This project is heavily based on Jim Ursetto's work in his [cenv project](https://github.com/ursetto/cenv).
I personally love his implementation as dependency-free script, but I also want
a full-fledged project-management utility for CHICKEN like `uv` is for Python.

# Similar projects
- https://github.com/ursetto/cenv - aforedmentioned  # TODO
- henhen
- ???
