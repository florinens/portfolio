// ===== Skills slider =====
// To add or remove a skill, edit this list.
// Icons come from the Devicon library: https://devicon.dev
const DEVICON = "https://cdn.jsdelivr.net/gh/devicons/devicon@2.16.0/icons";

const skills = [
    { name: "Python",          icon: "icons/python.png" },
    { name: "Java",            icon: "icons/java.png" },
    { name: "Web Development", icon: "icons/web.png" },
    { name: "MySQL",           icon: "icons/mysql.png" },
    { name: "PHP",             icon: "icons/php.png" },
    { name: "Dr.Racket",       icon: "icons/racket.svg" },
];

(function buildSkillsSlider() {
    const root = document.getElementById("skills-slider");
    if (!root) return;

    root.innerHTML = `
        <div class="slider-row">
            <button type="button" class="slider-arrow prev" aria-label="Previous skills">&#8249;</button>
            <ul class="slider-track" tabindex="0" aria-label="Skills"></ul>
            <button type="button" class="slider-arrow next" aria-label="Next skills">&#8250;</button>
        </div>
        <input type="range" class="slider-bar" min="0" value="0" aria-label="Scroll through skills">
    `;

    const track = root.querySelector(".slider-track");
    const bar = root.querySelector(".slider-bar");
    const prev = root.querySelector(".prev");
    const next = root.querySelector(".next");

    // Create one card per skill
    skills.forEach(({ name, icon }) => {
        const card = document.createElement("li");
        card.className = "skill-card";

        const img = document.createElement("img");
        img.src = icon;
        img.alt = "";
        img.draggable = false;

        const label = document.createElement("span");
        label.textContent = name;

        card.append(img, label);
        track.appendChild(card);
    });

    // Keep the bar and arrows in step with the track
    function update() {
        const max = track.scrollWidth - track.clientWidth;
        bar.max = max;
        bar.value = track.scrollLeft;
        prev.disabled = track.scrollLeft <= 1;
        next.disabled = track.scrollLeft >= max - 1;
    }

    // Arrow buttons
    const step = () => track.clientWidth * 0.7;
    prev.addEventListener("click", () => track.scrollBy({ left: -step(), behavior: "smooth" }));
    next.addEventListener("click", () => track.scrollBy({ left: step(), behavior: "smooth" }));

    // Range slider
    bar.addEventListener("input", () => {
        track.classList.add("no-snap");
        track.scrollLeft = Number(bar.value);
    });
    bar.addEventListener("change", () => track.classList.remove("no-snap"));

    // Click and drag with a mouse (touch screens already swipe on their own)
    let dragging = false;
    let startX = 0;
    let startScroll = 0;

    track.addEventListener("pointerdown", (e) => {
        if (e.pointerType !== "mouse" || e.button !== 0) return;
        dragging = true;
        startX = e.clientX;
        startScroll = track.scrollLeft;
        track.classList.add("no-snap", "dragging");
        track.setPointerCapture(e.pointerId);
    });

    track.addEventListener("pointermove", (e) => {
        if (dragging) track.scrollLeft = startScroll - (e.clientX - startX);
    });

    function stopDragging() {
        dragging = false;
        track.classList.remove("no-snap", "dragging");
    }
    track.addEventListener("pointerup", stopDragging);
    track.addEventListener("pointercancel", stopDragging);

    track.addEventListener("scroll", update);
    new ResizeObserver(update).observe(track);
    update();
})();

// ===== Project folders =====
// Change the names and links to your own projects.
const projects = [
    { name: "SaljuStore website", link: "https://github.com/florinens/SaljuStore-Website" },
];

projects.forEach(({ name, link }) => {
    const item = document.createElement("li");
    const a = document.createElement("a");
    a.href = link;
    a.target = "_blank";
    a.rel = "noopener";

    const icon = document.createElement("span");
    icon.className = "folder-icon";

    a.append(icon, name);
    item.appendChild(a);
    document.getElementById("folders")?.appendChild(item);
});