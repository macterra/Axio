#!/usr/bin/env python3
"""
Check the topic tags for the Memeplex editions of the posts and papers

Files:
    memeplex/tag-vocabulary.csv     the tags in use, with what each one covers
    memeplex/tags.csv               the tags of each post and paper, separated
                                    by spaces
    posts/memeplex-dids.json        the posts that need tags
    papers/memeplex-dids.json       the papers that need tags

Usage:
    python3 memeplex-tags.py check  # fail if the tags break a rule
    python3 memeplex-tags.py count  # list how often each tag is used

Every post and paper needs 1 to 5 different tags, all from the vocabulary. A tag
used on fewer than 3 publications is too narrow to keep.
"""

import argparse
import csv
import json
import re
import sys
from collections import Counter
from pathlib import Path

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


def check(vocabulary, rows):
    problems = find_problems(vocabulary, rows)
    for problem in problems:
        print(problem, file=sys.stderr)
    if problems:
        return 1
    print(f'{len(rows)} publications, {len(vocabulary)} tags: no problems')
    return 0


def count(vocabulary, rows):
    uses = {kind: Counter(tag for row in rows if row['kind'] == kind
                          for tag in row['tags'].split())
            for kind in DIDS_PATHS}
    print(f"{'tag':30}{'posts':>7}{'papers':>8}")
    for row in vocabulary:
        print(f"{row['tag']:30}{uses['post'][row['tag']]:7}{uses['paper'][row['tag']]:8}")
    return 0


def main():
    parser = argparse.ArgumentParser(
        description='Check the topic tags for the Memeplex posts and papers')
    parser.add_argument('command', choices=['check', 'count'])
    args = parser.parse_args()
    command = {'check': check, 'count': count}[args.command]
    return command(read_csv(VOCABULARY_PATH), read_csv(TAGS_PATH))


if __name__ == '__main__':
    sys.exit(main())
