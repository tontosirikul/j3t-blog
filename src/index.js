// Apps that are still hosted on Vercel but shown under wachitorico.me/app/.
const APPS = {
  "/app/travel-wrapper": "https://our-trips-globe.vercel.app",
  "/app/bouquet-maker": "https://bouquet-maker-opal.vercel.app",
};

export default {
  async fetch(request, env) {
    const url = new URL(request.url);
    for (const [path, origin] of Object.entries(APPS)) {
      if (url.pathname === path || url.pathname.startsWith(path + "/")) {
        const target = new URL(url.pathname + url.search, origin);
        return fetch(new Request(target, request), { redirect: "manual" });
      }
    }
    return env.ASSETS.fetch(request);
  },
};
