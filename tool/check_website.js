// Pre-publish check for website/. Run: node tool/check_website.js
// Fails on unfilled [placeholders], third-party resources, missing
// translations, and rules that differ between the app and the web generator.
'use strict';

const fs = require('fs');
const path = require('path');

const root = path.join(__dirname, '..');
const read = (file) => fs.readFileSync(path.join(root, file), 'utf8');
const pages = fs.readdirSync(path.join(root, 'website')).filter((f) => f.endsWith('.html'));
const problems = [];

global.window = {};
require('../website/js/i18n-content.js');
const content = global.window.ZPAYR_CONTENT;
const shortKeys = read('website/js/i18n.js');

for (const page of pages) {
  const html = read(`website/${page}`).replace(/<!--[\s\S]*?-->/g, '');
  const visible = html.replace(/<script[\s\S]*?<\/script>/g, '').replace(/<[^>]*>/g, ' ');
  for (const [field] of visible.matchAll(/\[[^\]]+\]/g)) {
    problems.push(`${page}: placeholder not filled in: ${field}`);
  }
  for (const [, url] of html.matchAll(/<(?:script|link|img|iframe)[^>]*(?:src|href)="(https?:[^"]+)"/g)) {
    problems.push(`${page}: loads a third-party resource: ${url}`);
  }
  for (const [, key] of html.matchAll(/data-i18n(?:-html|-aria-label)?="([^"]+)"/g)) {
    const [group, name] = key.split('.');
    const inShort = name && new RegExp(`${group}: \\{[^}]*\\b${name}:`).test(shortKeys);
    if (inShort || key === 'legal.notice') continue;
    for (const lang of ['en', 'es']) {
      if (!content[lang][key]) problems.push(`${page}: "${key}" has no ${lang} text`);
    }
  }
}

const dart = read('lib/services/iban_validator.dart');
const app = Object.fromEntries([...dart.matchAll(/'([A-Z]{2})': (\d+)/g)].map((m) => [m[1], Number(m[2])]));
const web = require('../website/js/epc.js').SEPA_IBAN_LENGTHS;
for (const country of new Set([...Object.keys(app), ...Object.keys(web)])) {
  if (app[country] !== web[country]) problems.push(`IBAN length for ${country} differs between app and website`);
}

problems.forEach((p) => console.log(`- ${p}`));
console.log(problems.length ? `${problems.length} problem(s). Do not publish yet.` : 'Website is ready to publish.');
process.exitCode = problems.length ? 1 : 0;
