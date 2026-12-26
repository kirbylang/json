# kirby-json

An example JSON parser written in [Kirby](https://github.com/kirbylang/kirbylang).

## Setup

1. Install the Kirby CLI [krb](https://kirbylang.github.io/kirbylang/cli.html#installation)

## Examples

```shell
krb example types
krb example file example.json
cat example.json | krb example stdin
```

## API

### Values

```kirby
enum JsonValue {
    String(string),
    Number(f64),
    Bool(bool),
    Array(JsonArray),
    Object([(string, JsonValue)]),
    Null
}

struct JsonArray {
    values: [JsonValue];
}
```

#### Constructing Values

You can construct `JsonValue` using:

- `json::null`
- `json::str(string)`
- `json::number(f64)`
- `json::boolean(bool)`
- `json::array[T: ToJson]([T])`

Kirby primitive values (`string`, `f64`, `bool`, `[T: ToJson]`) can be converted to `JsonValue` using `.to_json()`:

```kirby
@assert(123f64.to_json() == json::number(123), "these are the same");
@assert("Hello World".to_json() == json::string("Hello World"), "these are the same");
@assert(true.to_json() == json::boolean(true), "these are the same");
@assert(false.to_json() == json::boolean(false), "these are the same");
```

Lists can be converted as well:

```kirby
let numbers: [f64] = [1, 2, 3, 4];

@assert(
    numbers.to_json() == json::array(numbers),
    ""
);
```

### Parsing A String

```kirby
fun main(): unit {
    let value = json::load_from_string(stdin);

    @println(value);
}
```

The `json::try_load_from_string` function returns `Result[json::JsonValue, json::JsonError]`.

```kirby
fun main(): unit {
    match (json::try_load_from_string(stdin)) {
        Result::Ok(value) => @println(value),
        Result::Err(err) => @eprintln($"Error! {err}"),
    }
}
```

### Loading A File

```kirby
fun main(): unit {
    match (@argv(1)) {
        Option::Some(path) => {
            let value = json::try_load_from_file(path);

            @println(value);
        },
        Option::None => {
            let cmd = @argv(0).unwrap();

            @eprintln($"Usage: {cmd} <path>");
            @exit(2);
        }
    }
}
```

The `json::try_load_from_file` function returns `Result[json::JsonValue, json::JsonError]`.

```kirby
fun main(): unit {
    match (@argv(1)) {
        Option::Some(path) => match (json::try_load_from_file(path)) {
            Result::Ok(value) => @println(value),
            Result::Err(err) => {
                @eprintln($"Error! {err}");
                @exit(1);
            },
        },
        Option::None => {
            let cmd = @argv(0).unwrap();

            @eprintln($"Usage: {cmd} <path>");
            @exit(2);
        }
    }
}
```

### Errors

```kirby
enum JsonError {
    LexError(json::LexError),
    ParseError(json::ParseError),
    JsonValueError(json::JsonValueError),
    LoadFromFileError(string),
}
```

#### Lexing Errors

```kirby
enum LexError {
    InvalidCharacter {
        char: string,
        index: i64,
    },
    UnexpectedEndOfInputReadingKeyword(string),
    UnexpectedCharacterReadingKeyword {
        char: string,
        keyword: string,
    },
    UnterminatedString,
    UnescapedControlCharacter {
        index: i64
    },
    UnsupportedEscapeCharacter {
        char: string,
        index: i64
    },
    InvalidEscapeCharacter {
        char: string,
        index: i64
    },
    InvalidNumber {
        reason: string
    }
}
```

#### Parsing Errors

```kirby
enum ParseError {
    UnexpectedToken {
        actual: Token,
        expected: Option[Token],
    },
    ObjectExpectedStringKeyButGot(Token),
}
```

#### Value Errors

```kirby
enum JsonValueError {
    ExpectedType {
        expected: string,
        actual: string,
    },
    UndefinedObjectKey(string),
    OutOfBounds(i64),
}
```

## example.json

The JSON found in [example.json](./example.json) was taken from https://json.org/example.html
