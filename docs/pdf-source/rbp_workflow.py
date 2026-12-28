"""Draw the RBP and phage-genomics schematics: generic shapes only, no real sequences, structures or names.

Run from the repository root: python3 docs/pdf-source/rbp_workflow.py
Writes two theme-aware web versions and one PDF version of each.
"""
import math
import random

WEB = {k: f"var(--rbp-{k})" for k in ("a", "b", "c", "ink", "soft", "card", "line")}
PDF = dict(a="#087f8c", b="#18324b", c="#d9822b", ink="#18324b", soft="#b9c8ce", card="#f4f8f9", line="#d7e0e3")


def polar(r, deg):
    t = math.radians(deg)
    return r * math.cos(t), r * math.sin(t)


def arc(r, a0, a1, color, width, extra=""):
    (x0, y0), (x1, y1) = polar(r, a0), polar(r, a1)
    large = int(a1 - a0 > 180)
    return f'<path d="M{x0:.1f} {y0:.1f}A{r} {r} 0 {large} 1 {x1:.1f} {y1:.1f}" fill="none" stroke="{color}" stroke-width="{width}" {extra}/>'


def genomes(c):
    """One annotated genome ring with two further genomes behind it."""
    out = []
    for x, y, r, start in ((-50, -36, 21, 200), (52, 38, 21, 10)):
        ring = f'<circle r="{r}" fill="none" stroke="{c["soft"]}" stroke-width="6"/>' + arc(r, start, start + 60, c["a"], 6)
        out.append(f'<g transform="translate({x} {y})">{ring}</g>')
    out.append(f'<circle r="50" fill="{c["card"]}"/><circle r="43" fill="none" stroke="{c["soft"]}" stroke-width="1.5"/>')
    genes = [(-86, -44, "b"), (-38, -14, "b"), (-8, 34, "soft"), (40, 62, "b"), (68, 122, "soft"), (128, 150, "b"), (156, 206, "a"), (212, 236, "c"), (242, 268, "soft")]
    out += [arc(43, s, e, c[k], 11) for s, e, k in genes]
    rng = random.Random(4)
    for i in range(60):
        r1 = 27 + 6 * math.sin(i / 60 * 4 * math.pi) + rng.uniform(-2.5, 2.5)
        (x0, y0), (x1, y1) = polar(22, i * 6), polar(r1, i * 6)
        out.append(f'<path d="M{x0:.1f} {y0:.1f}L{x1:.1f} {y1:.1f}" stroke="{c["a"]}" stroke-width="1.6" opacity=".55"/>')
    return "".join(out)


def sequences(c):
    """Protein sequences as rows of residue-like cells, without letters."""
    rng = random.Random(11)
    out = []
    for row, n in enumerate((17, 14, 17, 12, 15)):
        y = -48 + row * 21
        for i in range(n):
            k = rng.choice(("a", "a", "b", "soft", "soft", "c"))
            out.append(f'<rect x="{-68 + i * 8}" y="{y}" width="6.6" height="13" rx="2" fill="{c[k]}"/>')
    return "".join(out)


def homology(c):
    """Three aligned bars with match lines and a conservation profile."""
    rng = random.Random(3)
    out = []
    bars = ((-68, 136, "a"), (-58, 118, "b"), (-68, 126, "a"))
    for i, (x, w, k) in enumerate(bars):
        out.append(f'<rect x="{x}" y="{-46 + i * 25}" width="{w}" height="10" rx="5" fill="{c[k]}"/>')
    for gap in range(2):
        for i in range(19):
            if rng.random() < 0.72:
                x = -52 + i * 5.6
                out.append(f'<path d="M{x:.1f} {-34 + gap * 25}v11" stroke="{c["soft"]}" stroke-width="2"/>')
    for i in range(22):
        h = 6 + 18 * abs(math.sin(i * 0.42)) * rng.uniform(0.6, 1)
        out.append(f'<rect x="{-66 + i * 6}" y="{46 - h:.1f}" width="4.4" height="{h:.1f}" rx="1" fill="{c["c"]}"/>')
    return "".join(out)


def fold(c, color, back):
    """A generic fold: one helix, two strands and the loops that join them."""
    x0, turn, turns = -58, 15, 4
    helix_back, helix_front = [], []
    for i in range(turns):
        x = x0 + i * turn
        helix_back.append(f'<path d="M{x + 7} -34L{x + 14} -34L{x + 22} -6L{x + 15} -6Z" fill="{back}"/>')
        helix_front.append(f'<path d="M{x} -6C{x + 1} -20 {x + 3} -34 {x + 7} -34L{x + 14} -34C{x + 10} -34 {x + 8} -20 {x + 7} -6Z" fill="{color}"/>')
    loop = 'fill="none" stroke-width="3.5" stroke-linecap="round" stroke-linejoin="round"'
    loops = f'<path d="M8 -6C26 -2 20 -40 44 -34C62 -29 64 -4 52 8" stroke="{back}" {loop}/><path d="M-52 18C-72 20 -70 40 -50 38" stroke="{back}" {loop}/>'
    strands = f'<path d="M52 3L52 13C24 9 -4 21 -34 20L-34 27L-54 16L-34 6L-34 12C-4 12 22 -1 52 3Z" fill="{color}"/>'
    strands += f'<path d="M-50 33L-50 43C-22 47 4 33 34 37L34 44L54 32L34 23L34 29C4 25 -22 39 -50 33Z" fill="{color}"/>'
    return loops + "".join(helix_back) + "".join(helix_front) + strands


def structure(c):
    """Two folds laid over each other."""
    ghost = f'<g transform="translate(7 -9) rotate(-5)" opacity=".38">{fold(c, c["c"], c["c"])}</g>'
    return ghost + fold(c, c["a"], c["b"])


def network(c):
    """Three groups of related proteins and the links between them."""
    rng = random.Random(8)
    nodes, edges = [], []
    for gx, gy, n, r, k in ((-36, -22, 7, 23, "a"), (38, -26, 6, 19, "b"), (8, 34, 6, 19, "c")):
        pts = [(gx, gy, 8)]
        for i in range(n):
            dx, dy = polar(r, i * 360 / n + rng.uniform(-12, 12))
            pts.append((gx + dx, gy + dy, rng.choice((4, 5, 6))))
        edges += [(pts[0], p, 2) for p in pts[1:]]
        edges += [(pts[i], pts[i + 1], 1.3) for i in range(1, n) if rng.random() < 0.7]
        nodes.append((k, pts))
    hubs = [p[0] for _, p in nodes]
    edges += [(hubs[0], hubs[1], 1.3), (hubs[1], hubs[2], 1.3), (hubs[0], hubs[2], 1.3)]
    out = [f'<path d="M{p[0]:.1f} {p[1]:.1f}L{q[0]:.1f} {q[1]:.1f}" stroke="{c["soft"]}" stroke-width="{w}"/>' for p, q, w in edges]
    for k, pts in nodes:
        out += [f'<circle cx="{x:.1f}" cy="{y:.1f}" r="{r}" fill="{c[k]}" stroke="{c["card"]}" stroke-width="1.5"/>' for x, y, r in pts]
    return "".join(out)


def database(c):
    """A three-tier cylinder; each tier holds sequence-like records."""
    rng = random.Random(5)
    out = []
    for i in (2, 1, 0):
        y = -36 + i * 28
        out.append(f'<path d="M-50 {y}v24a50 13 0 0 0 100 0v-24Z" fill="{c["a"]}" stroke="{c["card"]}" stroke-width="2.5"/>')
        for j in range(9):
            x = -36 + j * 8
            dy = 13 * math.sqrt(1 - ((x + 3) / 50) ** 2)
            out.append(f'<rect x="{x}" y="{y + dy + 6:.1f}" width="6" height="9" rx="1.5" fill="{c["card"]}" opacity="{rng.choice((0.35, 0.6, 0.95))}"/>')
    out.append(f'<ellipse cy="-36" rx="50" ry="13" fill="{c["b"]}" stroke="{c["card"]}" stroke-width="2.5"/>')
    return "".join(out)


def bacteria(c):
    """Two rod-shaped cells, each with a looped chromosome."""
    out = []
    for x, y, turn, s in ((-14, -14, -24, 1), (24, 30, -24, 0.72)):
        cell = f'<rect x="-50" y="-22" width="100" height="44" rx="22" fill="{c["card"]}" stroke="{c["a"]}" stroke-width="6"/>'
        loop = f'<path d="M-32 0C-32 -18 -12 -12 -4 -4S14 -16 24 -10S34 12 20 10S4 2 -6 8S-32 16 -32 0Z" fill="none" stroke="{c["b"]}" stroke-width="4"/>'
        hairs = "".join(f'<path d="M{i} {s1 * 25}v{s1 * 9}" stroke="{c["soft"]}" stroke-width="3" stroke-linecap="round"/>' for i in (-24, -8, 8, 24) for s1 in (-1, 1))
        out.append(f'<g transform="translate({x} {y}) rotate({turn}) scale({s})">{hairs}{cell}{loop}</g>')
    return "".join(out)


def annotation(c):
    """A quality profile above a line of annotated genes."""
    rng = random.Random(6)
    out = []
    for i in range(22):
        h = 20 + 14 * math.sin(i * 0.5) + rng.uniform(-4, 4)
        out.append(f'<rect x="{-66 + i * 6}" y="{-6 - h:.1f}" width="4.4" height="{h:.1f}" rx="1" fill="{c["soft"]}"/>')
    out.append(f'<path d="M-68 24H68" stroke="{c["soft"]}" stroke-width="3"/>')
    for x, w, k in ((-66, 34, "a"), (-28, 24, "b"), (0, 38, "a"), (42, 26, "c")):
        out.append(f'<path d="M{x} 14H{x + w - 9}L{x + w} 24L{x + w - 9} 34H{x}Z" fill="{c[k]}"/>')
    return "".join(out)


STEPS = [
    (genomes, ("Phage", "genomes")),
    (sequences, ("RBP", "sequences")),
    (homology, ("Sequence", "homology")),
    (structure, ("Structural", "similarity")),
    (network, ("Integrated", "comparison")),
    (database, ("RBP reference", "database")),
    (bacteria, ("Bacterial", "genomes")),
    (annotation, ("Quality checks", "and annotation")),
    (network, ("Evidence", "comparison")),
    (database, ("Reference", "database")),
]
LABEL = "Phage genomes, then RBP sequences, compared by sequence homology and by structural similarity, then an integrated comparison and an RBP reference database"

GENOMICS_LABEL = "Bacterial genomes and phage genomes, then quality checks and annotation, then evidence comparison and a reference database"


def card(c, step, x, y, w, h, gx, gy, tx, ty, scale=1.0):
    draw, lines = STEPS[step]
    out = f'<g class="rbp-card"><rect x="{x}" y="{y}" width="{w}" height="{h}" rx="14" fill="{c["card"]}" stroke="{c["line"]}" stroke-width="1.5"/>'
    out += f'<g transform="translate({x + gx} {y + gy}) scale({scale})">{draw(c)}</g>'
    for i, line in enumerate(lines):
        out += f'<text x="{x + tx}" y="{y + ty + i * 23}" text-anchor="middle" font-size="19" font-weight="700" fill="{c["ink"]}">{line}</text>'
    return out + "</g>"


def wire(c, d, tip, down=False):
    x, y = tip
    head = f"M{x} {y}l-8 -12h16Z" if down else f"M{x} {y}l-12 -8v16Z"
    return f'<path d="{d}" fill="none" stroke="{c["a"]}" stroke-width="3"/><path d="{head}" fill="{c["a"]}"/>'


def svg(w, h, body, cls, font, label=LABEL):
    return f'<svg class="{cls}" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {w} {h}" role="img" aria-label="{label}" font-family="{font}">{body}</svg>\n'


def wide(c, cls, font):
    w, gap, top, tall, mid = 178, 52, 85, 230, 200
    x = [1 + i * (w + gap) for i in range(5)]
    body = "".join(card(c, s, x[col], top, w, tall, w / 2, 88, w / 2, 183, 1.08) for s, col in ((0, 0), (1, 1), (4, 3), (5, 4)))
    body += card(c, 2, x[2], 1, w, 190, w / 2, 70, w / 2, 145) + card(c, 3, x[2], 209, w, 190, w / 2, 70, w / 2, 145)
    end = [v + w for v in x]
    for i in (0, 3):
        body += wire(c, f"M{end[i] + 4} {mid}H{x[i + 1] - 14}", (x[i + 1] - 4, mid))
    s, e, up, lo = end[1] + 4, x[2], 96, 304
    m = s + 18
    body += wire(c, f"M{s} {mid}H{m - 8}Q{m} {mid} {m} {mid - 8}V{up + 8}Q{m} {up} {m + 8} {up}H{e - 14}", (e - 4, up))
    body += wire(c, f"M{s} {mid}H{m - 8}Q{m} {mid} {m} {mid + 8}V{lo - 8}Q{m} {lo} {m + 8} {lo}H{e - 14}", (e - 4, lo))
    s, e = end[2] + 4, x[3]
    m = s + 18
    body += wire(c, f"M{s} {up}H{m - 8}Q{m} {up} {m} {up + 8}V{mid - 8}Q{m} {mid} {m + 8} {mid}H{e - 14}", (e - 4, mid))
    body += f'<path d="M{s} {lo}H{m - 8}Q{m} {lo} {m} {lo - 8}V{mid + 8}Q{m} {mid} {m + 8} {mid}" fill="none" stroke="{c["a"]}" stroke-width="3"/>'
    return svg(end[4] + 1, 400, body, cls, font)


def tall(c, cls, font):
    w, h, gap, half = 358, 150, 44, 170
    row = lambda s, y: card(c, s, 1, y, w, h, 100, h / 2, 262, h / 2 - 5)
    y1 = 1 + h + gap
    y2 = y1 + h + gap
    y3 = y2 + 190 + gap
    y4 = y3 + h + gap
    body = row(0, 1) + row(1, y1) + card(c, 2, 1, y2, half, 190, half / 2, 70, half / 2, 145) + card(c, 3, 189, y2, half, 190, half / 2, 70, half / 2, 145) + row(4, y3) + row(5, y4)
    for a, b in ((1 + h, y1), (y3 + h, y4)):
        body += wire(c, f"M180 {a + 4}V{b - 14}", (180, b - 4), True)
    a, b, l, r = y1 + h, y2, 86, 274
    m = a + 16
    for x, s in ((l, -1), (r, 1)):
        body += wire(c, f"M180 {a + 4}V{m - 6}Q180 {m} {180 + 6 * s} {m}H{x - 6 * s}Q{x} {m} {x} {m + 6}V{b - 14}", (x, b - 4), True)
    a, b = y2 + 190, y3
    m = a + 18
    for x, s in ((l, 1), (r, -1)):
        body += f'<path d="M{x} {a + 4}V{m - 6}Q{x} {m} {x + 6 * s} {m}H{180 - 6 * s}Q180 {m} 180 {m + 6}" fill="none" stroke="{c["a"]}" stroke-width="3"/>'
    body += wire(c, f"M180 {m + 5}V{b - 14}", (180, b - 4), True)
    return svg(360, y4 + h + 1, body, cls, font)


def genomics_wide(c, cls, font):
    w, gap, mid, up, lo = 220, 66, 200, 96, 304
    x = [1 + i * (w + gap) for i in range(4)]
    body = "".join(card(c, s, x[0], y, w, 190, w / 2, 64, w / 2, 147, 0.88) for s, y in ((6, 1), (0, 209)))
    body += "".join(card(c, s, x[i], 85, w, 230, w / 2, 88, w / 2, 183, 1.08) for s, i in ((7, 1), (8, 2), (9, 3)))
    s, e = x[0] + w + 4, x[1]
    m = s + 24
    body += wire(c, f"M{s} {up}H{m - 8}Q{m} {up} {m} {up + 8}V{mid - 8}Q{m} {mid} {m + 8} {mid}H{e - 14}", (e - 4, mid))
    body += f'<path d="M{s} {lo}H{m - 8}Q{m} {lo} {m} {lo - 8}V{mid + 8}Q{m} {mid} {m + 8} {mid}" fill="none" stroke="{c["a"]}" stroke-width="3"/>'
    for i in (1, 2):
        body += wire(c, f"M{x[i] + w + 4} {mid}H{x[i + 1] - 14}", (x[i + 1] - 4, mid))
    return svg(x[3] + w + 1, 400, body, cls, font, GENOMICS_LABEL)


def genomics_tall(c, cls, font):
    w, h, gap, half = 358, 150, 44, 170
    body = "".join(card(c, s, x, 1, half, 190, half / 2, 64, half / 2, 147, 0.88) for s, x in ((6, 1), (0, 189)))
    y = [191 + gap + i * (h + gap) for i in range(3)]
    body += "".join(card(c, s, 1, v, w, h, 100, h / 2, 262, h / 2 - 5) for s, v in zip((7, 8, 9), y))
    m = 191 + 18
    for x, s in ((86, 1), (274, -1)):
        body += f'<path d="M{x} 195V{m - 6}Q{x} {m} {x + 6 * s} {m}H{180 - 6 * s}Q180 {m} 180 {m + 6}" fill="none" stroke="{c["a"]}" stroke-width="3"/>'
    body += wire(c, f"M180 {m + 5}V{y[0] - 14}", (180, y[0] - 4), True)
    for i in (0, 1):
        body += wire(c, f"M180 {y[i] + h + 4}V{y[i + 1] - 14}", (180, y[i + 1] - 4), True)
    return svg(360, y[2] + h + 1, body, cls, font, GENOMICS_LABEL)


if __name__ == "__main__":
    for path, text in (
        ("_includes/figures/rbp-workflow-wide.svg", wide(WEB, "rbp-wide", "inherit")),
        ("_includes/figures/rbp-workflow-tall.svg", tall(WEB, "rbp-tall", "inherit")),
        ("docs/pdf-source/rbp-workflow.svg", wide(PDF, "rbp-wide", "Helvetica Neue")),
        ("_includes/figures/phage-genomics-wide.svg", genomics_wide(WEB, "rbp-wide", "inherit")),
        ("_includes/figures/phage-genomics-tall.svg", genomics_tall(WEB, "rbp-tall", "inherit")),
        ("docs/pdf-source/phage-genomics.svg", genomics_wide(PDF, "rbp-wide", "Helvetica Neue")),
    ):
        with open(path, "w") as handle:
            handle.write(text)
