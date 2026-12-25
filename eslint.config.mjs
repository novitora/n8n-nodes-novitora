import { config } from '@n8n/node-cli/eslint';

// n8n's rules refuse a package without a node, and the first one is not here yet. With it, this file becomes
// `export default config;` and `n8n.strict` in package.json true, as n8n's verification wants it;
// test/package.test.mjs says so.
export default [
	...config,
	{
		files: ['package.json'],
		rules: {
			'n8n-nodes-base/community-package-json-n8n-nodes-empty': 'off',
			'@n8n/community-nodes/n8n-object-validation': 'off',
		},
	},
];
