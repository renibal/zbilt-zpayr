// Lightweight, URL-driven website localisation. It deliberately uses no
// cookies or storage; `?lang=de|en|es|fr|it|pt|nl|pl` is shareable.
'use strict';

(function () {
  const translations = {
    de: { language: { label: 'Sprache wählen' }, nav: { home: 'Start', generator: 'QR-Generator', benefits: 'Vorteile', why: 'Warum zpayr', terms: 'AGB', privacy: 'Datenschutz', imprint: 'Impressum', cta: 'Generator öffnen' }, hero: { title: 'Ein Code. <span class="accent">Dein Konto.</span><br>Keine Umwege.', lead: 'zpayr macht aus einer gewöhnlichen SEPA-Überweisung einen einfachen Scan-to-Pay-Moment. Deine Kundschaft scannt mit ihrer Banking-App — <strong>das Geld geht direkt an dein Konto.</strong>', scan: 'QR-Code erstellen <span aria-hidden="true">→</span>', how: 'So funktioniert zpayr' }, donation: { eyebrow: 'zpayr unterstützen', title: 'Freiwillige Unterstützung', text: 'zpayr ist kostenlos und werbefrei. Wenn es dir hilft, kannst du die Entwicklung über PayPal unterstützen.', other: 'Anderer Betrag mit PayPal', note: 'Öffnet PayPal · keine Gegenleistung · nicht gemeinnützig, keine Spendenbescheinigung' } , theme: { toggleLabel: 'Farbschema umschalten' } },
    en: { language: { label: 'Choose language' }, nav: { generator: 'QR generator', benefits: 'Benefits', why: 'Why zpayr', terms: 'Terms', privacy: 'Privacy', imprint: 'Legal notice', cta: 'Open generator' }, hero: { title: 'One code. <span class="accent">Your account.</span><br>No detours.', lead: 'zpayr turns a regular SEPA transfer into a simple scan-to-pay moment. Your customer scans with their banking app — <strong>the money goes straight to your account.</strong>', scan: 'Create a QR code <span aria-hidden="true">→</span>', how: 'How zpayr works' }, donation: { eyebrow: 'Support zpayr', title: 'Voluntary support', text: 'zpayr is free and has no ads. If it helps you, you can support its development with PayPal.', other: 'Other amount with PayPal', note: 'Opens PayPal · nothing in return · not a charity, no donation receipt' } , theme: { toggleLabel: 'Toggle color theme' } },
    es: { language: { label: 'Elegir idioma' }, nav: { generator: 'Generador QR', benefits: 'Ventajas', why: 'Por qué zpayr', terms: 'Términos', privacy: 'Privacidad', imprint: 'Aviso legal', cta: 'Abrir generador' }, hero: { title: 'Un código. <span class="accent">Tu cuenta.</span><br>Sin rodeos.', lead: 'zpayr convierte una transferencia SEPA normal en un sencillo pago por escaneo. Tu cliente escanea con su app bancaria — <strong>el dinero va directamente a tu cuenta.</strong>', scan: 'Crear un código QR <span aria-hidden="true">→</span>', how: 'Cómo funciona zpayr' }, donation: { eyebrow: 'Apoya a zpayr', title: 'Apoyo voluntario', text: 'zpayr es gratuito y sin publicidad. Si te ayuda, puedes apoyar su desarrollo con PayPal.', other: 'Otro importe con PayPal', note: 'Abre PayPal · sin contraprestación · no es una entidad benéfica, sin certificado de donación' } , theme: { toggleLabel: 'Cambiar tema de color' } },
    fr: { language: { label: 'Choisir la langue' }, nav: { generator: 'Générateur QR', benefits: 'Avantages', why: 'Pourquoi zpayr', terms: 'Conditions', privacy: 'Confidentialité', imprint: 'Mentions légales', cta: 'Ouvrir le générateur' }, hero: { title: 'Un code. <span class="accent">Votre compte.</span><br>Sans détour.', lead: 'zpayr transforme un virement SEPA ordinaire en paiement par scan. Votre client scanne avec son application bancaire — <strong>l’argent arrive directement sur votre compte.</strong>', scan: 'Créer un code QR <span aria-hidden="true">→</span>', how: 'Comment fonctionne zpayr' }, donation: { eyebrow: 'Soutenir zpayr', title: 'Soutien volontaire', text: 'zpayr est gratuit et sans publicité. S’il vous est utile, vous pouvez soutenir son développement avec PayPal.', other: 'Autre montant avec PayPal', note: 'Ouvre PayPal · sans contrepartie · pas une association caritative, sans reçu fiscal' } , theme: { toggleLabel: 'Changer le thème de couleur' } },
    it: { language: { label: 'Scegli lingua' }, nav: { generator: 'Generatore QR', benefits: 'Vantaggi', why: 'Perché zpayr', terms: 'Termini', privacy: 'Privacy', imprint: 'Note legali', cta: 'Apri generatore' }, hero: { title: 'Un codice. <span class="accent">Il tuo conto.</span><br>Senza passaggi.', lead: 'zpayr trasforma un normale bonifico SEPA in un semplice pagamento tramite scansione. Il cliente usa la propria app bancaria — <strong>il denaro arriva direttamente sul tuo conto.</strong>', scan: 'Crea un codice QR <span aria-hidden="true">→</span>', how: 'Come funziona zpayr' }, donation: { eyebrow: 'Sostieni zpayr', title: 'Sostegno volontario', text: 'zpayr è gratuito e senza pubblicità. Se ti è utile, puoi sostenerne lo sviluppo con PayPal.', other: 'Altro importo con PayPal', note: 'Apre PayPal · nessuna contropartita · non è un ente benefico, nessuna ricevuta di donazione' } , theme: { toggleLabel: 'Cambia tema colore' } },
    pt: { language: { label: 'Escolher idioma' }, nav: { generator: 'Gerador QR', benefits: 'Vantagens', why: 'Por que zpayr', terms: 'Termos', privacy: 'Privacidade', imprint: 'Aviso legal', cta: 'Abrir gerador' }, hero: { title: 'Um código. <span class="accent">A sua conta.</span><br>Sem intermediários.', lead: 'zpayr transforma uma transferência SEPA normal num pagamento por leitura. O cliente lê com a app bancária — <strong>o dinheiro vai diretamente para a sua conta.</strong>', scan: 'Criar um código QR <span aria-hidden="true">→</span>', how: 'Como funciona o zpayr' }, donation: { eyebrow: 'Apoie o zpayr', title: 'Apoio voluntário', text: 'O zpayr é gratuito e sem publicidade. Se te ajuda, podes apoiar o desenvolvimento com PayPal.', other: 'Outro valor com PayPal', note: 'Abre o PayPal · sem contrapartida · não é uma instituição de caridade, sem recibo de donativo' } , theme: { toggleLabel: 'Alternar tema de cor' } },
    nl: { language: { label: 'Kies taal' }, nav: { generator: 'QR-generator', benefits: 'Voordelen', why: 'Waarom zpayr', terms: 'Voorwaarden', privacy: 'Privacy', imprint: 'Colofon', cta: 'Generator openen' }, hero: { title: 'Eén code. <span class="accent">Jouw rekening.</span><br>Zonder omwegen.', lead: 'zpayr maakt van een gewone SEPA-overboeking een eenvoudig scan-to-pay-moment. Je klant scant met de bankapp — <strong>het geld gaat rechtstreeks naar je rekening.</strong>', scan: 'QR-code maken <span aria-hidden="true">→</span>', how: 'Zo werkt zpayr' }, donation: { eyebrow: 'Steun zpayr', title: 'Vrijwillige steun', text: 'zpayr is gratis en zonder reclame. Als het je helpt, kun je de ontwikkeling steunen via PayPal.', other: 'Ander bedrag via PayPal', note: 'Opent PayPal · geen tegenprestatie · geen goed doel, geen giftbewijs' } , theme: { toggleLabel: 'Kleurthema wisselen' } },
    pl: { language: { label: 'Wybierz język' }, nav: { generator: 'Generator QR', benefits: 'Korzyści', why: 'Dlaczego zpayr', terms: 'Warunki', privacy: 'Prywatność', imprint: 'Informacja prawna', cta: 'Otwórz generator' }, hero: { title: 'Jeden kod. <span class="accent">Twoje konto.</span><br>Bez pośredników.', lead: 'zpayr zamienia zwykły przelew SEPA w prostą płatność przez skanowanie. Klient skanuje kod w aplikacji bankowej — <strong>pieniądze trafiają prosto na Twoje konto.</strong>', scan: 'Utwórz kod QR <span aria-hidden="true">→</span>', how: 'Jak działa zpayr' }, donation: { eyebrow: 'Wesprzyj zpayr', title: 'Dobrowolne wsparcie', text: 'zpayr jest bezpłatny i bez reklam. Jeśli Ci pomaga, możesz wesprzeć jego rozwój przez PayPal.', other: 'Inna kwota przez PayPal', note: 'Otwiera PayPal · bez świadczenia wzajemnego · to nie organizacja charytatywna, bez potwierdzenia darowizny' } , theme: { toggleLabel: 'Przełącz motyw kolorystyczny' } },
  };
  const supported = Object.keys(translations);
  const legalNotices = {
    de: 'Es gilt deutsches Recht. Maßgeblich ist die deutsche Fassung.',
    en: 'German law applies. The German version prevails; this translation is for convenience. Mandatory consumer rights in your country are unaffected.',
    es: 'Se aplica la legislación alemana. Prevalece la versión alemana; esta traducción es informativa. No afecta a los derechos imperativos de los consumidores en su país.',
    fr: 'Le droit allemand s’applique. La version allemande prévaut ; ce texte est disponible en allemand, anglais et espagnol. Vos droits impératifs de consommateur restent inchangés.',
    it: 'Si applica il diritto tedesco. Prevale la versione tedesca; questo testo è disponibile in tedesco, inglese e spagnolo. I diritti inderogabili dei consumatori restano invariati.',
    pt: 'Aplica-se a lei alemã. Prevalece a versão alemã; este texto está disponível em alemão, inglês e espanhol. Os direitos imperativos dos consumidores não são afetados.',
    nl: 'Duits recht is van toepassing. De Duitse versie is leidend; deze tekst is beschikbaar in het Duits, Engels en Spaans. Dwingende consumentenrechten blijven onverlet.',
    pl: 'Obowiązuje prawo niemieckie. Wiążąca jest wersja niemiecka; tekst jest dostępny po niemiecku, angielsku i hiszpańsku. Bezwzględnie obowiązujące prawa konsumentów pozostają nienaruszone.',
  };
  const requested = new URLSearchParams(location.search).get('lang');
  const locale = supported.includes(requested) ? requested : 'de';
  const content = window.ZPAYR_CONTENT || {};
  // German page text lives in the HTML; other languages fall back to English.
  const text = (key) => {
    if (key === 'legal.notice') return legalNotices[locale];
    const short = key.split('.').reduce((value, part) => value && value[part], translations[locale]);
    if (typeof short === 'string') return short;
    if (locale === 'de') return undefined;
    return (content[locale] || {})[key] || content.en[key];
  };
  window.zpayrText = (key, german) => text(key) || german;
  document.documentElement.lang = locale;
  document.querySelectorAll('[data-i18n]').forEach((element) => { const value = text(element.dataset.i18n); if (value) element.textContent = value; });
  document.querySelectorAll('[data-i18n-html]').forEach((element) => { const value = text(element.dataset.i18nHtml); if (value) element.innerHTML = value; });
  document.querySelectorAll('[data-i18n-aria-label]').forEach((element) => { const value = text(element.dataset.i18nAriaLabel); if (value) element.setAttribute('aria-label', value); });
  const blocks = [...document.querySelectorAll('[data-lang-block]')];
  if (blocks.length) {
    const has = (lang) => blocks.some((block) => block.dataset.langBlock === lang);
    const shown = has(locale) ? locale : 'en';
    blocks.forEach((block) => { block.hidden = block.dataset.langBlock !== shown; });
  }
  document.querySelectorAll('.language-select').forEach((select) => {
    select.value = locale;
    select.addEventListener('change', () => { const url = new URL(location.href); url.searchParams.set('lang', select.value); location.assign(url); });
  });
  document.querySelectorAll('a[href]').forEach((link) => {
    const url = new URL(link.href, location.href);
    if (url.origin === location.origin && url.pathname.endsWith('.html')) {
      url.searchParams.set('lang', locale);
      link.href = url.href;
    }
  });
})();
