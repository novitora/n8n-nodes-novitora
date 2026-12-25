# Novitora for n8n

The source of the [n8n](https://n8n.io) community node for [Novitora](https://novitora.com/?utm_source=github&utm_medium=referral&utm_campaign=n8n), which converts, compresses and cleans up files: documents, PDFs, images, audio, video and e-books.

**Nothing is released yet.** This repository holds the package and its checks; the nodes come next. Until then, n8n's HTTP Request node works with the [Novitora API](https://novitora.com/docs/api?utm_source=github&utm_medium=referral&utm_campaign=n8n).

## Work on it

Node.js 24.

```sh
npm ci --ignore-scripts
npm run lint
npm test
npm run build
```

Contributions: [CONTRIBUTING.md](CONTRIBUTING.md). A security hole: privately, as [SECURITY.md](SECURITY.md) says. Other platforms: [novitora/integrations](https://github.com/novitora/integrations).

## Licence

[MIT](LICENSE). The Novitora service, its API, name and logos are not part of it ([NOTICE](NOTICE)).
