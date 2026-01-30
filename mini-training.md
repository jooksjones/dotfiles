# Mini.ai & Mini.surround Training

Practice each exercise by placing your cursor on the indicated target
and executing the keymap. Answers are in the comments below each block.


---

## Part 1: mini.ai — Text Objects

### 1.1 Inside / Around Quotes

Change the text inside the quotes:

```
local greeting = "hello world"
local path = '/home/jmap/.config/nvim'
local cmd = `echo "done"`
```

Try: `ci"`, `ci'`, `ci``
Then: `ca"` (deletes the quotes too)


### 1.2 Inside / Around Brackets

Delete the arguments inside the parentheses:

```go
fmt.Println("hello", "world", 42)
result := calculate(a + b, c * d)
items := []string{"one", "two", "three"}
config := map[string]int{"port": 8080}
```

Try: `ci)`, `ci}`, `ci]`
Then: `da)` to delete the parens and contents


### 1.3 Function call — `f`

Select the entire function call including the name:

```go
result := strings.TrimSpace(getUserInput(name))
value := strconv.Atoi(os.Getenv("PORT"))
```

Place cursor anywhere inside. Try:
- `vif` — select inside function call (just args)
- `vaf` — select around function call (name + parens + args)
- `daf` — delete the whole function call
- `cif` — change just the arguments


### 1.4 Argument — `a`

Change individual arguments without touching the others:

```go
func connect(host string, port int, timeout time.Duration) error {
    return dial(host, fmt.Sprintf("%d", port), timeout)
}
```

Place cursor on `port` in the dial() call. Try:
- `cia` — change inside argument (just `fmt.Sprintf("%d", port)`)
- `daa` — delete around argument (removes comma+space too)
- `via` — visually select one argument


### 1.5 Tag — `t`

Works great in HTML/JSX:

```html
<div class="container">
  <p>This is some text to practice with</p>
  <span id="highlight">important content</span>
</div>
```

Place cursor on "This is some text". Try:
- `cit` — change inside tag (the text content)
- `dat` — delete the entire <p>...</p>
- `vat` — visually select tag including the <p> and </p>


### 1.6 Block — `b` (any bracket type)

Don't remember which bracket? `b` matches the nearest one:

```go
if (x > 0) {
    items[index] = getValue(data)
}
```

Try `cib` on different positions — it finds the closest bracket pair.


### 1.7 Quote — `q` (any quote type)

Like `b` but for quotes — matches the nearest `"`, `'`, or `` ` ``:

```go
msg := fmt.Sprintf("user '%s' said: `%s`", name, quote)
```

Try `ciq` with cursor on different quoted strings.


### 1.8 User prompt — `?`

`ci?` and `ca?` will ask you to type the surrounding characters.
Useful for unusual delimiters:

```
***bold text***
___underlined___
|||table cell|||
```

Try: `ci?` then type `*` — changes text inside `***`


---

## Part 2: mini.surround

### 2.1 Add surrounding — `sa`

`sa{motion}{char}` adds surrounding characters.

Practice on these bare words and expressions:

```
hello
world
some words here
x + y
```

Try:
- `saiw"` — surround word with "
- `saiW)` — surround WORD with ()
- `sa2aw'` — surround 2 words with '
- `saip}` — surround paragraph with {}

Visual mode works too:
- `viw` then `sa"` — select word, then surround


### 2.2 Delete surrounding — `sd`

`sd{char}` deletes the nearest matching surround.

Remove the surroundings from these:

```go
result := fmt.Sprintf("hello")
items := []string{"one"}
value := (((nested)))
name := "jmap"
path := '/home/jmap'
```

Try:
- `sd"` — delete surrounding quotes: "hello" -> hello
- `sd)` — delete surrounding parens
- `sd}` — delete surrounding braces
- Repeat `sd)` three times on (((nested)))


### 2.3 Replace surrounding — `sr`

`sr{old}{new}` swaps one surround for another.

Change the surroundings:

```go
config := map[string]string{"key": "value"}
call("argument")
html := '<div>content</div>'
arr := [1, 2, 3]
```

Try:
- `sr"'` — replace " with '
- `sr)'` — replace () with ''
- `sr}]` — replace {} with []
- `sr'>` — replace '' with <>


### 2.4 Find surrounding — `sf` / `sF`

`sf{char}` jumps to the next surrounding character.
`sF{char}` jumps to the previous one.

```go
func outer(a, b string) (string, error) {
    if len(a) > 0 {
        return fmt.Sprintf("result: %s", process(a, b)), nil
    }
    return "", fmt.Errorf("empty input")
}
```

Try: `sf)` to jump forward through each `)`, `sF(` to jump back.


### 2.5 Highlight surrounding — `sh`

`sh{char}` briefly highlights the matching surround pair.
Useful to visually confirm what would be affected.

```go
result := process(getData(config["key"]))
```

Try: `sh)`, `sh]`, then `sd` or `sr` once you've confirmed.


---

## Part 3: Combining mini.ai + mini.surround

These are the real power moves. Practice the combos:

```go
func handleRequest(w http.ResponseWriter, r *http.Request) {
    name := r.URL.Query().Get("username")
    if name == "" {
        name = "anonymous"
    }
    response := fmt.Sprintf("Hello, %s! Welcome to the server.", name)
    w.Write([]byte(response))
}
```

### Combo exercises:

1. Change "username" to "user" ............ cursor on username, `ci"`
2. Surround name with fmt.Sprintf() ...... cursor on name, `saiw)`  then type the function name before
3. Delete the quotes around "anonymous" .. cursor inside, `sd"`
4. Change Sprintf args but keep name ..... cursor on format string, `ci"`
5. Swap "" for `` on the empty string .... cursor on "", `sr"``
6. Select entire Sprintf call ............ cursor inside, `vaf`
7. Delete []byte(...) wrapping ........... cursor inside, `sd)` then manually fix

### Real-world workflow:

```go
// Task: Refactor this line
data := processInput(sanitize(rawData), getConfig("production"))

// Step 1: Change "production" to "staging"  ->  ci"
// Step 2: Wrap rawData in validate()        ->  saiw) then i validate
// Step 3: Delete sanitize() wrapper         ->  cursor in sanitize, dsf (delete surrounding function — use sd) then fix)
// Step 4: Select all args of processInput   ->  cursor inside, vif
```


---

## Cheat Sheet

### mini.ai text objects

| Key | Description              | Example target        |
|-----|--------------------------|-----------------------|
| `)`  | Parentheses             | `(content)`           |
| `]`  | Square brackets         | `[content]`           |
| `}`  | Curly braces            | `{content}`           |
| `>`  | Angle brackets          | `<content>`           |
| `"`  | Double quotes           | `"content"`           |
| `'`  | Single quotes           | `'content'`           |
| `` ` ``  | Backticks           | `` `content` ``       |
| `f`  | Function call           | `func(args)`          |
| `a`  | Argument                | single arg in a list  |
| `t`  | Tag                     | `<div>content</div>`  |
| `b`  | Any bracket (nearest)   | auto-detect           |
| `q`  | Any quote (nearest)     | auto-detect           |
| `?`  | User-prompted           | you type the char     |

Prefix with `i` for inside, `a` for around.
Use after operator: `d`, `c`, `y`, or `v` for visual.

### mini.surround

| Key  | Action                    | Usage example          |
|------|---------------------------|------------------------|
| `sa` | Add surrounding           | `saiw"` -> surround word with " |
| `sd` | Delete surrounding        | `sd"` -> remove quotes |
| `sr` | Replace surrounding       | `sr"'` -> " to '      |
| `sf` | Find surrounding (right)  | `sf)` -> jump to next )|
| `sF` | Find surrounding (left)   | `sF(` -> jump to prev (|
| `sh` | Highlight surrounding     | `sh"` -> flash the quotes |
| `sn` | Update search range       | changes how far to look |
