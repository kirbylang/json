# kirby-json

An example JSON parser written in [Kirby](https://github.com/kirbylang/kirbylang).

## Setup

1. Install the Kirby CLI [krb](https://kirbylang.github.io/kirbylang/cli.html#installation)

## Running

```shell
krb run -- example.json
krb run bin/main.krb example.json
cat example.json | krb run
```

## Examples

```shell
krb example json-types
krb example krb-project-config
cat example.json | krb example stdin
```

## Working with values

`JsonValue` methods read and change a parsed document.

```kirby
let user = load_json_from_string("{\"name\": \"Ana\", \"tags\": []}");

user.object_set("age", json::JsonValue::Number(31));
user.object_get("tags").array_push(json::JsonValue::String("admin"));

@println(user); // {"name": "Ana", "tags": ["admin"], "age": 31}
```

| Kind   | Methods                                                                                                                                                                               |
| ------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Array  | `array_len`, `array_is_empty`, `array_get`, `array_set`, `array_push`, `array_extend`, `array_pop`, `array_insert`, `array_remove`, `array_clear`, `array_contains`, `array_index_of` |
| Object | `object_len`, `object_is_empty`, `object_has`, `object_get`, `object_set`, `object_remove`, `object_keys`, `object_values`, `object_clear`                                            |
| Any    | `copy`, and `is_*` / `get_*` for each kind                                                                                                                                            |

A method used on the wrong kind of value, a missing key, an index out of
range and `array_pop` on an empty array all stop the program. Use
`object_has` to check for a key first.

## example.json

The JSON found in [example.json](./example.json) was taken from https://json.org/example.html
