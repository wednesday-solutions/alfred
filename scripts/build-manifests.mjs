#!/usr/bin/env node
// Rebuilds every install manifest from the skill folders, so adding a skill never needs hand edits.
//   node scripts/build-manifests.mjs
// Writes:
//   .claude-plugin/marketplace.json      Claude Code: /plugin marketplace add wednesday-solutions/alfred
//   .agents/plugins/marketplace.json     Codex:       codex plugin marketplace add wednesday-solutions/alfred
//   <set>/.claude-plugin/plugin.json      one plugin per set (skills live in <set>/skills/<name>/SKILL.md)
//   <set>/.codex-plugin/plugin.json
// `npx skills add wednesday-solutions/alfred` needs no manifest: it finds every SKILL.md itself.
import fs from 'node:fs';
import path from 'node:path';

const root = path.resolve(path.dirname(new URL(import.meta.url).pathname), '..');
const pkg = JSON.parse(fs.readFileSync(path.join(root, 'package.json'), 'utf8'));
const version = pkg.version;
const owner = { name: 'Wednesday', url: 'https://www.wednesday.is/mcp/' };

const catalog = JSON.parse(fs.readFileSync(path.join(root, 'scripts', 'catalog.json'), 'utf8'));
const sets = catalog.sets
  .map(({ dir, plugin }) => {
    // plugin name can differ from the folder (the Claude directory needs distinct names: alfred-<folder>)
    const name = plugin || dir;
    const skills = fs.readdirSync(path.join(root, dir, 'skills'))
      .filter((s) => fs.existsSync(path.join(root, dir, 'skills', s, 'SKILL.md')))
      .sort();
    const readme = fs.existsSync(path.join(root, dir, 'README.md'))
      ? fs.readFileSync(path.join(root, dir, 'README.md'), 'utf8') : '';
    // first non-heading, non-empty, non-image line of the set README is its pitch
    const pitch = (readme.split('\n').find((l) => l.trim() && !/^(#|!\[|<)/.test(l.trim())) || name).trim();
    return { dir, name, skills, pitch };
  });

// The Alfred connector: a Claude Code plugin with no skills, only the hosted Alfred MCP server (191 playbooks)
// and the /alfred command. Listed in the Claude marketplace so the same install line that adds the free sets
// also connects Alfred; it signs in on first use. Its own manifest in connector/ is kept by hand (the Claude
// directory reviews it), so this script only lists it.
const connector = {
  name: 'alfred-by-wednesday',
  source: './connector',
  description: 'Connect Alfred: 191 playbooks across product, engineering, marketing and growth, run step by step in your chat. Sign in once, free to start.',
  category: 'productivity',
  tags: ['mcp', 'claude-code', 'playbooks'],
  homepage: 'https://www.wednesday.is/alfred/?utm_source=github&utm_medium=plugin',
};

const write = (rel, obj) => {
  const p = path.join(root, rel);
  fs.mkdirSync(path.dirname(p), { recursive: true });
  fs.writeFileSync(p, JSON.stringify(obj, null, 2) + '\n');
};

for (const s of sets) {
  const manifest = {
    name: s.name,
    version,
    description: s.pitch,
    author: owner,
    homepage: 'https://github.com/wednesday-solutions/alfred',
    repository: 'https://github.com/wednesday-solutions/alfred',
    license: 'MIT',
    keywords: ['agent-skills', ...s.skills],
    skills: './skills/',
  };
  write(`${s.dir}/.claude-plugin/plugin.json`, manifest);
  write(`${s.dir}/.codex-plugin/plugin.json`, manifest);
}

write('.claude-plugin/marketplace.json', {
  name: 'alfred',
  description: pkg.description,
  owner,
  plugins: sets.map((s) => ({
    name: s.name,
    source: `./${s.dir}`,
    description: s.pitch,
    category: 'productivity',
    tags: ['agent-skills', 'claude-code', 'codex'],
    homepage: 'https://github.com/wednesday-solutions/alfred',
  })).concat(connector),
});

write('.agents/plugins/marketplace.json', {
  name: 'alfred',
  interface: { displayName: 'Alfred' },
  plugins: sets.map((s) => ({
    name: s.name,
    source: { source: 'local', path: `./${s.dir}` },
    policy: { installation: 'AVAILABLE', authentication: 'ON_INSTALL' },
    category: 'Productivity',
    description: s.pitch,
  })),
});

const total = sets.reduce((n, s) => n + s.skills.length, 0);
console.log(`${sets.length} plugins, ${total} skills, version ${version}`);
for (const s of sets) console.log(`  ${s.name}: ${s.skills.length}`);
