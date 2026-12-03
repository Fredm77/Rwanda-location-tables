
    function updateBreadcrumbs() {
        const selected = levels.map(level => {
            const select = document.getElementById(level.id);
            return select.selectedIndex > 0 ? select.options[select.selectedIndex].text : null;
        }).filter(Boolean);

        breadcrumbs.replaceChildren();
        selected.forEach((name, index) => {
            if (index > 0) {
                const separator = document.createElement('span');
                separator.className = 'sep';
                separator.textContent = '›';
                breadcrumbs.appendChild(separator);
            }
            const item = document.createElement('span');
            item.textContent = name;
            breadcrumbs.appendChild(item);
        });
        result.classList.toggle('visible', selected.length > 0);
    }

    async function loadChildren(levelIndex, parentId) {
        const level = levels[levelIndex];
        const select = document.getElementById(level.id);
        select.disabled = true;
        select.innerHTML = '<option value="">Loading...</option>';
        setStatus(`Loading ${level.id}s...`);

        try {
            const url = new URL(window.location.href);
            url.search = new URLSearchParams({ action: level.action, parent_id: parentId }).toString();
            const response = await fetch(url.toString(), {
                method: 'GET',
                headers: { 'Accept': 'application/json', 'X-Requested-With': 'XMLHttpRequest' },
                cache: 'no-store'
            });

            const data = await response.json();
            if (!response.ok || !data.success) {
                throw new Error(data.message || `Request failed (${response.status})`);
            }

            select.replaceChildren();
            const placeholder = document.createElement('option');
            placeholder.value = '';
            placeholder.textContent = data.items.length ? level.placeholder : `No ${level.id}s found`;
            select.appendChild(placeholder);

            data.items.forEach(item => {
                const option = document.createElement('option');
                option.value = item.id;
                option.textContent = item.name;
                select.appendChild(option);
            });
            select.disabled = data.items.length === 0;
            setStatus(data.items.length ? `${data.count} ${level.id}${data.count === 1 ? '' : 's'} loaded.` : `No ${level.id}s are linked to this selection.`);
        } catch (error) {
            console.error('Location loading error:', error);
            select.innerHTML = `<option value="">Could not load ${level.id}s</option>`;
            select.disabled = true;
            setStatus(error.message || 'Unable to load locations. Please try again.', true);
        }
    }

    levels.forEach((level, index) => {
        const select = document.getElementById(level.id);
        select.addEventListener('change', async () => {
            clearFollowing(index);
            updateBreadcrumbs();
            if (!select.value) {
                setStatus('Choose a location to continue.');
                return;
            }
            if (index < levels.length - 1) {
                await loadChildren(index + 1, select.value);
            } else {
                setStatus('Village selected. Your full location is ready.');
                updateBreadcrumbs();
            }
        });
    });

    resetButton.addEventListener('click', () => {
        document.getElementById('province').value = '';
        clearFollowing(0);
        setStatus('Selection cleared. Select a province to begin.');
    });

    <?php if ($pageError === '' && count($provinces) > 0): ?>
        setStatus('<?= count($provinces) ?> provinces loaded. Select one to begin.');
    <?php elseif ($pageError === ''): ?>
        setStatus('No provinces were found in the database.', true);
    <?php endif; ?>
})();
</script>
</body>
</html>
