// ===================================================================
// Spletna baza (PostgreSQL na Supabase).
// Računi, napredek, rezultati kvizov, objave in komentarji so shranjeni
// na spletu, zato so enaki na vseh napravah. Ob zagonu se prenesejo v
// lokalno SQLite bazo (sql.js), da strani še naprej uporabljajo iste
// SQL poizvedbe. Vsak vpis gre najprej v spletno bazo, nato v lokalno kopijo.
// Tabele so opisane v db/supabase.sql.
// ===================================================================

const oblak = (typeof SUPABASE_URL === 'string' && SUPABASE_URL && SUPABASE_KLJUC && window.supabase)
    ? window.supabase.createClient(SUPABASE_URL, SUPABASE_KLJUC)
    : null;

// Datum iz PostgreSQL (2026-12-09T21:20:00+00:00) v obliko SQLite (2026-12-09 21:20:00, UTC)
function vSqlDatum(d) {
    return d ? new Date(d).toISOString().slice(0, 19).replace('T', ' ') : d;
}

function napakaOblaka(error) {
    if (!error) return;
    throw new Error(error.message || String(error));
}

// Vstavi vrstico v lokalno kopijo (enak id kot v spletni bazi)
function zrcali(tabela, vrstica) {
    const v = { ...vrstica };
    for (const k of ['datum', 'datum_dokoncanja', 'datum_registracije']) if (k in v) v[k] = vSqlDatum(v[k]);
    const stolpci = Object.keys(v);
    db.run(`INSERT OR REPLACE INTO ${tabela} (${stolpci.join(', ')}) VALUES (${stolpci.map(() => '?').join(', ')})`,
        stolpci.map((s) => v[s]));
}

// Prenese vse podatke uporabnikov iz spletne baze v lokalno kopijo
async function naloziIzOblaka() {
    if (!oblak) return;
    const { data: { session } } = await oblak.auth.getSession();
    const [up, nap, rez, obj, kom] = await Promise.all([
        oblak.from('uporabnik').select('id, uporabnisko_ime, datum_registracije'),
        session ? oblak.from('napredek').select('*') : { data: [] },
        session ? oblak.from('rezultat_kviza').select('*') : { data: [] },
        oblak.from('objava').select('*'),
        oblak.from('komentar').select('*'),
    ]);
    for (const r of [up, nap, rez, obj, kom]) napakaOblaka(r.error);

    db.exec('DELETE FROM komentar; DELETE FROM objava; DELETE FROM rezultat_kviza; DELETE FROM napredek; DELETE FROM uporabnik;');
    // E-naslovi drugih uporabnikov niso javni, lokalno dobijo nadomestno vrednost.
    for (const u of up.data) zrcali('uporabnik', { ...u, email: `skrito-${u.id}`, geslo_hash: 'supabase-auth' });
    for (const n of nap.data) zrcali('napredek', n);
    for (const r of rez.data) zrcali('rezultat_kviza', r);
    for (const o of obj.data) zrcali('objava', o);
    for (const k of kom.data) zrcali('komentar', k);

    seja.remove('uporabnik_id');
    if (session) {
        const { data: mojId } = await oblak.rpc('moj_id');
        if (mojId) {
            db.run('UPDATE uporabnik SET email = ? WHERE id = ?', [session.user.email, mojId]);
            seja.set('uporabnik_id', mojId);
        }
    }
    await shraniBazo();
}

// Vpis ene vrstice: v spletno bazo (če je nastavljena) in v lokalno kopijo. Vrne id.
async function shraniVrstico(tabela, vrstica) {
    if (oblak) {
        const { data, error } = await oblak.from(tabela).insert(vrstica).select().single();
        napakaOblaka(error);
        zrcali(tabela, data);
        await shraniBazo();
        return data.id;
    }
    const stolpci = Object.keys(vrstica);
    return izvedi(`INSERT INTO ${tabela} (${stolpci.join(', ')}) VALUES (${stolpci.map(() => '?').join(', ')})`,
        stolpci.map((s) => vrstica[s]));
}

// Brisanje vrstic, ki ustrezajo vsem pogojem
async function izbrisiVrstico(tabela, pogoj) {
    if (oblak) napakaOblaka((await oblak.from(tabela).delete().match(pogoj)).error);
    const stolpci = Object.keys(pogoj);
    await izvedi(`DELETE FROM ${tabela} WHERE ${stolpci.map((s) => s + ' = ?').join(' AND ')}`, stolpci.map((s) => pogoj[s]));
}

// Slika za galerijo gre v Supabase Storage (mapa galerija/<id računa>/)
async function naloziSliko(datoteka, tip) {
    const { data: { user } } = await oblak.auth.getUser();
    const pot = `${user.id}/${Date.now()}.${tip === 'image/png' ? 'png' : 'jpg'}`;
    napakaOblaka((await oblak.storage.from('galerija').upload(pot, datoteka, { contentType: tip })).error);
    return oblak.storage.from('galerija').getPublicUrl(pot).data.publicUrl;
}

// Bolj razumljiva sporočila za pogoste napake prijave
function prevediNapako(sporocilo) {
    if (/invalid login credentials/i.test(sporocilo)) return 'Wrong email or password.';
    if (/email not confirmed/i.test(sporocilo)) return 'Please confirm your email first (check your inbox).';
    if (/already registered/i.test(sporocilo)) return 'An account with this email already exists.';
    if (/database error saving new user/i.test(sporocilo)) return 'This username is already taken.';
    if (/rate limit/i.test(sporocilo)) return 'Too many attempts. Please wait a minute and try again.';
    return sporocilo;
}
