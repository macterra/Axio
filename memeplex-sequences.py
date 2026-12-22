#!/usr/bin/env python3
"""
Build and publish the Memeplex collections for the blog sequences

Each sequence index post (posts/<id>.the-*-sequence.html) becomes one Memeplex
collection listing its member posts in order, and a parent collection lists the
sequences. posts/sequence-additions.json adds newer posts to those sequences and
defines sequences that have no index post.

Files:
    posts/memeplex-dids.json        DID of each post's Memeplex edition (input)
    posts/sequence-additions.json   members beyond those in the index posts (input)
    posts/memeplex-sequences.json   the collections, with the DID of each one
                                    already published (output)

Usage:
    python3 memeplex-sequences.py build             # regenerate the manifest
    python3 memeplex-sequences.py check             # fail if it is out of date
    python3 memeplex-sequences.py publish [--live]  # create or update collections
    python3 memeplex-sequences.py link [--live] [--limit N]
                                                    # add part-of to the members

publish and link only print what they would do unless --live is given. Both skip
what is already done, so they can be rerun. If publish dies while creating a
collection, look for that collection on the node first: its DID was not saved.
They need a local Archon node, and --live needs ARCHON_ADMIN_API_KEY in the
environment.
"""

import argparse
import csv
import json
import os
import re
import sys
import time
import urllib.error
import urllib.request
from html.parser import HTMLParser
from pathlib import Path

DIDS_PATH = Path('posts/memeplex-dids.json')
ADDITIONS_PATH = Path('posts/sequence-additions.json')
MANIFEST_PATH = Path('posts/memeplex-sequences.json')

GATEKEEPER = os.environ.get('ARCHON_GATEKEEPER', 'http://127.0.0.1:4224/api/v1')
KEYMASTER = os.environ.get('ARCHON_KEYMASTER', 'http://127.0.0.1:4226/api/v1')
REGISTRY = 'BTC:mainnet'
LAB_NAME = 'Axionic Agency Lab'
LAB_DID = 'did:cid:bagaaierag5avdy3o7k2gnegk6ny7hti42olazkrjcwztswpvyqxbccy3ewnq'

PARENT_TITLE = 'Axio Blog Sequences'
PARENT_SUMMARY = ('The reading sequences of the Axio blog, each one a collection '
                  'of posts in reading order.')

# The order of The Axio Index (posts/180343052.the-axio-index.html), with the
# sequences that have no index post placed beside related ones.
SEQUENCES = [
    'the-chaos-sequence',
    'the-quantum-sequence',
    'the-physics-of-agency-sequence',
    'the-cybernetics-sequence',
    'the-conditionalism-sequence',
    'the-defending-bayes-sequence',
    'the-rationality-sequence',
    'the-dialectic-catalyst-sequence',
    'the-metagame-sequence',
    'the-value-sequence',
    'the-axiocracy-sequence',
    'the-consciousness-sequence',
    'the-ai-sequence',
    'the-ai-and-work-sequence',
    'the-axionic-alignment-sequence',
    'the-ai-compatibility-sequence',
]

# Links in the index posts whose slug never existed on the blog and whose text
# is not the title of a post. None means no such post is in the archive.
DEAD_LINKS = {
    'defending-free-speech': 'free-speech',
    'immigration-restrictions-are-harm': 'immigration-restrictions-are-a-form',
    'market-vs-state': None,
}

POST_LINK = re.compile(r'https://(?:axio\.fyi|axio\.substack\.com)/p/([^/?#]+)'
                       r'|https://axionic\.org/posts/\d+\.([^/?#]+)\.html')


class IndexPostParser(HTMLParser):
    """Collect the first paragraph, the part headings and the links of an index post."""
    def __init__(self):
        super().__init__()
        self.intro = None
        self.items = []         # ('heading', text) or ('link', href, text)
        self._block = None
        self._block_text = []
        self._block_has_link = False
        self._href = None
        self._link_text = []

    def handle_starttag(self, tag, attrs):
        if tag in ('p', 'h1', 'h2'):
            self._block, self._block_text, self._block_has_link = tag, [], False
        elif tag == 'a':
            self._href, self._link_text = dict(attrs).get('href', ''), []
            self._block_has_link = True

    def handle_data(self, data):
        if self._block:
            self._block_text.append(data)
        if self._href is not None:
            self._link_text.append(data)

    def handle_endtag(self, tag):
        if tag == 'a' and self._href is not None:
            self.items.append(('link', self._href, squash(self._link_text)))
            self._href = None
        elif tag == self._block:
            text = squash(self._block_text)
            if tag == 'p' and self.intro is None and text:
                self.intro = text
            elif tag != 'p' and text and not self._block_has_link:
                self.items.append(('heading', text))
            self._block = None


def squash(parts):
    return re.sub(r'\s+', ' ', ''.join(parts)).strip()


def title_key(title):
    return re.sub(r'[^a-z0-9]', '', title.lower())


def load_posts():
    """Published posts from posts.csv, keyed by slug."""
    posts = {}
    with open('posts.csv', 'r', encoding='utf-8') as f:
        for row in csv.DictReader(f):
            if row['is_published'] == 'true':
                slug = row['post_id'].split('.', 1)[1]
                posts[slug] = {'id': row['post_id'], 'title': row['title'].strip(),
                               'subtitle': row['subtitle'].strip()}
    return posts


def resolve(href, text, posts, by_title):
    """Slug of the post a link means, or None for one listed as absent.

    A link text that is exactly a post's title wins over the href, because some
    index entries were pasted with the link of a neighbouring entry.
    """
    if title_key(text) in by_title:
        return by_title[title_key(text)]
    match = POST_LINK.match(href)
    slug = match and (match.group(1) or match.group(2))
    if slug in posts:
        return slug
    if slug in DEAD_LINKS:
        return DEAD_LINKS[slug]
    sys.exit(f'unresolved link: {text!r} -> {href}')


def build_sequence(slug, posts, by_title, dids):
    post = posts[slug]
    parser = IndexPostParser()
    parser.feed(Path(f"posts/{post['id']}.html").read_text(encoding='utf-8'))

    entries, omitted, seen = [], [], set()
    section = entries
    for item in parser.items:
        if item[0] == 'heading':
            section = []
            entries.append({'title': item[1], 'entries': section})
            continue
        _, href, text = item
        member = resolve(href, text, posts, by_title)
        if member is None:
            omitted.append({'title': text, 'href': href})
        elif member not in seen:
            seen.add(member)
            section.append({'did': dids[posts[member]['id']], 'title': posts[member]['title']})
    entries = [e for e in entries if e.get('entries') != []]

    return {
        'post': post['id'],
        'did': None,
        'title': post['title'],
        'subtitle': post['subtitle'],
        'summary': f"{parser.intro}\n\nSequence index: https://axionic.org/posts/{post['id']}.html",
        'entries': entries,
        'omitted': omitted,
    }


def add_members(entries, parts, posts, dids):
    """Append each part's posts to the section with its title, or to the sequence
    itself if it has none. A post already in the sequence moves to the new place."""
    for part in parts:
        section = entries
        if 'part' in part:
            section = next((e['entries'] for e in entries if 'entries' in e and e['title'] == part['part']), None)
            if section is None:
                section = []
                entries.append({'title': part['part'], 'entries': section})
        for slug in part['posts']:
            if slug not in posts:
                sys.exit(f'{ADDITIONS_PATH}: no such post: {slug}')
            did = dids[posts[slug]['id']]
            for members in [entries] + [e['entries'] for e in entries if 'entries' in e]:
                members[:] = [e for e in members if e.get('did') != did]
            section.append({'did': did, 'title': posts[slug]['title']})


def build_added_sequence(added):
    return {
        'post': None,
        'did': None,
        'title': added['title'],
        'summary': added['summary'],
        'entries': [],
        'omitted': [],
    }


def build_manifest():
    posts = load_posts()
    additions = json.loads(ADDITIONS_PATH.read_text(encoding='utf-8'))
    by_title = {title_key(p['title']): slug for slug, p in posts.items()}
    dids = json.loads(DIDS_PATH.read_text(encoding='utf-8'))

    unlisted = sorted(s for s in posts if s.endswith('-sequence') and s not in SEQUENCES)
    if unlisted:
        sys.exit(f'sequence posts missing from SEQUENCES: {unlisted}')

    unknown = sorted(s for s in additions if s not in SEQUENCES)
    if unknown:
        sys.exit(f'{ADDITIONS_PATH}: sequences missing from SEQUENCES: {unknown}')

    sequences = []
    for slug in SEQUENCES:
        added = additions.get(slug, {'parts': []})
        seq = build_sequence(slug, posts, by_title, dids) if slug in posts else build_added_sequence(added)
        add_members(seq['entries'], added['parts'], posts, dids)
        sequences.append(seq)

    manifest = {
        'parent': {'did': None, 'title': PARENT_TITLE, 'summary': PARENT_SUMMARY},
        'sequences': sequences,
    }
    if MANIFEST_PATH.exists():
        old = load_manifest()
        published = {s['title']: s['did'] for s in old['sequences']}
        manifest['parent']['did'] = old['parent']['did']
        for seq in manifest['sequences']:
            seq['did'] = published.get(seq['title'])
    return manifest


def load_manifest():
    return json.loads(MANIFEST_PATH.read_text(encoding='utf-8'))


def dump_manifest(manifest):
    return json.dumps(manifest, ensure_ascii=False, indent=2) + '\n'


def member_dids(entries):
    for entry in entries:
        if 'did' in entry:
            yield entry['did']
        yield from member_dids(entry.get('entries', []))


def request(method, url, payload=None, text=None):
    """Call the node, waiting while the registry's queue is full."""
    data = text if text is not None else (None if payload is None else json.dumps(payload))
    headers = {'Content-Type': 'text/plain' if text is not None else 'application/json'}
    if url.startswith(KEYMASTER):
        headers['X-Archon-Admin-Key'] = os.environ['ARCHON_ADMIN_API_KEY']
    for _ in range(40):
        req = urllib.request.Request(url, method=method, headers=headers,
                                     data=None if data is None else data.encode())
        try:
            with urllib.request.urlopen(req, timeout=120) as resp:
                return resp.read().decode()
        except urllib.error.HTTPError as err:
            detail = err.read().decode()[:300]
            # The node delists a registry while its queue is full, with
            # different wording for creates and edits.
            if REGISTRY in detail and ('does not support' in detail or 'not supported' in detail):
                print(f'   {REGISTRY} queue is full, waiting 2 minutes...', flush=True)
                time.sleep(120)
                continue
            sys.exit(f'{method} {url}: HTTP {err.code} {detail}')
    sys.exit(f'{REGISTRY} queue is still full; rerun later')


def resolve_did(did):
    return json.loads(request('GET', f'{GATEKEEPER}/did/{did}'))


def require_lab_identity():
    if not os.environ.get('ARCHON_ADMIN_API_KEY'):
        sys.exit('ARCHON_ADMIN_API_KEY is not set')
    current = json.loads(request('GET', f'{KEYMASTER}/ids/current')).get('current')
    if current != LAB_NAME:
        sys.exit(f'current identity is {current!r}, not {LAB_NAME!r}')


def save_collection(collection, entries, write):
    """Create the collection, or update it if it differs. Returns what was done,
    or without `write` what would be."""
    live = resolve_did(collection['did'])['didDocumentData']['memeplex'] if collection['did'] else {}
    text = json.dumps({'collection': 1, 'entries': entries}, ensure_ascii=False)
    fields = {k: collection[k] for k in ('title', 'subtitle', 'summary') if collection.get(k)}
    if live and all(live.get(k) == v for k, v in fields.items()):
        if json.loads(request('GET', f"{GATEKEEPER}/ipfs/text/{live['content']['cid']}"))['entries'] == entries:
            return 'published'
    if not write:
        return 'to update' if live else 'to create'

    # The keymaster's memeplex route refuses collections: the document is
    # stored first, then the object that refers to it is written as an asset.
    cid = request('POST', f'{GATEKEEPER}/ipfs/text', text=text).strip()
    memeplex = {'v': 1, 'kind': 'collection', 'author': LAB_DID, **live, **fields,
                'content': {'cid': cid, 'type': 'application/json', 'bytes': len(text.encode())}}
    if live:
        write_asset(collection['did'], memeplex)
        return 'updated'
    created = json.loads(request('POST', f'{KEYMASTER}/assets',
                                 {'data': {'memeplex': memeplex}, 'options': {'registry': REGISTRY}}))
    collection['did'] = created['did'] if isinstance(created, dict) else created
    return 'created'


def write_asset(did, memeplex):
    result = json.loads(request('PUT', f'{KEYMASTER}/assets/{did}', {'data': {'memeplex': memeplex}}))
    if not result.get('ok'):
        sys.exit(f'{did}: update was not accepted: {result}')


def cmd_build(args):
    manifest = build_manifest()
    MANIFEST_PATH.write_text(dump_manifest(manifest), encoding='utf-8')
    for seq in manifest['sequences']:
        print(f"{len(list(member_dids(seq['entries']))):4}  {seq['title']}")
        for link in seq['omitted']:
            print(f"      omitted, no such post: {link['title']} ({link['href']})")


def cmd_check(args):
    if not MANIFEST_PATH.exists() or MANIFEST_PATH.read_text(encoding='utf-8') != dump_manifest(build_manifest()):
        sys.exit(f'{MANIFEST_PATH} is out of date; run: python3 memeplex-sequences.py build')
    print(f'{MANIFEST_PATH} is up to date')


def cmd_publish(args):
    cmd_check(args)
    manifest = load_manifest()
    if args.live:
        require_lab_identity()

    def publish(collection, entries):
        done = save_collection(collection, entries, args.live)
        if args.live:
            MANIFEST_PATH.write_text(dump_manifest(manifest), encoding='utf-8')
        print(f"{done:10} {collection['title']}  {collection['did'] or ''}", flush=True)

    for seq in manifest['sequences']:
        publish(seq, seq['entries'])
    publish(manifest['parent'],
            [{'did': seq['did'], 'title': seq['title']} for seq in manifest['sequences']])


def cmd_link(args):
    manifest = load_manifest()
    parent = manifest['parent']['did']
    if not parent or not all(seq['did'] for seq in manifest['sequences']):
        sys.exit('publish the collections first')
    if args.live:
        require_lab_identity()

    # One edit per post, even for a post in several sequences.
    collections_of = {seq['did']: [parent] for seq in manifest['sequences']}
    for seq in manifest['sequences']:
        for did in member_dids(seq['entries']):
            collections_of.setdefault(did, []).append(seq['did'])
    versions = {did: resolve_did(did)['didDocumentMetadata']['versionId']
                for did in {c for cs in collections_of.values() for c in cs}}

    pending = 0
    for did, collections in collections_of.items():
        memeplex = resolve_did(did)['didDocumentData']['memeplex']
        relations = memeplex.get('relations', [])
        linked = {r['target'] for r in relations if r['relation'] == 'part-of'}
        missing = [c for c in collections if c not in linked]
        if not missing:
            continue
        if args.limit is not None and pending >= args.limit:
            print(f'stopped at the limit of {args.limit}')
            return
        pending += 1
        if args.live:
            relations = relations + [
                {'relation': 'part-of', 'target': c, 'targetVersion': versions[c]} for c in missing]
            if memeplex['kind'] == 'collection':
                write_asset(did, {**memeplex, 'relations': relations})
            else:
                body = request('GET', f"{GATEKEEPER}/ipfs/text/{memeplex['content']['cid']}")
                obj = {k: v for k, v in memeplex.items() if k not in ('v', 'author', 'content', 'grant')}
                obj['relations'] = relations
                request('PUT', f'{KEYMASTER}/memeplex/objects/{did}',
                        {'object': obj, 'options': {'body': body}})
        print(f"{'linked' if args.live else 'to link'}  {memeplex['title']} (+{len(missing)})", flush=True)
    print(f"{pending} member(s) {'linked' if args.live else 'to link'}")


def main():
    parser = argparse.ArgumentParser(description='Memeplex collections for the blog sequences')
    commands = parser.add_subparsers(dest='command', required=True)
    commands.add_parser('build').set_defaults(run=cmd_build)
    commands.add_parser('check').set_defaults(run=cmd_check)
    publish = commands.add_parser('publish')
    publish.add_argument('--live', action='store_true')
    publish.set_defaults(run=cmd_publish)
    link = commands.add_parser('link')
    link.add_argument('--live', action='store_true')
    link.add_argument('--limit', type=int)
    link.set_defaults(run=cmd_link)
    args = parser.parse_args()
    args.run(args)


if __name__ == '__main__':
    main()
