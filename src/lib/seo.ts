import { useEffect } from 'react';
import { SITE_URL, BRAND } from '@/data/seo';

const ENV_SITE = (import.meta.env.VITE_SITE_URL as string | undefined) || '';
// Always use the main site URL; ignore any *.vercel.app address.
const SITE = (ENV_SITE && !ENV_SITE.includes('vercel.app') ? ENV_SITE : SITE_URL).replace(/\/$/, '');

function setMeta(attr: 'name' | 'property', key: string, content: string) {
  let el = document.head.querySelector<HTMLMetaElement>(`meta[${attr}="${key}"]`);
  if (!el) { el = document.createElement('meta'); el.setAttribute(attr, key); document.head.appendChild(el); }
  el.setAttribute('content', content);
}

function setJsonLd(data: object | null) {
  const id = 'page-jsonld';
  document.getElementById(id)?.remove();
  if (!data) return;
  const s = document.createElement('script');
  s.type = 'application/ld+json';
  s.id = id;
  s.text = JSON.stringify(data);
  document.head.appendChild(s);
}

interface Opts { noindex?: boolean; keywords?: string[]; jsonLd?: object | null }

/** Sets the title, description, keywords, canonical URL, Open Graph/Twitter tags and optional JSON-LD for the current page. */
export function usePageMeta(title: string, description: string, opts: Opts = {}) {
  const kw = (opts.keywords ?? []).join(', ');
  const ld = opts.jsonLd ? JSON.stringify(opts.jsonLd) : '';
  useEffect(() => {
    const full = title.includes(BRAND) ? title : `${title} | ${BRAND}`;
    const url = SITE + window.location.pathname.replace(/(.)\/$/, '$1');
    document.title = full;
    setMeta('name', 'description', description);
    setMeta('name', 'keywords', kw);
    setMeta('property', 'og:title', full);
    setMeta('property', 'og:description', description);
    setMeta('property', 'og:type', 'website');
    setMeta('property', 'og:site_name', BRAND);
    setMeta('property', 'og:locale', 'en_IN');
    setMeta('property', 'og:url', url);
    setMeta('property', 'og:image', SITE + '/og-image.png');
    setMeta('name', 'twitter:card', 'summary_large_image');
    setMeta('name', 'twitter:title', full);
    setMeta('name', 'twitter:description', description);
    setMeta('name', 'twitter:image', SITE + '/og-image.png');
    setMeta('name', 'robots', opts.noindex ? 'noindex, nofollow' : 'index, follow');
    let link = document.head.querySelector<HTMLLinkElement>('link[rel="canonical"]');
    if (!link) { link = document.createElement('link'); link.rel = 'canonical'; document.head.appendChild(link); }
    link.href = url;
    setJsonLd(ld ? JSON.parse(ld) : null);
  }, [title, description, opts.noindex, kw, ld]);
}
