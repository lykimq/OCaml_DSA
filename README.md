# OCaml DSA

Data structures and algorithms written in OCaml, plus a few small programs (hashing, TCP, command line) built on top of them. The repository is for people learning OCaml who want short, readable reference code with tests. Each folder is an independent project.

## Projects

Each folder has its own `dune-project`. Table 1 lists what each folder holds and the name to give to `dune exec`.

**Table 1: Projects in this repository.**

| Folder | What it contains | Executable |
| :--- | :--- | :--- |
| ocaml_searchs | Linear, binary, jump, exponential, interpolation and Fibonacci search | `ocaml_searchs` |
| ocaml_sorts | Bubble, insertion, quick, merge, heap and Tim sort, with benchmarks | `ocaml_sorts` |
| ocaml_trees | AVL, red-black, Patricia, binary and trie trees | `ocaml_trees` |
| ocaml_graphs | Undirected graph (DFS, BFS) and weighted graph (Dijkstra, Kruskal) | `ocaml_graphs` |
| file_system | In-memory file system with two balancing strategies (simple and AVL), and string conversion helpers | `file_system` |
| ocaml_digestif_hash | Examples that use the digestif library: BLAKE2b ids, RIPEMD160 blockchain, SHA256 file integrity and password storage, SHA3-256 signatures | `main` |
| ocaml_tcp_client_server | TCP client and server on Lwt, with message types, hashing and signatures, and command line programs | `tcp_server` and `tcp_client` |
| ocaml_gc_tcp_server_client | A second TCP client and server, unfinished: library code exists, `bin/main.ml` is a placeholder | `ocaml_gc_tcp_server_client` |
| ocaml_cli_examples | Command line programs written twice, with Cmdliner and with the standard Arg module | `ocaml_cli_examples` and `arg_cli` |

## Build and test

You need OCaml, the dune build tool and opam, the OCaml package manager. Run these commands from inside a project folder, for example `ocaml_searchs`. The name after `dune exec` is in Table 1.

```bash
cd ocaml_searchs
dune build
dune test
dune exec ocaml_searchs
```

Projects use opam packages such as alcotest, qcheck, lwt and cmdliner; the `libraries` lines in the `dune` files of each folder name them. Three projects use the library of a sibling folder: `file_system` uses `ocaml_trees`, and both TCP projects use `ocaml_digestif_hash`. Building `ocaml_tcp_client_server` on its own failed here with "Library ocaml_digestif_hash not found", so that library has to be installed first.

## Folder layout

Most projects follow the same layout:

```text
<project>/
  lib/     library code, mostly with a .mli interface file for each module
  bin/     small executable that uses the library
  test/    tests
  bench/   benchmarks (only ocaml_searchs and ocaml_sorts)
```

## License

MIT. See [LICENSE](LICENSE).

## Contact

Questions and feedback: [lykimq@gmail.com](mailto:lykimq@gmail.com).
