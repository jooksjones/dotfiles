---
title: "Project Documentation"
subtitle: "Architecture & Design Notes"
author:
  - JMAP
date: \today
toc: true
---

# Introduction

This is a sample document to test the **JMAP pandoc template**. Press `<leader>mp` inside Neovim to convert this to a beautifully formatted PDF.

## Features

- Custom title page with your ASCII art
- Purple-themed section headers
- Syntax-highlighted code blocks
- Table of contents
- Page headers and footers

## Code Example

```go
package main

import "fmt"

func main() {
    greeting := "Hello from JMAP"
    fmt.Println(greeting)
}
```

## A Table

| Tool       | Purpose           | Status |
|------------|-------------------|--------|
| Neovim     | Editor            | Active |
| Pandoc     | PDF generation    | Active |
| Lazy.nvim  | Plugin manager    | Active |

## Next Steps

1. Customize the template colors to match your theme
2. Add a logo image to the frontpage with `logo: path/to/image.png`
3. Write amazing docs
