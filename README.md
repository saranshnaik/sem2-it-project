# File System Simulator

A command-line file system simulator in C: `mkdir`, `cd`, `ls`, `touch`, `cat` and more, all running on in-memory data structures.

[![docker](https://github.com/saranshnaik/sem2-it-project/actions/workflows/docker.yml/badge.svg)](https://github.com/saranshnaik/sem2-it-project/actions/workflows/docker.yml)
![C](https://img.shields.io/badge/language-C-blue)
![Docker](https://img.shields.io/badge/docker-ready-2496ED)

## Demo

Output from the container for a short session (colour codes removed; the prompt is the current path followed by `>`):

```text
/>mkdir documents
Directory successfully created.
/>mkdir apps
Directory successfully created.
/>cd documents
/documents>touch notes.txt
File created successfully.
/documents>gedit notes.txt
Enter content of file: hello from the simulator
Content written successfully.
/documents>cat notes.txt
Content of file 'notes.txt': hello from the simulator
/documents>cd /
/>ls
Directory listing for /:
apps  documents  (no files)
```

A recorded GIF is not included yet: N/A.

## Problem

A file system is a tree of directories and files that most people only use through a shell. This project, made by the author and a team for the course CS102, builds a small version of one to practise pointers, dynamic memory, linked lists, trees, sorting and searching in C.

Fun fact: LLMs weren't as useful at the time, and yet just by looking at the code, the professor accused us of using an LLM to write it. So this is one project I'm really proud of, since my syntactic and formatting practices look very similar to professional LLM-generated code.

## Features

- Create and remove directories and files
- Navigate with relative and absolute paths
- List directory contents, show the current path
- Read and edit file contents
- Search for directories (alphabetical sort, then binary search)
- Built-in `help` command

| Command | Description |
|---|---|
| `cd <path>` | Change the current working directory |
| `mkdir <path>` | Create a new directory |
| `rmdir <path>` | Remove a directory |
| `ls <path>` | List directories and files |
| `touch <path>` | Create a new file |
| `rm <path>` | Remove a file |
| `cat <path>` | Display the contents of a file |
| `gedit <path>` | Edit the contents of a file (type the new content on the next line) |
| `pwd` | Display the current working directory |
| `help` | Display available commands |
| `exit` | Exit the simulator |

## Architecture

```mermaid
flowchart TD
    U[User input] --> L["command loop in main()"]
    L -->|split command and path| T["tokenize(): Path linked list"]
    T --> C{command}
    C --> A["cd / mkdir / rmdir / ls"]
    C --> B["touch / rm / cat / gedit"]
    A --> R["Directory tree (parent pointer + subdirectories[50] + files[50])"]
    B --> R
    A -.->|find a directory| S["sortDirectory() + binarySearch()"]
    R --> O[printed result]
```

`main()` reads a line, splits it into a command and a path, and `tokenize()` turns the path into a linked list of names. Each command walks the in-memory `Directory` tree. Directories are kept sorted (bubble sort) so a binary search can find them.

## Tech stack

| Part | Choice |
|---|---|
| Language | C (`stdio.h`, `stdlib.h`, `string.h`) |
| Data structures | `Directory`, `File` and `Path` structs; linked list; tree |
| Build | `gcc` 14 (Debian trixie) inside Docker |
| Runtime image | `debian:trixie-slim`, non-root user, about 118 MB |
| CI | GitHub Actions: build + smoke test on push, pull request and monthly |

## Quickstart (Docker)

```bash
git clone https://github.com/saranshnaik/sem2-it-project.git && cd sem2-it-project
docker build -t fss .
docker run -it --rm fss
```

Type `help` for the commands and `exit` to leave. No environment variables, keys or data files are needed, and nothing is saved when the program ends.

Smoke test (builds the image, runs a short session, checks the container is not root):

```bash
sh scripts/smoke-test.sh
```

## Local development (without Docker)

Needs a C compiler (`gcc` or `clang`) and a terminal that understands ANSI colour codes.

```bash
gcc -O2 -o filesystem DSProj.c
./filesystem
```

(On Windows: `gcc -O2 -o filesystem.exe DSProj.c`, then `filesystem.exe`.) The source file is `DSProj.c`; earlier instructions that said `main.c` were wrong.

## Project structure

```text
DSProj.c                       the whole program
Dockerfile                     multi-stage build, non-root runtime
scripts/smoke-test.sh          build + run a session + assertions
.github/workflows/docker.yml   CI
```

## Results / metrics

N/A: no evaluation.

## Limitations & roadmap

- The file system is simulated in memory only; nothing is written to disk and everything is lost on `exit`.
- Fixed limits: 50 subdirectories and 50 files per directory, names up to 50 characters, file content up to 1000 characters, input lines up to 100 characters.
- Closing the input stream (Ctrl+D / end of file) makes the program loop forever; leave with `exit`.
- Roadmap: input length checks, save/load the tree to a file, `mv` and `cp`, tests for the path parser.

## References

- Course CS102 assignment (C programming, pointers, dynamic memory, linked lists, trees, sorting and searching).
- Author: Saransh.

## License

No license granted; all rights reserved.
