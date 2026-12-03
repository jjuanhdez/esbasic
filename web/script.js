function openTab(evt, tabId) {
    document.querySelectorAll('.tab-panel').forEach(p => p.classList.remove('active'));
    document.querySelectorAll('.tab-btn').forEach(b => b.classList.remove('active'));
    document.getElementById(tabId).classList.add('active');
    evt.currentTarget.classList.add('active');
}

function filterReference() {
    const input = document.getElementById('refSearch');
    const clearBtn = document.getElementById('clearSearchBtn');
    const query = input.value.toLowerCase().trim();
    const rows = document.querySelectorAll('#refTable tbody tr');
    let visibleRows = 0;

    clearBtn.style.display = query ? 'inline-block' : 'none';

    rows.forEach(row => {
        const text = row.textContent.toLowerCase();
        const codes = row.querySelectorAll('code');

        codes.forEach(c => {
            if (query && c.textContent.toLowerCase().includes(query)) {
                c.classList.add('match');
            } else {
                c.classList.remove('match');
            }
        });

        if (!query || text.includes(query)) {
            row.style.display = '';
            visibleRows++;
        } else {
            row.style.display = 'none';
        }
    });

    const countEl = document.getElementById('refCount');
    countEl.textContent = query
        ? `${visibleRows} categoría(s) coincidente(s)`
        : 'Mostrando todas las categorías';
}

function clearReferenceSearch() {
    const input = document.getElementById('refSearch');
    input.value = '';
    filterReference();
    input.focus();
}

document.addEventListener('DOMContentLoaded', () => {
    const modal = document.getElementById('changelog-modal');
    const btnOpen = document.getElementById('btn-changelog');
    const btnClose = document.getElementById('btn-close-changelog');
    const logContainer = document.getElementById('log-container');

    if (btnOpen && modal) {
        btnOpen.addEventListener('click', () => {
            modal.style.display = 'flex';
        });
    }

    if (btnClose && modal) {
        btnClose.addEventListener('click', () => {
            modal.style.display = 'none';
        });
    }

    if (modal) {
        modal.addEventListener('click', (e) => {
            if (e.target === modal) modal.style.display = 'none';
        });
        document.addEventListener('keydown', (e) => {
            if (e.key === 'Escape' && modal.style.display === 'flex') {
                modal.style.display = 'none';
            }
        });
    }

    if (logContainer) {
        fetch('changelog.log?v=0.8.3')
            .then(response => {
                if (!response.ok) throw new Error('HTTP ' + response.status);
                return response.text();
            })
            .then(texto => {
                logContainer.textContent = texto;
            })
            .catch(() => {
                logContainer.textContent =
                    "No se pudo cargar changelog.log en modo archivo local (file://).\n" +
                    "Sube los archivos a tu servidor web o ábrelos con 'python -m http.server' para visualizarlo automáticamente.";
            });
    }

    document.querySelectorAll('a[href="#github-proximamente"]').forEach(link => {
        link.addEventListener('click', (e) => {
            e.preventDefault();
            alert('El repositorio público de es>BASIC en GitHub estará disponible próximamente.');
        });
    });
});
