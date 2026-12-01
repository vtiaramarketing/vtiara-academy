// Writes public/sitemap.xml (and the Sitemap line in robots.txt) from VITE_SITE_URL + the seeded course list.
// Runs automatically before `npm run build`. Without VITE_SITE_URL it skips, so no wrong URLs are published.
import { readFileSync, writeFileSync, existsSync } from 'node:fs';

const env = { ...process.env };
for (const f of ['.env.production.local', '.env.production', '.env.local', '.env']) {
  if (!existsSync(f)) continue;
  for (const line of readFileSync(f, 'utf8').split('\n')) {
    const m = line.match(/^\s*([A-Z0-9_]+)\s*=\s*(.*)\s*$/);
    if (m && env[m[1]] === undefined) env[m[1]] = m[2].replace(/^["']|["']$/g, '');
  }
}
const main = 'https://academy.vtiaraclinic.com';
// Only the main site URL is ever published; any *.vercel.app value is ignored.
const site = (env.VITE_SITE_URL && !env.VITE_SITE_URL.includes('vercel.app') ? env.VITE_SITE_URL : main).replace(/\/$/, '');

const content = JSON.parse(readFileSync('src/data/content.json', 'utf8'));
const courses = content.courses.filter((c) => c.status !== 'draft' && c.status !== 'archived');
// [path, changefreq, priority]
const pages = [
  ['/', 'weekly', '1.0'], ['/courses', 'weekly', '0.9'],
  ...courses.map((c) => [`/courses/${c.slug}`, 'monthly', c.slug === 'common-core' ? '0.9' : c.duration_hours ? '0.8' : '0.5']),
  ['/enquire', 'monthly', '0.7'], ['/verify', 'yearly', '0.4'],
  ['/privacy', 'yearly', '0.3'], ['/terms', 'yearly', '0.3'], ['/certificate-terms', 'yearly', '0.3'],
];
const paths = pages.map((p) => p[0]);
const today = new Date().toISOString().slice(0, 10);
const xml = `<?xml version="1.0" encoding="UTF-8"?>\n<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">\n${pages.map(([p, f, pr]) => `  <url><loc>${site}${p}</loc><lastmod>${today}</lastmod><changefreq>${f}</changefreq><priority>${pr}</priority></url>`).join('\n')}\n</urlset>\n`;
writeFileSync('public/sitemap.xml', xml);
const robots = readFileSync('public/robots.txt', 'utf8').replace(/^Sitemap:.*$/m, `Sitemap: ${site}/sitemap.xml`);
writeFileSync('public/robots.txt', robots);
console.log(`[sitemap] ${paths.length} URLs written for ${site}`);
