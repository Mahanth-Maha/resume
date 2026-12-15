document.addEventListener('DOMContentLoaded', () => {
    const themeToggleButton = document.getElementById('theme-toggle');
    const toggleAllButton = document.getElementById('toggle-all-btn');
    const cards = Array.from(document.querySelectorAll('details.cv-card'));

    const MOON_SVG = '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M21 12.79A9 9 0 1 1 11.21 3 7 7 0 0 0 21 12.79z"/></svg>';
    const SUN_SVG = '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="5"/><line x1="12" y1="1" x2="12" y2="3"/><line x1="12" y1="21" x2="12" y2="23"/><line x1="4.22" y1="4.22" x2="5.64" y2="5.64"/><line x1="18.36" y1="18.36" x2="19.78" y2="19.78"/><line x1="1" y1="12" x2="3" y2="12"/><line x1="21" y1="12" x2="23" y2="12"/><line x1="4.22" y1="19.78" x2="5.64" y2="18.36"/><line x1="18.36" y1="5.64" x2="19.78" y2="4.22"/></svg>';
    const COLLAPSE_SVG = '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polyline points="4 14 10 14 10 20"/><polyline points="20 10 14 10 14 4"/><line x1="14" y1="10" x2="21" y2="3"/><line x1="3" y1="21" x2="10" y2="14"/></svg>';
    const EXPAND_SVG = '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polyline points="15 3 21 3 21 9"/><polyline points="9 21 3 21 3 15"/><line x1="21" y1="3" x2="14" y2="10"/><line x1="3" y1="21" x2="10" y2="14"/></svg>';

    const savedTheme = localStorage.getItem('theme') || (window.matchMedia('(prefers-color-scheme: dark)').matches ? 'dark' : 'light');
    document.documentElement.setAttribute('data-theme', savedTheme);

    const updateThemeBtn = (theme) => {
        if (!themeToggleButton) return;
        themeToggleButton.innerHTML = theme === 'light' ? `${MOON_SVG} Dark` : `${SUN_SVG} Light`;
    };
    updateThemeBtn(savedTheme);

    if (themeToggleButton) {
        themeToggleButton.addEventListener('click', () => {
            const next = document.documentElement.getAttribute('data-theme') === 'dark' ? 'light' : 'dark';
            document.documentElement.setAttribute('data-theme', next);
            localStorage.setItem('theme', next);
            updateThemeBtn(next);
        });
    }

    const updateToggleAllLabel = () => {
        if (!toggleAllButton) return;
        const anyOpen = cards.some((d) => d.open);
        toggleAllButton.innerHTML = anyOpen ? `${COLLAPSE_SVG} Collapse All` : `${EXPAND_SVG} Expand All`;
    };

    if (toggleAllButton) {
        updateToggleAllLabel();
        toggleAllButton.addEventListener('click', () => {
            const anyOpen = cards.some((d) => d.open);
            cards.forEach((d) => { d.open = !anyOpen; });
            updateToggleAllLabel();
        });
        cards.forEach((d) => d.addEventListener('toggle', updateToggleAllLabel));
    }
});
