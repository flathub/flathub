#!/usr/bin/env python3
# Packages from Proton's private registries can't be downloaded. This strips the private registries and writes a copy of lockfile without them.

import json, sys, urllib.parse, urllib.request
import yaml

src, out = sys.argv[1:]
with open(src) as f:
    lock = [d for d in yaml.safe_load_all(f) if d and 'importers' in d][-1]

dropped = set()
for key, pkg in list(lock['packages'].items()):
    res = pkg.get('resolution', {})
    if 'protontech.ch' not in res.get('tarball', ''):
        continue
    name, ver = key[:key.index('@', 1)], key[key.index('@', 1) + 1:]
    url = 'https://registry.npmjs.org/' + urllib.parse.quote(name, safe='@')
    try:
        with urllib.request.urlopen(url) as r:
            public = json.load(r).get('versions', {}).get(ver, {}).get('dist', {})
    except OSError:
        public = {}
    if public.get('integrity') == res['integrity']:
        del res['tarball']
        print('npmjs:', key)
    else:
        del lock['packages'][key]
        dropped.add(key)
        print('dropped:', key)

lock['snapshots'] = {k: v for k, v in lock['snapshots'].items()
                     if k.split('(')[0] not in dropped}

with open(out, 'w') as f:
    yaml.safe_dump(lock, f, sort_keys=False)
