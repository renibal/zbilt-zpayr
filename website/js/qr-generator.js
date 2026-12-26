// zpayr website — QR generator page logic.
// Everything happens in the browser: no network requests, no storage.

'use strict';

(function () {
  const form = document.getElementById('qr-form');
  const out = document.getElementById('qr-output');
  const payloadBox = document.getElementById('payload');
  const downloadBtn = document.getElementById('download-btn');
  const resetBtn = document.getElementById('reset-btn');

  const fields = {
    name: document.getElementById('f-name'),
    iban: document.getElementById('f-iban'),
    bic: document.getElementById('f-bic'),
    amount: document.getElementById('f-amount'),
    reference: document.getElementById('f-reference'),
  };

  const t = window.zpayrText;

  const hints = {
    name: document.getElementById('h-name'),
    iban: document.getElementById('h-iban'),
    amount: document.getElementById('h-amount'),
  };

  Object.values(hints).forEach((el) => { el.dataset.default = el.textContent; });

  // IBAN input: uppercase, strip anything but A-Z0-9/space, 4-block groups.
  fields.iban.addEventListener('input', () => {
    const clean = fields.iban.value.toUpperCase().replace(/[^A-Z0-9 ]/g, '');
    fields.iban.value = EpcQr.formatIbanForDisplay(clean.replace(/ /g, ''));
  });

  // Amount input: digits plus the two decimal separators only.
  fields.amount.addEventListener('input', () => {
    fields.amount.value = fields.amount.value.replace(/[^0-9.,]/g, '');
  });

  form.addEventListener('submit', (event) => {
    event.preventDefault();
    render();
  });

  ['input', 'change'].forEach((evt) => {
    Object.values(fields).forEach((el) =>
      el.addEventListener(evt, () => {
        if (out.dataset.rendered === '1') render();
      })
    );
  });

  resetBtn.addEventListener('click', () => {
    form.reset();
    out.dataset.rendered = '0';
    clearErrors();
    showPlaceholder();
    downloadBtn.disabled = true;
  });

  // Also used when the form becomes invalid, so an outdated code is never left
  // on screen next to changed values.
  function showPlaceholder() {
    const p = document.createElement('p');
    p.className = 'qr-placeholder';
    p.textContent = t('gen.placeholder', 'Die Vorschau erscheint hier, sobald das Formular vollständig ausgefüllt ist.');
    out.replaceChildren(p);
    payloadBox.textContent = '';
  }

  function setError(key, message) {
    if (key) {
      fields[key].classList.add('invalid');
      if (hints[key]) hints[key].textContent = message;
      if (hints[key]) hints[key].classList.add('hint-error');
    }
  }

  function clearErrors() {
    Object.values(fields).forEach((el) => el.classList.remove('invalid'));
    Object.values(hints).forEach((el) => {
      if (el) {
        el.textContent = el.dataset.default || '';
        el.classList.remove('hint-error');
      }
    });
  }

  function render() {
    clearErrors();

    const name = fields.name.value.trim();
    const amount = EpcQr.parseAmount(fields.amount.value);

    let failed = false;
    if (!name) { setError('name', t('gen.errName', 'Bitte den Kontoinhaber angeben.')); failed = true; }
    if (!EpcQr.ibanIsValid(fields.iban.value)) {
      setError('iban', t('gen.errIban', 'Das ist keine gültige IBAN aus einem SEPA-Land.'));
      failed = true;
    }
    if (amount === null || amount < 0.01 || amount > 999999999.99) {
      setError('amount', t('gen.errAmount', 'Betrag ab 0,01 ohne Tausenderpunkt eingeben, z. B. 1234,56.'));
      failed = true;
    }
    if (failed) {
      showPlaceholder();
      downloadBtn.disabled = true;
      return;
    }

    let payload;
    try {
      payload = EpcQr.build({
        holderName: name,
        iban: fields.iban.value,
        bic: fields.bic.value,
        amount,
        reference: fields.reference.value,
      });
    } catch {
      showPlaceholder();
      downloadBtn.disabled = true;
      return;
    }

    // qrcode-generator (kazuhikoarase): auto type detection picks the
    // smallest QR version that fits; M is the EPC-recommended level.
    // The payload declares UTF-8 (field 3); the library defaults to Latin-1,
    // which would garble names such as "Müller" or "Muñoz".
    window.qrcode.stringToBytes = window.qrcode.stringToBytesFuncs['UTF-8'];
    const qr = window.qrcode(0, 'M');
    qr.addData(payload, 'Byte');
    qr.make();

    const size = 240;
    const svg = qr.createSvgTag({ cellSize: 2, margin: 8, scalable: true });

    out.dataset.rendered = '1';
    out.innerHTML = svg;
    const svgEl = out.querySelector('svg');
    if (svgEl) {
      svgEl.setAttribute('width', size);
      svgEl.setAttribute('height', size);
      svgEl.setAttribute('viewBox', svgEl.getAttribute('viewBox') || '0 0 100 100');
    }

    payloadBox.textContent = payload;
    downloadBtn.disabled = false;
  }

  downloadBtn.addEventListener('click', () => {
    if (!out.querySelector('svg')) return;
    const svgEl = out.querySelector('svg');
    const clone = svgEl.cloneNode(true);
    clone.setAttribute('xmlns', 'http://www.w3.org/2000/svg');
    const blob = new Blob([new XMLSerializer().serializeToString(clone)], {
      type: 'image/svg+xml',
    });
    const link = document.createElement('a');
    link.href = URL.createObjectURL(blob);
    link.download = 'zpayr-qr.svg';
    link.click();
    URL.revokeObjectURL(link.href);
    // Asked only after the tool was useful, as on zbilt.com.
    document.getElementById('support-line').hidden = false;
  });
})();
