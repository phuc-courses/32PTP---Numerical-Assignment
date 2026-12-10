(async () => {
    const data = [];
    const buttons = $$('sweep-log .nav-button')
        .filter(b => /^t\s*=\s*[\d.]+$/.test(b.innerText.trim()));

    for (const b of buttons) {
        const t = b.innerText.trim().split('=')[1];

        b.click();

        await new Promise(r => setTimeout(r, 2000));

        const text = document.body.innerText;
        const row = {t};

        for (const m of text.matchAll(
            /^([^:\r\n]+):[ \t]([-+]?(?:\d+\.?\d*|\.\d+)(?:[eE][-+]?\d+)?)[ \t]*$/gm
        )) {
            row[m[1].trim()] = Number(m[2]);
        }

        data.push(row);
        console.log(row);
    }

    console.table(data);

    const columns = [...new Set(data.flatMap(Object.keys))];
    const csv = [
        columns.join(','),
        ...data.map(r => columns.map(c => r[c] ?? '').join(','))
    ].join('\n');

    const a = document.createElement('a');
    a.href = URL.createObjectURL(
        new Blob([csv], {type: 'text/csv'})
    );
    a.download = 'simulation_data.csv';
    a.click();
})();