# FnBash - A functional shell programming language

![Version](https://img.shields.io/badge/version-0.4.0-blue)
![Language](https://img.shields.io/badge/written%20in-Ruby-red)
![Platform](https://img.shields.io/badge/platform-Linux-orange)

FnBash is a lightweight, general-purpose shell programming language designed for Linux automation, system utilities, and scripting.

FnBash combines shell command execution with modern programming syntax.

## Abilities

- Shell command execution
- Process termination
- Variables and constants in expressions
- Integer and floating-point arithmetic
- String concatenation
- Boolean logic
- Keyboard input
- User-defined functions
- Function arguments and return values
- Local variables
- Recursive functions
- Conditional statements
- While and for loops
- Break and continue
- Standard output and error output
- Library imports
- Built-in package manager
- Custom exit codes

## Installation

### Requirements

- Linux
- Ruby
- Bash
- Git

```bash
git clone https://github.com/samwise1776/FnBash.git
cd FnBash
bash install.sh
```

## Usage

```bash
fnbash main.fnb
```

Check the installed version:

```bash
fnbash --version
```

Display help:

```bash
fnbash --help
```

## Syntax

### Hello World

```fnbash
println("Hello, world!")
```

### Comments

```fnbash
-- This is a comment
```

### Variables

```fnbash
var name = "FnBash"
var number = 100
var decimal = 3.14
var running = true
var empty = null

println(name)
println(number)
```

### Arithmetic

```fnbash
var x = 100

x += 20
x -= 10
x *= 2
x /= 5
x %= 10

println(x)
println((10 + 20) * 2)
```

### Operators

| Operator | Description |
|---|---|
| `+` | Addition or string concatenation |
| `-` | Subtraction |
| `*` | Multiplication |
| `/` | Division |
| `%` | Modulo |
| `=` | Assignment |
| `+=` | Addition assignment |
| `-=` | Subtraction assignment |
| `*=` | Multiplication assignment |
| `/=` | Division assignment |
| `%=` | Modulo assignment |
| `==` | Equal |
| `!=` | Not equal |
| `>` | Greater than |
| `<` | Less than |
| `>=` | Greater than or equal |
| `<=` | Less than or equal |
| `&&` | Logical AND |
| `\|\|` | Logical OR |
| `!` | Logical NOT |

### Keyboard Input

```fnbash
print("Enter your name: ")
var name = getline()

println("Hello, " + name)
```

Input can also be used directly inside expressions.

```fnbash
println("Hello, " + getline())
```

Or use a built-in prompt:

```fnbash
var name = input("Name: ")
println("Hello, " + name)
```

### Functions

```fnbash
fn add(a, b) {
    return a + b
}

println(add(10, 20))
```

### Local Variables

```fnbash
fn calculate(a, b) {
    var result = a * b
    return result
}

println(calculate(5, 10))
```

### Recursion

```fnbash
fn factorial(n) {
    if n <= 1 {
        return 1
    }

    return n * factorial(n - 1)
}

println(factorial(5))
```

Output:

```text
120
```

### Conditions

```fnbash
var score = 80

if score >= 100 {
    println("Perfect!")
} else if score >= 50 {
    println("Passed!")
} else {
    println("Try again!")
}
```

### While Loops

```fnbash
var i = 0

while i < 10 {
    println(i)
    i += 1
}
```

### For Loops

```fnbash
for i in range(1, 10) {
    println(i)
}
```

The `range()` function includes both endpoints.

### Break and Continue

```fnbash
for i in range(1, 100) {
    if i == 5 {
        continue
    }

    if i == 10 {
        break
    }

    println(i)
}
```

### Shell Commands

```fnbash
exec("ls -la")
exec("uname -a")
exec("free -h")
```

Capture command output:

```fnbash
var kernel = capture("uname -r")

println("Kernel: " + kernel)
```

### Process Management

The `kill()` function terminates a process using its PID.

```fnbash
-- Replace 1234 with the intended process ID
-- kill(1234)
```

### Output Flushing

```fnbash
print("Loading...")
$stdout.flush()

sleep(2)

println("Done!")
```

Error output:

```fnbash
warn("An error occurred!")
$stderr.flush()
```

## Built-in Functions

| Function | Description |
|---|---|
| `print(value)` | Print without a newline |
| `println(value)` | Print with a newline |
| `getline()` | Read keyboard input |
| `input(prompt)` | Display a prompt and read input |
| `warn(value)` | Print to stderr |
| `exec(command)` | Execute a shell command |
| `capture(command)` | Capture shell command output |
| `kill(pid)` | Terminate a process |
| `int(value)` | Convert to integer |
| `float(value)` | Convert to floating-point |
| `str(value)` | Convert to string |
| `len(value)` | Get length |
| `upper(value)` | Convert to uppercase |
| `lower(value)` | Convert to lowercase |
| `abs(value)` | Get absolute value |
| `round(value)` | Round a number |
| `random(min, max)` | Generate a random integer |
| `range(start, end)` | Create an inclusive range |
| `env(name)` | Read an environment variable |
| `cwd()` | Get the current working directory |
| `typeof(value)` | Get the type of a value |
| `sleep(seconds)` | Pause execution |
| `exit(code)` | Exit with a status code |

## FnBash Package Manager

FnBash includes its own package manager, `fnbashpkg`.

### Install Local Dependencies

Create a `FnBashF.txt` file containing HTTPS library URLs, one per line.

```bash
fnbashpkg --install .
```

### Install Remote Libraries

```bash
fnbashpkg --install URL
```

The remote location must contain a `FnBashCmd.txt` manifest.

### List Libraries

```bash
fnbashpkg --list
```

### Remove Libraries

```bash
fnbashpkg --remove math
```

### Import Libraries

```fnbash
import("math")
```

Libraries are stored in:

```text
~/.local/share/fnbash/libs/
```

## Project Structure

```text
FnBash/
├── src/
│   ├── fnbash.rb
│   └── lib/
│       └── pkg.rb
├── examples/
├── install.sh
├── uninstall.sh
├── requirements.txt
└── README.md
```

## Uninstallation

```bash
bash uninstall.sh
```

## Development Roadmap

- [x] Shell execution
- [x] Variables
- [x] Arithmetic
- [x] Keyboard input
- [x] Package manager
- [x] Library imports
- [x] Functions
- [x] Recursion
- [x] Conditions
- [x] Loops
- [x] Boolean logic
- [ ] Arrays
- [ ] Dictionaries
- [ ] Classes
- [ ] Native file operations
- [ ] Interactive REPL
- [ ] Compiler

## Current Limitations

- Blocks must be written across multiple lines.
- Functions must be defined before they are called.
- Arrays, dictionaries, and classes are not yet supported.
- FnBash is currently interpreted rather than compiled.

## Security

FnBash executes shell commands with the permissions of the current user. Only run trusted scripts and import trusted libraries.

## Author

Developed by [samwise1776](https://github.com/samwise1776).

## Status

FnBash v0.4.0 is under active development.