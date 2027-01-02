# discord

Write Discord bots in Train: live events with heartbeats in the background,
slash commands, buttons, menus, forms, files, moderation, permissions, a cache
of servers and members, sharding, and webhooks.

```
train add discord
```

- [A bot that answers](#a-bot-that-answers)
- [Staying online](#staying-online)
- [Slash commands](#slash-commands)
- [Buttons, menus and forms](#buttons-menus-and-forms)
- [Waiting for somebody](#waiting-for-somebody)
- [Messages](#messages)
- [Permissions and the cache](#permissions-and-the-cache)
- [Typed commands](#typed-commands)
- [Everything there is](#everything-there-is)
- [Any other endpoint](#any-other-endpoint)
- [Limits, and what other libraries have](#limits)

## A bot that answers

```train
board discord;
board env;

depart {
    let token = env.get_or(String.from("DISCORD_TOKEN"), String.new());
    let bot = discord.bot(token);
    let intents = discord.default_intents() + discord.intent_message_content();

    discord.run(discord.gateway(token, intents), |connection| {
        let mut gateway = connection;
        loop {
            let e = gateway.next(-1);
            if e.closed {
                say("stopped: {e.error}");
                break;
            }
            if e.is(String.from("READY")) { say("online"); }
            if e.is_message() && !e.from_bot() && e.content() == String.from("!ping") {
                bot.reply(e.channel_id(), e.message_id(), String.from("Pong!"));
            }
        }
    });
}
```

This one also needs `train add env`. Keep the token out of your source, and
give it to the program in `DISCORD_TOKEN`. Reading the text of messages needs
`intent_message_content()`, which you also have to switch on for the bot in
the Discord Developer Portal.

## Staying online

Discord drops a bot that does not send a heartbeat every 40 seconds or so.

- **`discord.run(gateway, body)`** keeps the connection in a thread of its own.
  Heartbeats go out, and a lost connection is made again and resumed, however
  long your code takes with one event. Use this one.
- **Without `run`**, the connection lives inside `gateway.next`, as in version
  0.3. That is fine while you answer each event within seconds. During longer
  work call `gateway.keep_alive()` every few seconds; the events it meets are
  kept for `next`.

In `run`, about 4000 events can wait on Linux while your code is busy (fewer
on other systems). When that is full the thread stops too, heartbeats included,
until you read again. A closure only reads what it captures, so make your own
state (`let mut known = cache.new();`) inside the body.

Bots in many servers split the work into shards, with one loop for all:

```train
board discord;

fn sharded(bot: discord.Client, token: String) {
    let info = bot.gateway_info();
    let count = info.data.int(String.from("shards"));
    let together = info.data.int(String.from("session_start_limit.max_concurrency"));
    let gateway = discord.gateway(token, discord.default_intents()).shards(0, count, count, together);
    discord.run(gateway, |connection| {
        let mut g = connection;
        loop {
            let e = g.next(-1);
            if e.closed { break; }
            say("{e.kind} on shard {e.shard}");
        }
    });
}
```

To spread them over processes, give each process its part: `.shards(0, 4, 8, 1)`
and `.shards(4, 4, 8, 1)`, or `.shard(i, 8)` for one each. Start the processes
five seconds apart. `discord.shard_of(guild_id, count)` says where a server is.

## Slash commands

Say which commands there are each time the bot starts. `set_commands` replaces
the whole list. For one server it works at once; an empty server id makes them
global, which can take longer to show.

```train
board discord;
board discord.permissions;

fn register(bot: discord.Client, application_id: String, guild_id: String) {
    let roll = discord.command(String.from("roll"), String.from("Roll a die"))
        .int_option(String.from("sides"), String.from("How many sides"), false).range(2, 100)
        .text_option(String.from("color"), String.from("The color"), false)
        .choice(String.from("Red"), String.from("red"))
        .choice(String.from("Blue"), String.from("blue"));

    let add = discord.command(String.from("add"), String.from("Add a tag"))
        .text_option(String.from("name"), String.from("Its name"), true).length(1, 30).autocomplete();
    let tag = discord.command(String.from("tag"), String.from("Tags"))
        .needs(permissions.manage_messages())
        .servers_only()
        .subcommand(add);

    let report = discord.message_command(String.from("Report"));

    let r = bot.set_commands(application_id, guild_id, Vec.from([roll, tag, report]));
    if !r.ok { say("commands: {r.error} {r.details()}"); }
}

fn answer(bot: discord.Client, e: discord.Event) {
    let id = e.interaction_id();
    let token = e.interaction_token();
    if e.is_command() && e.command_name() == String.from("roll") {
        bot.respond(id, token, discord.message().content(String.from("You rolled a 4")));
    }
    if e.is_command() && e.command_name() == String.from("tag") && e.subcommand() == String.from("add") {
        let name = e.option(String.from("name"));
        bot.respond(id, token, discord.message().content("Added {name}").ephemeral());
    }
    if e.is_command() && e.command_name() == String.from("Report") {
        // Slow work: say so first, answer later.
        bot.defer_ephemeral(id, token);
        let m = e.target_message();
        bot.edit_response(e.application_id(), token, discord.message().content("Thank you for reporting {m.author.display}"));
    }
    if e.is_autocomplete() {
        let typed = e.option(e.focused());
        bot.suggest(id, token, discord.choices().text("{typed}!", typed));
    }
}
```

`choice`, `range`, `length`, `autocomplete`, `channel_types` and `localize` are
about the option added last. Discord wants the first answer within three
seconds; for slower work call `defer` first and `edit_response` when done.

## Buttons, menus and forms

```train
board discord;
board discord.components;

fn ask(bot: discord.Client, channel_id: String) {
    let buttons = discord.row()
        .button(3, String.from("Yes"), String.from("yes"))
        .put(components.button(4, String.from("No"), String.from("no")).emoji(String.from("✖")));
    let menu = components.select(String.from("color"))
        .placeholder(String.from("Pick a color"))
        .option(String.from("Red"), String.from("red"))
        .option(String.from("Blue"), String.from("blue"));
    bot.post(channel_id, discord.message().content(String.from("Well?")).row(buttons).row(discord.row().select(menu)));
}

fn pressed(bot: discord.Client, e: discord.Event) {
    let id = e.interaction_id();
    let token = e.interaction_token();
    if e.is_button() && e.custom_id() == String.from("yes") {
        let form = components.modal(String.from("why"), String.from("Tell us more"))
            .field(String.from("Your reason"), String.new(), components.paragraph(String.from("reason")).length(1, 500))
            .select(String.from("Who told you?"), String.new(), components.select_users(String.from("who")).optional());
        bot.show_modal(id, token, form);
    }
    if e.is_select() {
        let color = e.values()[0];
        bot.update_message(id, token, discord.message().content("You picked {color}").remove_rows());
    }
    if e.is_modal() && e.custom_id() == String.from("why") {
        let reason = e.field(String.from("reason"));
        bot.respond(id, token, discord.message().content(reason).no_mentions());
    }
}
```

A layout (Discord's "components v2") takes the place of the text and embeds:

```train
board discord;
board discord.components;

fn show_layout(bot: discord.Client, channel_id: String, picture: Vec<u8>) {
    let inside = components.layout()
        .text(String.from("# Departures"))
        .section(String.from("The 10:04 is on time."), components.button(1, String.from("Board"), String.from("board")))
        .separator(true, false)
        .gallery(Vec.from([components.media(String.from("attachment://train.png")).description(String.from("A train"))]));
    let m = discord.message()
        .layout(components.layout().container(3447003, inside))
        .file(String.from("train.png"), picture);
    bot.post(channel_id, m);
}
```

## Waiting for somebody

```train
board discord;

fn guessing(bot: discord.Client, connection: discord.Gateway) {
    let mut gateway = connection;
    loop {
        let e = gateway.next(-1);
        if e.closed { break; }
        if !e.is_message() || e.content() != String.from("!guess") { continue; }
        bot.send(e.channel_id(), String.from("Which number?"));
        let a = gateway.wait_message(e.channel_id(), e.user_id(), 30000);
        if a.timed_out { bot.send(e.channel_id(), String.from("Too late.")); }
        if a.ok { bot.reply(a.channel_id(), a.message_id(), String.from("No, it was 7.")); }
    }
}
```

`wait_component(message_id, user_id, ms)`, `wait_reaction(message_id, user_id, ms)`
and `wait_for(|e| ..., ms)` do the same for other events. What else arrives
meanwhile is kept for `next`, but nobody else is answered until the wait is
over. A bot for many people notes what it waits for and goes on:

```train
board discord;

fn many_at_once(bot: discord.Client, connection: discord.Gateway) {
    let mut gateway = connection;
    let mut waits = discord.waits();
    loop {
        let e = gateway.next(1000);
        if e.closed { break; }
        let tag = waits.take(e);
        if tag.len() > 0 { bot.reply(e.channel_id(), e.message_id(), "That answers {tag}."); }
        for late in waits.expired() { say("{late}: no answer"); }
        if e.is_message() && e.content() == String.from("!guess") {
            waits.expect("guess of {e.user_id()}", String.from("MESSAGE_CREATE"), e.user_id(), e.channel_id(), 30000);
        }
    }
}
```

## Messages

```train
board discord;
board discord.format;

fn news(bot: discord.Client, channel_id: String, log: Vec<u8>) {
    let card = discord.embed()
        .title(String.from("Train"))
        .description(String.from("The Depot is open."))
        .color(3447003)
        .field(String.from("Since"), format.timestamp(1766570400), true);
    let m = discord.message()
        .content(String.from("News"))
        .embed(card)
        .file(String.from("log.txt"), log)
        .file_about(String.from("SPOILER_b.txt"), log, String.from("The same log"))
        .no_mentions()
        .silent();
    let r = bot.post(channel_id, m);
    if !r.ok { say("{r.error} {r.details()}"); }

    bot.post(channel_id, discord.message().poll(discord.poll(String.from("Tea?")).answer(String.from("Yes"), String.from("🍵")).answer(String.from("No"), String.new()).hours(2)));

    // A text longer than Discord's 2000 characters, cut between lines.
    for part in format.split(String.from("a long text"), 2000) { bot.send(channel_id, part); }

    let hook = discord.webhook(String.from("https://discord.com/api/webhooks/ID/TOKEN"));
    hook.post(discord.message().username(String.from("Station")).embed(card));
}
```

Text that people wrote can hold `@everyone`: `no_mentions()` notifies nobody,
`only_mentions(users, roles)` only who you name. `format.escape` keeps
markdown in it from working.

## Permissions and the cache

Give the cache every event, and it knows the servers, channels, roles and
members without a call:

```train
board discord;
board discord.cache;
board discord.permissions;

fn guarded(bot: discord.Client, connection: discord.Gateway) {
    let mut gateway = connection;
    let mut known = cache.new();
    loop {
        let e = gateway.next(-1);
        if e.closed { break; }
        known.update(e);
        if e.is_message() && e.content() == String.from("!clean") {
            let may = known.member_permissions(e.member(), e.channel_id());
            if permissions.allows(may, permissions.manage_messages()) {
                bot.because(String.from("!clean")).delete_message(e.channel_id(), e.message_id());
            }
        }
    }
}
```

`because(reason)` puts a reason in the server's audit log. For a slash command
the permissions are in the event: `e.permissions()` and, for the bot itself,
`e.app_permissions()`.

Permissions are numbers of 64 bits. Put them together with
`permissions.join(a, b)`, not with `+`, and check them with `allows`, which
also says yes to administrators (`has` does not).

## Typed commands

Commands typed as messages, `!ban @ada "spam in #general"`. They need the
Message Content intent, and slash commands are the better choice for most bots.

```train
board discord;
board discord.cache;
board discord.permissions;
board discord.prefix;

fn typed(bot: discord.Client, connection: discord.Gateway) {
    let mut gateway = connection;
    let mut known = cache.new();
    let mut commands = prefix.commands(String.from("!"));
    commands.add(prefix.command(String.from("ban"), String.from("Ban somebody"))
        .takes(1, String.from("@user [reason]")).needs(permissions.ban_members()));
    commands.add(prefix.command(String.from("help"), String.from("This list")).alias(String.from("h")).cooldown(10));
    loop {
        let e = gateway.next(-1);
        if e.closed { break; }
        known.update(e);
        let call = commands.read(e, known.member_permissions(e.member(), e.channel_id()));
        if !call.found { continue; }
        if !call.ok {
            bot.reply(e.channel_id(), e.message_id(), call.error);
            continue;
        }
        if call.name == String.from("help") { bot.send(e.channel_id(), commands.help()); }
        if call.name == String.from("ban") { bot.because(call.after(1)).ban(e.guild_id(), call.id(0), 0); }
    }
}
```

## Everything there is

### `discord`

Every call gives a `Reply`: `ok`, `status`, `error`, `code`, `retry_after`,
`data` (a `json.Doc`), and `id()`, `text(path)`, `count()` and `details()`, which
says field by field what Discord did not like.

| `Client` | |
|---|---|
| make one | `bot(token)`, `bot_at(token, address)`; fields `retries`, `max_wait`, `timeout` |
| general | `call(method, path, body)`, `api(method, path, ids, body)`, `because(reason)` |
| the bot | `me`, `edit_me`, `application`, `gateway_info`, `guilds`, `leave_guild` |
| post | `send`, `send_embed`, `post`, `reply`, `upload`, `dm`, `dm_post`, `forward`, `typing` |
| messages | `edit`, `edit_message`, `delete_message`, `bulk_delete`, `get_message`, `messages`, `messages_after`, `messages_before`, `crosspost`, `pin`, `unpin`, `pins` |
| reactions, polls | `react`, `unreact`, `reactions`, `reactions_after`, `remove_reaction`, `clear_reactions`, `end_poll`, `poll_voters` |
| channels | `channel`, `channels`, `create_channel`, `new_channel`, `edit_channel`, `delete_channel`, `rename_channel`, `set_topic`, `set_slowmode`, `set_overwrite`, `delete_overwrite` |
| threads, forums | `create_thread`, `create_private_thread`, `thread_from`, `forum_post`, `active_threads`, `archive_thread`, `join_thread`, `leave_thread`, `add_to_thread`, `remove_from_thread` |
| servers, invites | `guild`, `edit_guild`, `audit_log`, `create_invite`, `invites`, `invite`, `delete_invite` |
| members | `user`, `member`, `members`, `members_after`, `search_members`, `edit_member`, `set_nickname`, `move_member`, `add_role`, `remove_role` |
| roles | `roles`, `create_role`, `new_role`, `edit_role`, `move_role`, `delete_role` |
| moderation | `kick`, `ban`, `unban`, `get_ban`, `bans`, `timeout_member`, `timeout_for` |
| emojis, stickers | `emojis`, `create_emoji`, `delete_emoji`, `app_emojis`, `create_app_emoji`, `delete_app_emoji`, `stickers`, `create_sticker`, `delete_sticker` |
| events, auto moderation | `events`, `create_event`, `edit_event`, `delete_event`, `automod_rules`, `create_automod_rule`, `edit_automod_rule`, `delete_automod_rule` |
| webhooks | `create_webhook`, `channel_webhooks`, `guild_webhooks`, `edit_webhook`, `delete_webhook`, `webhook(id, token)` |
| commands | `set_commands`, `register_command`, `commands`, `edit_command`, `delete_command` |
| interactions | `respond`, `defer`, `defer_ephemeral`, `update_message`, `defer_update`, `show_modal`, `suggest`, `edit_response`, `get_response`, `delete_response`, `followup`, `edit_followup`, `delete_followup` |

| Builders | |
|---|---|
| `message()` | `content`, `embed`, `row`, `layout`, `poll`, `stickers`, `file`, `file_about`, `reply_to`, `reply_if_exists`, `no_mentions`, `only_mentions`, `silent`, `ephemeral`, `no_previews`, `tts`, `raw`, `json`; in an edit `keep_files`, `remove_rows`, `remove_embeds`; for webhooks `username`, `avatar`, `in_thread`, `new_thread` |
| `embed()` | `title`, `description`, `link`, `color`, `timestamp`, `footer`, `footer_with`, `author`, `author_with`, `image`, `thumbnail`, `field`, `json` |
| `row()` | `button`, `link`, `put`, `select`, `json` |
| `poll(question)` | `answer`, `hours`, `multiple`, `json` |
| `command(name, about)`, `user_command(name)`, `message_command(name)`, `command_group(name, about)` | `text_option`, `int_option`, `number_option`, `bool_option`, `user_option`, `channel_option`, `role_option`, `mentionable_option`, `file_option`, `option`; `choice`, `int_choice`, `number_choice`, `range`, `length`, `channel_types`, `autocomplete`, `localize`; `subcommand`, `needs`, `contexts`, `servers_only`, `installs`, `nsfw`, `json` |
| `choices()` | `text`, `int`, `json` |
| `webhook(address)` | `send`, `send_as`, `send_embed`, `post`, `edit`, `get`, `delete` |

| `Event` | |
|---|---|
| fields | `ok`, `timed_out`, `closed`, `error`, `kind`, `data`, `shard` |
| all | `is(kind)`, `text(path)`, `is_at(id)`, `channel_id`, `guild_id`, `message_id`, `user_id`, `user_name`, `from_bot`, `content` |
| what it is | `is_message`, `is_reaction`, `is_interaction`, `is_command`, `is_button`, `is_select`, `is_modal`, `is_autocomplete` |
| as structs | `message`, `user`, `member`, `channel`, `role`, `reaction` |
| interactions | `interaction_id`, `interaction_token`, `application_id`, `permissions`, `app_permissions`, `locale`, `custom_id`, `values` |
| commands | `command_name`, `subcommand`, `subcommand_group`, `option`, `int_option`, `number_option`, `bool_option`, `has_option`, `focused`, `target_id`, `target_user`, `target_message` |
| what an id stands for | `resolved_user`, `resolved_member`, `resolved_role`, `resolved_channel`, `resolved_file`, `resolved(kind, id)` |
| forms | `field`, `field_values`, `field_checked`, `field_color` |

Every Discord event reaches you by its name, also those without a helper.
`discord.event(kind, json)` makes one by hand for the tests of your bot.

| `Gateway` | |
|---|---|
| make one | `gateway(token, intents)`, `gateway_at(token, intents, address)`, `shard`, `shards`, `run`, `shard_of` |
| fields | `ok`, `error`, `user_id`, `application_id`, `attempts` |
| events | `next`, `keep_alive`, `wait_for`, `wait_message`, `wait_component`, `wait_reaction`, `close` |
| status | `set_presence`, `set_streaming`, `set_activities` |
| requests | `request_members`, `request_users`, `set_voice`, `send` |

Intents: `default_intents()` (servers, messages, reactions, direct messages),
`open_intents()` (all that need no switch in the Developer Portal),
`all_intents()`, or a sum of `intent_guilds`, `_members`, `_moderation`,
`_expressions`, `_integrations`, `_webhooks`, `_invites`, `_voice_states`,
`_presences`, `_messages`, `_reactions`, `_typing`, `_direct_messages`,
`_direct_reactions`, `_direct_typing`, `_message_content`, `_events`,
`_automod_rules`, `_automod_actions`, `_polls`, `_direct_polls`.

`waits()` has `expect`, `take`, `expired`, `forget` and `len`. `is_id`,
`is_token` and `version` are there too.

### The other modules

| Module | |
|---|---|
| `discord.components` | `button`, `link`, `premium` (`emoji`, `disabled`); `select`, `select_users`, `select_roles`, `select_mentionables`, `select_channels` (`option`, `option_with`, `placeholder`, `range`, `channel_types`, `preset`, `disabled`, `optional`); `layout` (`text`, `row`, `section`, `section_image`, `gallery`, `file`, `separator`, `container`, `raw`, `list`); `media` (`description`, `spoiler`); `modal` (`field`, `select`, `text`, `raw`) with `short`, `paragraph`, `upload`, `radio`, `checkboxes`, `checkbox`, `color_picker` (`optional`, `value`, `placeholder`, `length`, `range`, `option`, `checked`) |
| `discord.format` | `user`, `channel`, `role`, `command`, `emoji`, `message_link`, `timestamp`, `timestamp_as`, `id_in`, `emoji_json`, `escape`, `escape_mentions`, `code`, `code_block`, `length`, `split`, `created_ms`, `id_at`, `iso`, `avatar`, `member_avatar`, `icon`, `emoji_image`, `image`, `image_data` |
| `discord.permissions` | one function for each permission, such as `ban_members()`; `join`, `both`, `without`, `has`, `allows`, `all`, `parse`, `text`, `names`, `in_guild`, `in_channel`, `timed_out` |
| `discord.objects` | `User`, `Member` (`name`, `has_role`), `Role`, `Overwrite`, `Channel` (`is_thread`, `is_voice`), `Guild`, `Attachment`, `Message`, `Reaction`, and a function of the same name in small letters that reads each from a `json.Doc` |
| `discord.cache` | `new`; `update`, `guild`, `channel`, `role`, `member`, `message`, `voice_channel`, `guild_list`, `channels_of`, `roles_of`, `members_of`, `permissions`, `member_permissions`; fields `max_members`, `max_messages`, `max_others` |
| `discord.prefix` | `commands` (`add`, `read`, `read_at`, `help`, field `user_id` to answer to a mention), `command` (`alias`, `takes`, `cooldown`, `needs`, `servers_only`), and a `Call` with `found`, `ok`, `error`, `name`, `rest`, `args`, `arg`, `id`, `int`, `after` |

`discord.limits` and `discord.wire` are for the package itself.

## Any other endpoint

`api` checks the ids, waits for rate limits and gives a `Reply`. Each `:word`
in the path takes the next id, and `*word` a code or token:

```train
board discord;

fn start_stage(bot: discord.Client, channel_id: String) -> bool {
    let body: String = "{{\"channel_id\":\"{channel_id}\",\"topic\":\"Trains\"}}";
    bot.api(String.from("POST"), String.from("/stage-instances"), Vec.new(), body).ok
}
```

| For | Path |
|---|---|
| stage instances | `POST /stage-instances`, `PATCH` and `DELETE /stage-instances/:channel` |
| soundboard | `GET /guilds/:guild/soundboard-sounds`, `POST /channels/:channel/send-soundboard-sound` |
| voice states | `GET` and `PATCH /guilds/:guild/voice-states/:user` |
| shop | `GET /applications/:app/skus`, `GET /applications/:app/entitlements` |
| archived threads | `GET /channels/:channel/threads/archived/public` |
| many bans at once | `POST /guilds/:guild/bulk-ban` |
| welcome screen, onboarding, widget, templates | see [Discord's documentation](https://docs.discord.com/developers) |

## Rate limits

The client remembers what Discord says about its limits and waits before a
call that would be refused. After a 429 it waits as long as Discord asks and
tries again, up to `retries` times (3). A wait longer than `max_wait` seconds
(10) is not done: the 429 comes back to you with `retry_after`. Calls that fail
on Discord's side (502, 503, 504) are tried again too, except a `POST`, which
might have worked.

Make one client and pass it on. Each `bot(...)` keeps about 8 KB for its
limits until the program ends.

## Limits

What discord.js and discord.py have and this does not:

| | |
|---|---|
| Sound in voice channels | Not here: it needs UDP, Opus and Discord's end-to-end encryption (DAVE). `set_voice` joins a channel without sound, which is what a Lavalink server needs; for music see the trainlink package. |
| User accounts ("self bots") | Never: Discord forbids them. |
| Handlers that run side by side | One loop handles one event at a time. `run` keeps the connection alive meanwhile, but a slow handler delays the next. |
| A struct for everything | The common ones are in `objects`; the rest is read from `data` by path. |
| A method for every endpoint | `api` reaches the rest. |
| Gateway compression, ETF | Plain JSON only. |
| Receiving interactions over HTTP | Only through the gateway. |
| Command framework with converters, cogs, checks as code | `discord.prefix` is small on purpose. |
| Commands compared before they are sent | `set_commands` sends the whole list each time. |

- Needs the `curl` program, and on Linux and macOS the `openssl` program for the
  gateway. Windows uses its own TLS through PowerShell; see `websocket`.
- While a connection is being made (at most 15 seconds) the thread does
  nothing else.
- A cache forgets something for each new thing once it is full: 50000 members,
  1000 messages, 100000 of each other kind, unless you change the numbers.
- Version 0.4.0 was tested on Linux with Train 2.5.13, against a pretend
  Discord on the same machine. It has not been run on Windows or macOS.

## Changes in 0.4.0

Programs for 0.3 work as they are. Two things differ on purpose: `silent()` and
`ephemeral()` can be used together, and `is_button()` is no longer true for a
select menu, which has `is_select()`.

## Tests

```
train test
cd tests/loopback && train assemble && cd ../..
python3 tests/discord_loopback.py tests/loopback/build/debug/discord_loopback
```

## References

Written from Discord's documentation
([docs.discord.com/developers](https://docs.discord.com/developers), source in
[discord/discord-api-docs](https://github.com/discord/discord-api-docs)). The
documentation of [discord.js](https://discord.js.org) and
[discord.py](https://discordpy.readthedocs.io) showed what bot authors need; no
code was taken from them.

MIT license.
