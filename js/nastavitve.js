// ===================================================================
// Povezava na spletno bazo (Supabase).
// Vrednosti najdeš v Supabase: gumb "Connect" na vrhu projekta
// (ali Project Settings > API Keys).
// Ključ "publishable" (ali "anon") je javen in ga je varno dati sem:
// podatke ščitijo pravila Row Level Security v db/supabase.sql.
// NIKOLI ne prilepi sem ključa "secret" ali "service_role"!
//
// Če sta polji prazni, stran deluje kot prej (baza samo v brskalniku).
// ===================================================================

const SUPABASE_URL = 'https://korjdekykvaaharrkgqc.supabase.co';   // npr. 'https://abcdefghijkl.supabase.co'
const SUPABASE_KLJUC = 'sb_publishable_jLMxhQNjuLVAzun4EK5pdQ_YavCRk_o'; // npr. 'sb_publishable_...' ali dolg ključ 'eyJ...'
