# json

Read and write JSON in Train.

```
train add json
```

## Reading

`json.parse` returns a `Doc`. Values in it are named by a node number; -1
means "no such value", and every reader accepts it and returns an empty
result, so a chain of lookups needs one check at the end.

```train
board json;

depart {
    let d = json.parse(String.from("{{\"user\": {{\"name\": \"Ada\", \"tags\": [\"a\", \"b\"]}}}}"));
    if !d.ok {
        say("bad JSON at byte {d.error_at}: {d.error}");
        return;
    }
    say(d.text(String.from("user.name")));          // Ada
    say(d.text(String.from("user.tags.1")));        // b

    let mut tag = d.first_child(d.find(String.from("user.tags")));
    while tag >= 0 {
        say(d.as_string(tag));
        tag = d.next_sibling(tag);
    }
}
```

| Method | Result |
|---|---|
| `root()` | the top value |
| `find(path)` | the value at a path such as `data.items.0.name`, or -1 |
| `text(path)`, `int(path)`, `flag(path)`, `has(path)` | a value at a path |
| `get(node, key)`, `at(node, i)` | a member of an object, an element of an array |
| `first_child(node)`, `next_sibling(child)`, `len(node)`, `key(member)` | walking |
| `as_string`, `as_int`, `as_float`, `as_bool`, `number_text` | the value of a node |
| `is_null`, `is_bool`, `is_number`, `is_int`, `is_string`, `is_array`, `is_object` | the kind of a node |
| `write(node)` | the node as compact JSON text |

The parser is strict (RFC 8259): no comments, no trailing commas, no leading
zeros, and strings must be UTF-8. Nesting deeper than 200 levels is refused.
Numbers keep their text, so `number_text` gives back exactly what was written;
`is_int` checks for a lexically integral value in the `i64` range.
For fractions or exponents `as_int` truncates the approximate float
conversion toward zero when inside its documented conservative range; use
`is_int` when exact integers are required.

## Writing

```train
let body = json.object()
    .set_string(String.from("content"), String.from("hello"))
    .set_int(String.from("count"), 3)
    .set_raw(String.from("ids"), json.array().add_int(1).add_int(2).end())
    .end();
// {"content":"hello","count":3,"ids":[1,2]}
```

`set_raw` and `add_raw` take text that is already JSON. `json.quote(s)` gives a
string literal with the escapes JSON needs.

The upstream 0.1.0 documented Train 2.1.0 support. This 0.1.1 candidate is verified with released Train 2.5.13.

## Bounded parsing (0.1.1)

The original `parse` and `parse_bytes` remain compatible: no default input
byte or node cap, maximum depth 200, and duplicate object members are retained
in the tree while `get` resolves the last member.

For untrusted inputs use the new bounded APIs:
```train
board json;
depart {
    let d = json.parse_bounded(String.from("{{\"name\":\"Ada\"}}"),
                              4096, 100, 16, true, 10000);
    assert(d.ok);
    say(d.text(String.from("name")));
}
```

`parse_bounded(String, max_bytes, max_nodes, max_nesting, reject_duplicates,
duplicate_work)` and its `parse_bytes_bounded(Vec<u8>, ...)` counterpart return
the same `Doc`. All numeric limits are unsigned 64-bit and inclusive. Each
scalar or container is one node (keys are not separate nodes); the root
container is nesting level 1, and maximum nesting is always additionally
limited to 200. Input bytes count the whole supplied UTF-8 text. With
`reject_duplicates=true`, equal decoded member names in the same object
(including escaped spellings and empty keys) cause an error, and each
candidate sibling or compared decoded byte consumes one unit from the
document-wide `duplicate_work` limit. Budget exhaustion also fails parsing.
With `reject_duplicates=false`, this final budget is ignored.

The bounded parser rejects oversized text before parsing (and before the
String-to-byte-vector conversion), limits tree allocations through node and
source byte caps, and bounds duplicate scanning rather than letting
adversarial wide objects cause unbounded quadratic work. These are explicit
logical resource caps, not physical process-memory or elapsed-time guarantees.
Choose application-appropriate limits. On any error `ok=false` and root lookup
returns -1; inspect `error` and `error_at`.

The exact original upstream artifact was published by the Depot account
`trainlang` under the MIT license: json 0.1.0 archive SHA-256
`3a9a12624949f13966b536a90f6be4cb8b62eda04c65f0737b66da0bcdf2587b`.
This candidate preserves the source/API and license, adds bounded parsing and
opt-in strict duplicate rejection, and does not claim a speedup. Verified on
released Train 2.5.13 native and Clang. The existing documented approximate
float conversion is unchanged. Other-platform tests remain pending.
