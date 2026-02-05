# Common Subexpression Elimination (CSE)

## Goal
I wanted to see if `solc` really removes duplicate pure expressions when the
optimizer is enabled.

I used the same `KECCAK256` call twice inside inline assembly and then checked
the runtime bytecode with and without optimization. 

**The result is verified by
disassembling the bytecode and counting how many KECCAK256 opcodes are
actually emitted.**


## Compile with optimizer enabled

```bash
solc --bin-runtime --optimize CSETest.sol | tail -1 |  cast disassemble | grep KECCAK256
```


## Compile with optimizer disabled

```bash
solc --bin-runtime CSETest.sol | tail -1 | cast disassemble | grep KECCAK256
```