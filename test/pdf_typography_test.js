const assert = require("node:assert/strict");
const { execFileSync } = require("node:child_process");
const fs = require("node:fs");
const os = require("node:os");
const path = require("node:path");

const repository = path.resolve(__dirname, "..");
const approvedMicrobiotixCopy = [
  "Analyze bacterial and phage genomes; compare receptor-binding proteins by sequence and structure.",
  "Designed and built a genome database with a web interface, access control and links from analysis results to their source files.",
  "Built a receptor-binding protein reference database and prediction tools; contribute to cocktail selection software and provide technical support.",
];
const approvedIntroduction = [
  "Bioinformatics Scientist · Phage Genomics · Protein Analysis · AI-Agent Engineering",
  "I am a bioinformatics scientist with more than six years of experience in applied genomics. I trained in biotechnology and medical science, studied allergic inflammation at the bench, and went on to lead a bioinformatics team delivering NGS analysis. At MicrobiotiX I now work on bacteriophages: I analyze their genomes, compare receptor-binding proteins by sequence and structure, and build the databases that support both.",
  "My work covers microbial genomes, microbiomes, transcriptomes and human single-cell data. Because I have worked as an experimentalist, an analyst, a team lead and a developer, I can take a project from the biological question to software that other researchers can use.",
  "I also engineer the AI agents I work with. I write the specification and the acceptance tests, agents carry out much of the implementation, and I check the results against independent evidence before I rely on them.",
];
// The web pages carry their own approved copy (2026-12-29 redesign, plan v2); the PDFs keep theirs until they are realigned.
const approvedWebCopy = {
  "_pages/about.md": [
    "I analyze phage genomes at MicrobiotiX and build the software that work needs.",
    "I started at the bench, studying allergic inflammation, and moved into genomics in 2020.",
    "At Sanigen I was the bioinformatics team lead, running NGS analysis for microbial genomes and microbiomes.",
    "I am an author on seven papers and a joint inventor on two granted patents, one of them granted in Korea, Japan and Europe.",
  ],
  "_data/cv.yml": ["Bioinformatics scientist working on phage genomes and analysis software"],
};
for (const [file, sentences] of Object.entries(approvedWebCopy)) {
  const source = fs.readFileSync(path.join(repository, file), "utf8");
  for (const sentence of sentences) assert.ok(source.includes(sentence), `${file}: approved copy missing: ${sentence}`);
}
for (const file of ["docs/pdf-source/resume.typ", "docs/pdf-source/portfolio.typ"]) {
  const source = fs.readFileSync(path.join(repository, file), "utf8");
  for (const sentence of approvedIntroduction) assert.ok(source.includes(sentence), `${file}: approved introduction missing`);
}
for (const [file, start, end] of [
  ["docs/pdf-source/resume.typ", '#role("MicrobiotiX"', '#role("Wittgenbio"'],
  ["_data/cv.yml", "- company: MicrobiotiX", "- company: Wittgenbio"],
]) {
  const source = fs.readFileSync(path.join(repository, file), "utf8");
  const first = source.indexOf(start);
  const last = source.indexOf(end, first + start.length);
  assert.ok(first >= 0 && last > first, `${file}: company boundaries missing`);
  const company = source.slice(first, last);
  for (const sentence of approvedMicrobiotixCopy) {
    assert.ok(company.includes(sentence), `${file}: approved MicrobiotiX responsibility missing`);
  }
  assert.ok(
    !/Phagogram|phagefinder|phagekit|ktyper|curated 7,?759|7,?759 curated|442 K-types/i.test(company),
    `${file}: excluded internal names or imprecise artifact-count claims`
  );
}
assert.ok(
  !/Phagogram|phagefinder|phagekit|ktyper|7,?759|442 K-types/i.test(fs.readFileSync(path.join(repository, "docs/pdf-source/portfolio.typ"), "utf8")),
  "docs/pdf-source/portfolio.typ: excluded internal names or withheld results"
);
const approvedWittgenCopy = [
  "Built a colorectal cancer (CRC) single-cell atlas from public studies: standardized metadata, integrated the studies and annotated cell types.",
  "Carried out CRC marker discovery: compared tumor and normal-tissue expression and prepared a table of marker candidates.",
];
for (const file of ["docs/pdf-source/resume.typ", "_data/cv.yml"]) {
  const source = fs.readFileSync(path.join(repository, file), "utf8");
  for (const sentence of approvedWittgenCopy) assert.ok(source.includes(sentence), `${file}: approved Wittgenbio responsibility missing`);
}
// The resume and the CV carry the copy corrected on 2026-12-29 (fact fix on the 2023.01 evaluation,
// plus the Sanigen flow and the yearly volume); portfolio.typ is the superseded 10-page source and keeps its own.
const approvedSanigenLegacy = [
  "Managed NGS analysis services and the bioinformatics team; performed genomics, microbiome and transcriptome analyses.",
  "Automated analysis workflows and reports and contributed to marker and panel research.",
  "Provided technical support to clients and internal researchers and operated analysis infrastructure.",
  "Contributed to the technology-special listing task force and prepared technical-evaluation and listing-review materials.",
];
const approvedSanigenCurrent = [
  "Marker discovery by pan-genome comparison, primer design with in silico dimer and hairpin checks, and an NGS pipeline that calls each marker from raw reads",
  "Managed NGS analysis services and the bioinformatics team",
  "more than 300 analyses a year from request to reviewed report",
  "Automated analysis workflows and reports and contributed to marker and panel research.",
  "Provided technical support to clients and internal researchers and operated analysis infrastructure.",
  "One of three team leads who wrote the technical-evaluation material for the technology-special listing",
  "the evaluation of 2023.01 covered the company's technology as a whole",
];
for (const [file, start, end, sentences, bullets] of [
  ["docs/pdf-source/resume.typ", '#role("Sanigen"', "\n])", approvedSanigenCurrent, 5],
  ["docs/pdf-source/portfolio.typ", '#section("RESPONSIBILITIES AT SANIGEN")', '#section("HOW I RAN THE SERVICE")', approvedSanigenLegacy, 4],
  ["_data/cv.yml", "- company: Sanigen", "\n    Education:", approvedSanigenCurrent, 5],
]) {
  const source = fs.readFileSync(path.join(repository, file), "utf8");
  const first = source.indexOf(start);
  const last = source.indexOf(end, first + start.length);
  assert.ok(first >= 0 && last > first, `${file}: Sanigen boundaries missing`);
  const company = source.slice(first, last);
  for (const sentence of sentences) {
    assert.ok(company.includes(sentence), `${file}: approved Sanigen responsibility missing: ${sentence}`);
  }
  assert.equal(company.match(/^\s*- (?!company:)/gm)?.length, bullets, `${file}: preserve all responsibility themes`);
  assert.ok(!/Nextflow|five-person|three-person|direct reports/i.test(company), `${file}: unsupported tooling or staffing qualifier`);
  assert.ok(!/A and A/i.test(company), `${file}: the 2023.01 evaluation must not be stated as a panel result`);
}
for (const file of ["docs/pdf-source/resume.typ", "docs/pdf-source/portfolio.typ", "_data/cv.yml"]) {
  assert.ok(
    fs
      .readFileSync(path.join(repository, file), "utf8")
      .includes("Concurrent role alongside employment at MicrobiotiX (approximately three months)."),
    `${file}: concurrent role metadata missing`
  );
}
const temporary = fs.mkdtempSync(path.join(os.tmpdir(), "portfolio-pdf-test-"));

try {
  for (const [document, expectedPages] of [
    ["resume", 2],
    ["portfolio", 10],
  ]) {
    const output = path.join(temporary, `${document}.pdf`);
    execFileSync("typst", ["compile", "--root", repository, path.join(repository, "docs/pdf-source", `${document}.typ`), output]);
    const pdf = fs.readFileSync(output).toString("latin1");
    assert.ok(/\/BaseFont\s*\/[^\s/]*HelveticaNeue/.test(pdf), `${document}: the configured font must reach the PDF`);
    assert.ok(!/\/BaseFont\s*\/[^\s/]*LibertinusSerif/.test(pdf), `${document}: unintended default serif font`);
    const info = execFileSync("pdfinfo", [output], { encoding: "utf8" });
    const pages = Number(info.match(/^Pages:\s+(\d+)/m)?.[1]);
    assert.equal(pages, expectedPages, `${document}: unexpected page count`);
    console.log(`${document}: Helvetica Neue embedded; ${pages} pages`);
  }
} finally {
  fs.rmSync(temporary, { recursive: true, force: true });
}
