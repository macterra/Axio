#!/usr/bin/env python3
"""
Check and publish the topic tags for the Memeplex editions of the posts and papers

Files:
    memeplex/tag-vocabulary.csv     the tags in use, with what each one covers
    memeplex/tags.csv               the tags of each post and paper, separated
                                    by spaces
    posts/memeplex-dids.json        the posts that need tags, with their DIDs
    papers/memeplex-dids.json       the papers that need tags, with their DIDs

Usage:
    python3 memeplex-tags.py check  # fail if the tags break a rule
    python3 memeplex-tags.py count  # list how often each tag is used
    python3 memeplex-tags.py publish [--live] [--limit N]
                                    # set the tags on Memeplex

Every post and paper needs 1 to 5 different tags, all from the vocabulary. A tag
used on fewer than 3 publications is too narrow to keep.

publish only prints what it would do unless --live is given. It skips what is
already done, so it can be rerun. It needs a local Archon node, and --live needs
ARCHON_ADMIN_API_KEY in the environment. Each edit makes a new version of the post
or paper, anchored on BTC:mainnet.
"""

import argparse
import csv
import json
import re
import sys
from collections import Counter
from importlib import import_module
from pathlib import Path

# The file name has a hyphen, so it can't be imported by statement.
node = import_module('memeplex-sequences')

VOCABULARY_PATH = Path('memeplex/tag-vocabulary.csv')
TAGS_PATH = Path('memeplex/tags.csv')
DIDS_PATHS = {
    'post': Path('posts/memeplex-dids.json'),
    'paper': Path('papers/memeplex-dids.json'),
}

MAX_TAGS = 5
MIN_USES = 3

# Memeplex compares tags exactly, so the publisher has to normalize them.
TAG = re.compile(r'(?=.{1,64}$)[a-z0-9]+(-[a-z0-9]+)*')


def read_csv(path):
    with path.open(encoding='utf-8', newline='') as f:
        return list(csv.DictReader(f))


def find_problems(vocabulary, rows):
    """Return a message for each rule the vocabulary or the tags break."""
    problems = []
    approved = Counter(row['tag'] for row in vocabulary)
    for tag, n in approved.items():
        if n > 1:
            problems.append(f'{tag}: in the vocabulary {n} times')
        if not TAG.fullmatch(tag):
            problems.append(f'{tag}: not lower case words joined by single hyphens')

    for kind, path in DIDS_PATHS.items():
        published = set(json.loads(path.read_text(encoding='utf-8')))
        listed = Counter(row['identifier'] for row in rows if row['kind'] == kind)
        problems += [f'{kind} {i}: no row' for i in sorted(published - set(listed))]
        problems += [f'{kind} {i}: not in {path}' for i in sorted(set(listed) - published)]
        problems += [f'{kind} {i}: {n} rows' for i, n in listed.items() if n > 1]

    for row in rows:
        name = f"{row['kind']} {row['identifier']}"
        tags = row['tags'].split()
        if row['kind'] not in DIDS_PATHS:
            problems.append(f'{name}: unknown kind')
        if not 1 <= len(tags) <= MAX_TAGS:
            problems.append(f'{name}: {len(tags)} tags')
        if len(set(tags)) < len(tags):
            problems.append(f'{name}: repeated tag')
        problems += [f'{name}: {tag} is not in the vocabulary'
                     for tag in tags if tag not in approved]

    uses = Counter(tag for row in rows for tag in row['tags'].split())
    problems += [f'{tag}: used {uses[tag]} times, fewer than {MIN_USES}'
                 for tag in approved if uses[tag] < MIN_USES]
    return problems


def check(vocabulary, rows, args):
    problems = find_problems(vocabulary, rows)
    for problem in problems:
        print(problem, file=sys.stderr)
    if problems:
        return 1
    print(f'{len(rows)} publications, {len(vocabulary)} tags: no problems')
    return 0


def count(vocabulary, rows, args):
    uses = {kind: Counter(tag for row in rows if row['kind'] == kind
                          for tag in row['tags'].split())
            for kind in DIDS_PATHS}
    print(f"{'tag':30}{'posts':>7}{'papers':>8}")
    for row in vocabulary:
        print(f"{row['tag']:30}{uses['post'][row['tag']]:7}{uses['paper'][row['tag']]:8}")
    return 0


def set_tags(did, memeplex, tags):
    """Publish a version of the post or paper that differs only in its tags."""
    wanted = {**memeplex, 'tags': tags}
    body = node.request('GET', f"{node.GATEKEEPER}/ipfs/text/{memeplex['content']['cid']}")
    obj = {k: v for k, v in wanted.items() if k not in ('v', 'author', 'content', 'grant')}
    result = json.loads(node.request('PUT', f'{node.KEYMASTER}/memeplex/objects/{did}',
                                     {'object': obj, 'options': {'body': body}}))
    if not result.get('ok'):
        sys.exit(f'{did}: edit was not accepted: {result}')
    if node.resolve_did(did)['didDocumentData']['memeplex'] != wanted:
        sys.exit(f'{did}: the edit changed more than the tags')


def publish(vocabulary, rows, args):
    if check(vocabulary, rows, args):
        return 1
    if args.live:
        node.require_lab_identity()

    dids = {kind: json.loads(path.read_text(encoding='utf-8'))
            for kind, path in DIDS_PATHS.items()}
    done = 'tagged' if args.live else 'to tag'
    pending = 0
    for row in rows:
        did = dids[row['kind']][row['identifier']]
        tags = row['tags'].split()
        memeplex = node.resolve_did(did)['didDocumentData']['memeplex']
        if set(memeplex.get('tags', [])) == set(tags):
            continue
        if args.limit is not None and pending >= args.limit:
            print(f'stopped at the limit of {args.limit}')
            return 0
        pending += 1
        if args.live:
            set_tags(did, memeplex, tags)
        print(f"{done}  {memeplex['title']}: {' '.join(tags)}", flush=True)
    print(f'{pending} publication(s) {done}')
    return 0


def main():
    parser = argparse.ArgumentParser(description='Topic tags for the Memeplex posts and papers')
    commands = parser.add_subparsers(dest='command', required=True)
    commands.add_parser('check').set_defaults(run=check)
    commands.add_parser('count').set_defaults(run=count)
    publishing = commands.add_parser('publish')
    publishing.add_argument('--live', action='store_true')
    publishing.add_argument('--limit', type=int)
    publishing.set_defaults(run=publish)
    args = parser.parse_args()
    return args.run(read_csv(VOCABULARY_PATH), read_csv(TAGS_PATH), args)


if __name__ == '__main__':
    sys.exit(main())
