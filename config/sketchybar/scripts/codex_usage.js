#!/usr/bin/env node

const { accessSync, constants } = require("node:fs");
const { spawn } = require("node:child_process");

const env = process.env;
const name = env.NAME || "codex_usage";

function findExecutable(command, fallback) {
  for (const dir of (env.PATH || "").split(":")) {
    const candidate = `${dir}/${command}`;
    try {
      accessSync(candidate, constants.X_OK);
      return candidate;
    } catch {}
  }
  try {
    accessSync(fallback, constants.X_OK);
    return fallback;
  } catch {
    return null;
  }
}

const codex = findExecutable("codex", "/opt/homebrew/bin/codex");
const sketchybar = findExecutable("sketchybar", "/opt/homebrew/bin/sketchybar");

function setItem(label, color) {
  if (!sketchybar) return;
  const child = spawn(sketchybar, ["--set", name, "icon=AI", `icon.color=${color}`, `label=${label}`], {
    stdio: "ignore",
  });
  child.on("error", () => {});
}

if (!codex || !sketchybar) {
  setItem("quota unavailable", "0xFF8087a2");
  process.exit(0);
}

const server = spawn(codex, ["app-server", "--listen", "stdio://"], {
  stdio: ["pipe", "pipe", "ignore"],
});

let buffer = "";
let finished = false;
const timeout = setTimeout(() => finish(null), 10000);

function finish(snapshot) {
  if (finished) return;
  finished = true;
  clearTimeout(timeout);

  if (!snapshot) {
    setItem("quota unavailable", "0xFF8087a2");
    server.kill("SIGTERM");
    return;
  }

  const limits = snapshot.rateLimitsByLimitId?.codex ?? snapshot.rateLimits;
  const windows = [
    ["5h", limits?.primary],
    ["wk", limits?.secondary],
  ].filter(([, window]) => Number.isFinite(window?.usedPercent));

  if (windows.length === 0) {
    setItem("quota unavailable", "0xFF8087a2");
    server.kill("SIGTERM");
    return;
  }

  const label = windows
    .map(([title, window]) => `${title} ${Math.max(0, 100 - window.usedPercent)}%`)
    .join(" | ");
  const minimum = Math.min(...windows.map(([, window]) => 100 - window.usedPercent));
  const color = minimum <= 10 ? "0xFFed8796" : minimum <= 30 ? "0xFFeed49f" : "0xFF91d7e3";
  setItem(label, color);
  server.kill("SIGTERM");
}

function send(message) {
  server.stdin.write(`${JSON.stringify(message)}\n`);
}

server.on("error", () => finish(null));
server.on("exit", () => {
  if (!finished) finish(null);
});

server.stdout.on("data", (chunk) => {
  buffer += chunk.toString();
  const lines = buffer.split("\n");
  buffer = lines.pop() || "";

  for (const line of lines) {
    let message;
    try {
      message = JSON.parse(line);
    } catch {
      continue;
    }

    if (message.id === 1) {
      if (message.error) {
        finish(null);
        return;
      }
      send({ method: "initialized" });
      send({
        id: 2,
        method: "account/rateLimits/read",
        params: { excludeResetCreditDetails: true },
      });
    } else if (message.id === 2) {
      finish(message.error ? null : message.result);
    }
  }
});

send({
  id: 1,
  method: "initialize",
  params: {
    clientInfo: {
      name: "sketchybar-codex-usage",
      title: "SketchyBar Codex Usage",
      version: "1.0.0",
    },
  },
});
