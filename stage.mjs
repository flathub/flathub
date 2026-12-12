import fs from 'node:fs';
import path from 'node:path';
import {
  DESKTOP_SHELL_FILES,
  buildProductionPackageJson,
  runtimeDependencyClosure,
  verifyStagedRuntimeDeps,
} from './scripts/release.mjs';

const dest = process.argv[2];
const pkg = JSON.parse(fs.readFileSync('package.json', 'utf8'));
const lock = JSON.parse(fs.readFileSync('package-lock.json', 'utf8'));

const files = [
  'dist',
  'icon.png',
  'resources/ok-tray-logo.png',
  ...DESKTOP_SHELL_FILES,
  ...runtimeDependencyClosure(lock),
];
for (const f of files) {
  fs.cpSync(f, path.join(dest, f), { recursive: true });
}
fs.writeFileSync(
  path.join(dest, 'package.json'),
  `${JSON.stringify(buildProductionPackageJson(pkg), null, 2)}\n`,
);
verifyStagedRuntimeDeps(dest);
