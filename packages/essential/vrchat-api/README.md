# vrchat-api

A client for the VRChat web API in Train: log in with two-factor codes, read
friends, worlds, instances, avatars and groups, moderate a group, answer
notifications, and follow live events.

```
train add vrchat-api
```

> [!WARNING]
> VRChat does not support this API officially and may change it without notice.
> Accounts that abuse it can be limited or banned. Stay within VRChat's
> [Terms of Service](https://hello.vrchat.com/legal) and
> [Creator Guidelines](https://hello.vrchat.com/creator-guidelines), make few
> requests, and keep the answers you already have. This package is not made or
> endorsed by VRChat.

## First program

```train
board env;
board vrchat_api;

fn setting(name: str) -> String { env.get_or(String.from(name), String.new()) }

depart {
    // VRChat wants to know who calls: the name and version of your program and
    // how to reach you. Put your own contact here; this one is refused.
    let made = vrchat_api.client(String.from("my-app"), String.from("1.0.0"), String.from("you@example.com"));
    match made {
        Result.Err(why) => say(why),
        Result.Ok(client) => {
            let mut c = client;
            let mut step = c.login(setting("VRCHAT_USERNAME"), setting("VRCHAT_PASSWORD"));
            match step {
                vrchat_api.Login.NeedsAppCode => { step = c.verify_app_code(setting("VRCHAT_CODE")); },
                vrchat_api.Login.NeedsEmailCode => { step = c.verify_email_code(setting("VRCHAT_CODE")); },
                _ => {},
            }
            match step {
                vrchat_api.Login.Done(me) => say("Hello, {me.name}!"),
                vrchat_api.Login.Failed(r) => { say("not logged in: {r.error}"); return; },
                _ => { say("put the code into VRCHAT_CODE"); return; },
            }
            let friends = c.friends(false, 0, 50);
            if !friends.ok { say(friends.error); return; }
            for f in friends.users() { say("{f.name}: {f.status}"); }
        },
    }
}
```

A longer program that saves its session and follows events is in
[`examples/vrchat-api`](https://github.com/cachenetworks/Train/tree/main/packages/essential/examples/vrchat-api).

It needs the `curl` program, and for live events `openssl`, or PowerShell on
Windows.

## Logging in

`login(username, password)` and every step after it give a `Login`:

| `Login` | What to do |
|---|---|
| `Done(user)` | Logged in. Save `session()` |
| `NeedsAppCode` | `verify_app_code(code)` with the six digits from the authenticator app, or `verify_recovery_code(code)` |
| `NeedsEmailCode` | `verify_email_code(code)` with the six digits from the e-mail |
| `NeedsRecoveryCode` | `verify_recovery_code(code)` |
| `Failed(reply)` | `reply.error` says why, `reply.status` is 401 for a wrong password and 429 when there were too many logins |

**Log in once, not at every start.** VRChat limits logins and sessions. Save
`session()` and give it to `restore` the next time:

```train
if c.restore(saved) {
    match c.check_session() {
        vrchat_api.Login.Done(me) => say("still logged in as {me.name}"),
        vrchat_api.Login.Failed(r) => {
            if r.status == 401 { say("the session has ended: log in again"); } else { say(r.error); }
        },
        _ => say("the login was not finished: give the code"),
    }
}
```

| Method | |
|---|---|
| `session()` | The `auth` and `twoFactorAuth` cookies as text. Empty when there are none |
| `restore(text)` | Take them up again. `false` when the text is not a session |
| `check_session()` | Ask VRChat whether the session is good; gives a `Login` |
| `logout()` | End the session. `session()` then holds only the cookie that lets this computer log in without a second factor |
| `my_id()` | The id of the logged-in user, or an empty string |

> [!IMPORTANT]
> Whoever has the text of `session()` is logged in as you. Keep it like a
> password: readable only for yourself (`chmod 600`), never in a repository.

The package itself never stores or prints the password or the session. They
are not in error messages and not on the command line of the programs it
starts.

## Replies

Every call gives a `Reply`. Nothing stops the program when a call fails:

| Member | |
|---|---|
| `ok` | VRChat answered with success, and the answer has the right form |
| `status` | The HTTP status; 0 when there was no answer or the arguments were wrong. 401: log in again. 429: too many requests |
| `error` | Why it failed, in VRChat's words when it gave some |
| `retry_after` | With 429, in how many seconds to try again |
| `data` | The whole answer as a `json.Doc` |
| `text(path)`, `int(path)`, `flag(path)`, `strings(path)` | One value, as in `text("world.name")` |
| `count()` | The length of the list in the answer |

Readers turn the answer into structs. Fields that VRChat left out are empty, 0
or false.

| One | A list | Fields |
|---|---|---|
| `user()` | `users()` | `id` `name` `status` `status_text` `bio` `pronouns` `state` `location` `platform` `is_friend` `last_login` `image` `tags` |
| `world()` | `worlds()` | `id` `name` `description` `author_id` `author_name` `capacity` `occupants` `favorites` `visits` `release_status` `image` `tags` |
| | `open_instances()` | `location` `users`, after `world(id)` |
| `instance()` | `instances()` | `location` `world_id` `world_name` `kind` `region` `owner_id` `users` `capacity` `full` `short_name` |
| `avatar()` | `avatars()` | `id` `name` `description` `author_id` `author_name` `release_status` `image` `tags` |
| `group()` | `groups()` | `id` `name` `code` `description` `owner_id` `members` `members_online` `join_state` `membership` |
| `member()` | `members()` | `user_id` `name` `group_id` `role_ids` `status` `joined_at` `banned_at` |
| | `roles()` | `id` `name` `description` `permissions` |
| | `audit_entries()` | `id` `created_at` `event` `actor_id` `actor_name` `target_id` `description` |
| `post()` | `posts()` | `id` `title` `text` `author_id` `visibility` `created_at` |
| `notification()` | `notifications()` | `id` `kind` `sender_id` `sender_name` `title` `message` `seen` `created_at` `location` `details` |
| `favorite()` | `favorites()` | `id` `target_id` `kind` `groups` |
| | `favorite_groups()` | `name` `title` `kind` `owner_id` `visibility` |
| | `moderations()` | `kind` `target_id` `target_name` `created_at` |
| `file()` | `files()` | `id` `name` `mime` `version` `tags` |

For answers of `call`, the same readers take a place in a document:
`read_user(doc, node)`, `read_world`, `read_instance`, `read_avatar`,
`read_group`, `read_member`, `read_role`, `read_audit_entry`, `read_post`,
`read_notification`, `read_favorite`, `read_favorite_group`, `read_moderation`
and `read_file`.

## Calls

Lists take `offset` and `count`; `count` is at most 100. Ids are checked before
they go into an address, so a wrong one fails without a request.

| Users and friends | |
|---|---|
| `current_user()` | You, with the lists `onlineFriends`, `activeFriends`, `offlineFriends` |
| `user(id)`, `search_users(words, offset, count)` | |
| `profile(id)` | The profile page, which has the `bio` |
| `set_status(status, line)` | `join me`, `active`, `ask me`, `busy` or `offline`, and the text beside it |
| `set_bio(bio)` | |
| `friends(offline, offset, count)`, `all_friends(offline)` | Friends who are online, or with `true` the others |
| `friend_status(id)` | `flag("isFriend")`, `flag("incomingRequest")`, `flag("outgoingRequest")` |
| `request_friend(id)`, `cancel_friend_request(id)`, `unfriend(id)` | |

| Worlds, instances, avatars | |
|---|---|
| `world(id)`, `search_worlds(words, sort, offset, count)` | `sort` is `relevance`, `popularity`, `heat`, `updated`, ... |
| `active_worlds`, `recent_worlds`, `favorite_worlds` | `(offset, count)` |
| `instance(location)`, `close_instance(location)` | |
| `create_instance(new_instance(world_id, kind, region))` | See below |
| `invite_self(location)` | An invite to open in the game |
| `avatar(id)`, `select_avatar(id)` | |
| `my_avatars(offset, count)`, `favorite_avatars(offset, count)` | |

| Groups | |
|---|---|
| `group(id)`, `search_groups(words, offset, count)`, `groups_of(user_id)` | |
| `group_members`, `group_bans`, `group_join_requests`, `group_audit_logs`, `group_posts` | `(group_id, offset, count)` |
| `group_member(group_id, user_id)`, `group_roles(group_id)`, `group_instances(group_id)` | |
| `group_announcement(group_id)`, `announce(group_id, title, text, notify)` | Read with `post()` |
| `create_post(group_id, title, text, public, notify)`, `delete_post(group_id, post_id)` | |
| `answer_join_request(group_id, user_id, accept, block)`, `invite_to_group(group_id, user_id)` | |
| `kick_member`, `ban_member`, `unban_member` | `(group_id, user_id)` |
| `add_role`, `remove_role` | `(group_id, user_id, role_id)` |
| `join_group(group_id)`, `leave_group(group_id)` | |

| Notifications and invites | |
|---|---|
| `notifications(offset, count)` | Friend requests, invites, requests for one |
| `notifications_v2(count)`, `respond(id, kind, data)` | The newer kind, mostly about groups, and its buttons |
| `accept_friend_request(id)`, `hide_notification(id)`, `see_notification(id)` | `id` of the notification |
| `invite(user_id, location)`, `request_invite(user_id)` | |
| `answer_invite(id, slot)` | With your saved message 0 to 11 |

| Favourites, files, moderation | |
|---|---|
| `favorites(kind, offset, count)`, `favorite_groups(offset, count)` | `kind` is `world`, `avatar`, `friend` or `vrcPlusWorld` |
| `add_favorite(kind, id, group)`, `remove_favorite(id)` | `group` is the `name` of a favourite group, such as `worlds1` |
| `files(tag, offset, count)`, `file(id)`, `delete_file(id)` | Your own, by tag such as `gallery` |
| `upload_image(tag, png)` | To your `gallery`, or as `icon`, `emoji` or `sticker`. Needs VRC+ |
| `image(address)` | Fetch a picture whose address came in an answer. Gives `ok`, `error`, `kind`, `data` |
| `moderations()`, `add_moderation(user_id, kind)`, `remove_moderation(user_id, kind)` | `kind` is `block`, `mute`, `hideAvatar`, `muteChat`, ... |
| `inventory(offset, count)`, `prints()`, `delete_print(id)` | VRC+ items; read them from `data` |

| The service | |
|---|---|
| `players_online()` | Players in VRChat now; -1 without an answer |
| `config()` | The settings of the service; works without logging in |
| `health()` | VRChat now answers this with 401 for most callers |

### Everything else

`call(method, path, body)` reaches the rest of the API, `page(path, offset,
count)` one page of any list, and `collect(path, most)` all its pages without
repeats. Check ids with `is_id` and encode other text with the package `url`.

```train
let group = String.from("grp_71a7ff59-112c-4e78-a990-c7cc650776e5");

let events = c.call(String.from("GET"), "/calendar/{group}?n=10", String.new());
say(events.ok);

let members = c.collect("/groups/{group}/members", 1000);
for m in members.members() { say("{m.name} joined {m.joined_at}"); }

let bans = c.page("/groups/{group}/auditLogs?eventTypes=group.user.ban", 0, 50);
for entry in bans.audit_entries() { say("{entry.created_at} {entry.description}"); }
```

## Ids and locations

`is_user_id`, `is_world_id`, `is_avatar_id`, `is_group_id` and
`is_notification_id` check an id, including the ten-character ids of old
accounts and the `wld_` of old worlds. `is_id(id, "file")` checks any other
kind.

`parse_location(text)` takes a location apart:

```train
let l = vrchat_api.parse_location(String.from("wrld_4432ea9b-729c-46e3-8eaf-846aa0a37fdd:12345~hidden(usr_c1644b5b-3ca4-45b4-97c6-a2a0de70d469)~region(eu)"));
say("{l.place} {l.name} {l.kind} {l.region}");      // instance 12345 friends+ eu
```

| Field | |
|---|---|
| `place` | `instance`, `offline`, `private`, `traveling`, or `unknown` for anything else. `is_instance()` is the short form |
| `world_id`, `instance_id`, `name` | The world, everything after it, and the number players see |
| `kind` | `public`, `friends+`, `friends`, `invite+`, `invite`, `group`, `group+`, `group-public` |
| `region` | `us`, `use`, `eu`, `jp` |
| `owner_id` | The user or group it belongs to; empty when public |
| `age_gate` | Only for verified adults |

`new_instance` uses the same words. A group instance needs its group:

```train
let mut wanted = vrchat_api.new_instance(String.from("wrld_4432ea9b-729c-46e3-8eaf-846aa0a37fdd"), String.from("group+"), String.from("eu"));
wanted.owner_id = String.from("grp_71a7ff59-112c-4e78-a990-c7cc650776e5");
wanted.queue = true;
let made = c.create_instance(wanted);
if made.ok { c.invite_self(made.instance().location); } else { say(made.error); }
```

Its other fields are `name`, `role_ids` and `age_gate`.

## Live events

```train
let mut events = c.events();
loop {
    let e = events.next(60000);
    if e.closed { say(e.text); break; }
    if e.timed_out { continue; }
    if e.kind == String.from("friend-online") { say("{e.user().name} is online"); }
    if e.kind == String.from("friend-location") { say("{e.user_id()} went to {e.location()}"); }
    if e.kind == String.from("notification") { say("{e.notification().kind} from {e.notification().sender_name}"); }
}
```

`next(timeout_ms)` waits for one event; a negative time waits for ever.

| Event | |
|---|---|
| `kind` | `friend-online`, `friend-offline`, `friend-active`, `friend-location`, `friend-update`, `friend-add`, `friend-delete`, `notification`, `notification-v2`, `see-notification`, `hide-notification`, `user-update`, `user-location`, `group-joined`, `group-left`, `group-member-updated`, `group-role-updated` and [others](https://vrchat.community/websocket) |
| `user_id()`, `user()`, `location()`, `notification()`, `group_id()` | The usual contents |
| `data`, `text` | The whole content: JSON, or plain text such as the id in `see-notification` |
| `timed_out` | Nothing happened in the time given |
| `closed` | It is over; `text` says why, for example that the session has ended |

The connection comes back by itself when it breaks: after 5 seconds at first,
then twice as long each time, up to 5 minutes (`first_wait_ms`,
`longest_wait_ms`). You see this as the events `disconnected`, with the reason in
`text`, and `connected`. After a `connected`, ask for the friends again, because
what happened in between is not sent later. `close()` hangs up. `events()` uses
the session of that moment; call it again after a new login.

## Good manners are built in

These are fields of the client:

| Field | Default | |
|---|---|---|
| `spacing_ms` | 1000 | Time between two requests |
| `retries` | 2 | How often a call is tried again after a 429. Logging in never is |
| `max_wait` | 30 | The longest wait in seconds for a 429. When VRChat asks for more, the 429 comes back at once, and no further call is sent until the time is over |
| `timeout` | 30 | Seconds for one request |

The wait is the one VRChat asks for, or 1, 2, 4 seconds and so on when it does
not say. A copy of a client keeps its own time, so use one client.

## Limits

- Checked against a mock server built from the community's documentation, not
  against VRChat itself.
- One request at a time; a call waits for its answer.
- Not in the package, but reachable with `call`: calendar, store, props, prints
  to upload, group galleries, editing worlds and avatars.
- Left out on purpose: creating accounts, mass invites and friend requests, and
  fetching avatar or world files. `image` gives back pictures only.
- Answers of more than 32 MiB, pictures of more than 10 MiB and events of more
  than 4 MiB are refused.
- `client_at(name, version, contact, api, pipeline)` talks to another address,
  such as your own test server: `https://` and `wss://`, or `http://` and
  `ws://` on this computer.

## Tests

```sh
train test
cd tests/loopback && train assemble && cd ../..
python3 tests/vrchat-api_loopback.py tests/loopback/build/debug/vrchat-loopback
```

The second part runs every call against a mock server on 127.0.0.1: each second
factor, wrong passwords and codes, expired sessions, rate limits, broken
answers and the event stream.

## References

Written from the [VRChat API specification](https://github.com/vrchatapi/specification)
and the documentation of [vrchat.community](https://vrchat.community), which
volunteers maintain. The [JavaScript SDK](https://github.com/vrchatapi/vrchatapi-javascript)
and [VRCX](https://github.com/vrcx-team/VRCX) showed how the API behaves in
practice. No code was taken from them.

MIT license.
