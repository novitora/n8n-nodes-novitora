// What n8n asks of a package it verifies, and what must never change once people use it.
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { test } from 'node:test';

const read = (path) => readFileSync(new URL(`../${path}`, import.meta.url), 'utf8');
const pkg = JSON.parse(read('package.json'));

test('the name stays: a new one would be a new package, and workflows name nodes by it', () => {
	assert.equal(pkg.name, '@novitora/n8n-nodes-novitora');
	assert.ok(pkg.keywords.includes('n8n-community-node-package'));
	assert.equal(pkg.license, 'MIT');
	assert.equal(pkg.repository.url, 'git+https://github.com/novitora/n8n-nodes-novitora.git');
});

test('nothing is installed or run beside the node itself', () => {
	assert.equal(pkg.dependencies, undefined);
	assert.equal(pkg.overrides, undefined);
	assert.deepEqual(pkg.peerDependencies, { 'n8n-workflow': '*' });
	for (const script of ['preinstall', 'install', 'postinstall', 'prepare']) {
		assert.equal(pkg.scripts[script], undefined, script);
	}
});

test("with a node, the lint rules are n8n's own", () => {
	if (pkg.n8n.nodes.length === 0) return;
	assert.equal(pkg.n8n.strict, true);
	assert.match(read('eslint.config.mjs'), /^export default config;$/m);
	assert.doesNotMatch(read('eslint.config.mjs'), /'off'/);
});
