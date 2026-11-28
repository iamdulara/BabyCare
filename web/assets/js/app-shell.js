
document.addEventListener('click', function (e) {
    var sidebar = document.getElementById('appSidebar');
    if (!sidebar) return;

    var toggle = e.target.closest('.mobile-menu');

    if (!toggle && !sidebar.contains(e.target) && window.innerWidth <= 760) {
        sidebar.classList.remove('sidebar-open');
    }
});

(function () {
    var KEY = 'babycare.sidebar.scrollTop';
    var TAB_KEY = 'bc_tab_id';

    function getMenu() {
        return document.querySelector('#appSidebar .side-menu');
    }

    function save() {
        var menu = getMenu();

        if (menu) {
            try {
                sessionStorage.setItem(KEY, String(menu.scrollTop));
            } catch (e) {}
        }
    }

    function restore() {
        var menu = getMenu();

        if (!menu) return;

        try {
            var v = sessionStorage.getItem(KEY);

            if (v !== null) {
                menu.scrollTop = parseInt(v, 10) || 0;
            }
        } catch (e) {}
    }

    // Read tabId from current URL and remember it in this browser tab
    function getTabId() {
        try {
            var params = new URLSearchParams(window.location.search);
            var id = params.get('tabId');

            if (id) {
                sessionStorage.setItem(TAB_KEY, id);
                return id;
            }

            return sessionStorage.getItem(TAB_KEY);
        } catch (e) {
            return null;
        }
    }

    // Add tabId to same-origin links
    function updateLinks() {
        var tabId = getTabId();

        if (!tabId) return;

        var links = document.querySelectorAll(
            '#appSidebar .side-menu a, a[href]'
        );

        links.forEach(function (link) {
            try {
                var url = new URL(link.href, window.location.href);

                if (url.origin !== window.location.origin) return;

                if (url.pathname.endsWith('login.jsp')
                        || url.pathname.endsWith('/logout')) {
                    return;
                }

                if (!url.searchParams.has('tabId')) {
                    url.searchParams.set('tabId', tabId);
                    link.href = url.toString();
                }
            } catch (e) {}
        });
    }

    // Add tabId to forms
    function updateForms() {
        var tabId = getTabId();

        if (!tabId) return;

        document.querySelectorAll('form').forEach(function (form) {
            var action = form.getAttribute('action') || window.location.href;

            try {
                var url = new URL(action, window.location.href);

                if (url.origin !== window.location.origin) return;

                if (!url.searchParams.has('tabId')) {
                    url.searchParams.set('tabId', tabId);
                    form.setAttribute('action', url.toString());
                }
            } catch (e) {}

            if (!form.querySelector('input[name="tabId"]')) {
                var hidden = document.createElement('input');
                hidden.type = 'hidden';
                hidden.name = 'tabId';
                hidden.value = tabId;
                form.appendChild(hidden);
            }
        });
    }

    function initialize() {
        restore();
        updateLinks();
        updateForms();
    }

    document.addEventListener('DOMContentLoaded', initialize);
    window.addEventListener('pageshow', initialize);

    document.addEventListener('click', function (e) {
        var menu = getMenu();

        if (menu) {
            var link = e.target.closest('#appSidebar .side-menu a');

            if (link) {
                save();
            }
        }
    });

    document.addEventListener('submit', function () {
        updateForms();
    });

    window.addEventListener('beforeunload', save);

})();
