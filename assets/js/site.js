// Day and night toggle.
const root = document.documentElement;
const toggle = document.querySelector(".theme-toggle");
toggle.hidden = false;
toggle.addEventListener("click", () => {
  const theme = root.dataset.theme === "dark" ? "light" : "dark";
  root.dataset.theme = theme;
  localStorage.setItem("theme", theme);
});

// Follow the system setting until the visitor picks a theme.
matchMedia("(prefers-color-scheme: dark)").addEventListener("change", (event) => {
  if (!localStorage.getItem("theme")) root.dataset.theme = event.matches ? "dark" : "light";
});

// Load video players only when asked for. Without JS the link opens the video's own page.
for (const link of document.querySelectorAll("a.video")) {
  link.addEventListener("click", (event) => {
    if (event.ctrlKey || event.metaKey || event.shiftKey) return;
    event.preventDefault();
    const player = document.createElement("iframe");
    player.className = "video";
    player.src = link.dataset.embed;
    player.title = link.getAttribute("aria-label");
    player.allow = "autoplay; fullscreen; picture-in-picture";
    player.referrerPolicy = "strict-origin-when-cross-origin";
    link.replaceWith(player);
    player.focus();
  });
}
