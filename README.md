# Nabavka za Novu godinu

Zajednička lista za novogodišnju nabavku. Svako dodaje namirnice, štiklira šta je kupio ili označi „Imam“ ako to već ima kod kuće. Ne treba nikakav nalog, dovoljan je link.

## Kako radi

- `index.html` je cela aplikacija (jedan fajl, bez build koraka).
- Podaci se čuvaju u besplatnoj [Supabase](https://supabase.com) bazi. Dok baza nije povezana, lista se čuva samo u pregledaču.

## Povezivanje baze

1. Na supabase.com napravi besplatan projekat.
2. U SQL Editoru pokreni `supabase.sql`.
3. Iz Project Settings → API kopiraj **Project URL** i **anon / publishable** ključ i upiši ih u `index.html`:

```js
const SUPABASE_URL = 'https://xxxx.supabase.co';
const SUPABASE_KEY = '...';
```

Oba podatka su javna po dizajnu; pravila u `supabase.sql` dozvoljavaju pristup samo tabeli sa listom.

## Objavljivanje

GitHub Pages, iz grane `main`, folder `/`.
