// The Train toolchain the tests run against: the folder $TRAIN_TEST_TOOLCHAIN,
// else what `cargo build` made. Undefined when there is none.
"use strict";

const path = require("path");
const { toolsIn } = require("../src/toolchain");

module.exports = toolsIn(process.env.TRAIN_TEST_TOOLCHAIN || path.join(__dirname, "../../../target/debug"));
