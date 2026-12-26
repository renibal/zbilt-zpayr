// zpayr website — EPC069-12 payload builder.
// Faithful port of lib/services/epc_qr_builder.dart, iban_validator.dart
// and amount_parser.dart
// so the website generator produces byte-identical payloads to the app.

'use strict';

const EpcQr = (() => {
  const MAX_REFERENCE_LENGTH = 140;
  const MAX_NAME_LENGTH = 70;
  const MANDATED_CURRENCY = 'EUR';

  // --- Amount ----------------------------------------------------------

  // "1.234" is ambiguous (1234 or 1.23?), so it is rejected, never guessed.
  function parseAmount(raw) {
    const text = raw.replace(/\s/g, '');
    if (/^\d+(?:[.,]\d{1,2})?$/.test(text)) return Number(text.replace(',', '.'));
    if (/^[1-9]\d{0,2}(?:(?:\.\d{3})+,\d{1,2}|(?:\.\d{3}){2,})$/.test(text)) {
      return Number(text.replaceAll('.', '').replace(',', '.'));
    }
    if (/^[1-9]\d{0,2}(?:(?:,\d{3})+\.\d{1,2}|(?:,\d{3}){2,})$/.test(text)) {
      return Number(text.replaceAll(',', ''));
    }
    return null;
  }

  // --- IBAN (SEPA country, length, ISO 7064 MOD 97-10) -----------------

  const SEPA_IBAN_LENGTHS = {
    AD: 24, AL: 28, AT: 20, BE: 16, BG: 22, CH: 21, CY: 28, CZ: 24,
    DE: 22, DK: 18, EE: 20, ES: 24, FI: 18, FR: 27, GB: 22, GI: 23,
    GR: 27, HR: 21, HU: 28, IE: 22, IS: 26, IT: 27, LI: 21, LT: 20,
    LU: 20, LV: 21, MC: 27, MD: 24, ME: 22, MK: 19, MT: 31, NL: 18,
    NO: 15, PL: 28, PT: 25, RO: 24, RS: 22, SE: 24, SI: 19, SK: 24,
    SM: 27, VA: 22,
  };

  function normalizeIban(raw) {
    return raw.replaceAll(' ', '').toUpperCase();
  }

  function ibanShapeOk(iban) {
    return /^[A-Z]{2}[0-9]{2}[A-Z0-9]{11,30}$/.test(iban);
  }

  function ibanIsValid(raw) {
    const iban = normalizeIban(raw);
    if (!ibanShapeOk(iban)) return false;
    if (SEPA_IBAN_LENGTHS[iban.slice(0, 2)] !== iban.length) return false;
    const rearranged = iban.slice(4) + iban.slice(0, 4);
    let remainder = 0;
    for (const char of rearranged) {
      const value = char >= '0' && char <= '9'
        ? char.charCodeAt(0) - 48
        : char.charCodeAt(0) - 65 + 10;
      if (value > 9) {
        remainder = (remainder * 10 + Math.floor(value / 10)) % 97;
        remainder = (remainder * 10 + (value % 10)) % 97;
      } else {
        remainder = (remainder * 10 + value) % 97;
      }
    }
    return remainder === 1;
  }

  function formatIbanForDisplay(raw) {
    const clean = normalizeIban(raw);
    const groups = [];
    for (let i = 0; i < clean.length; i += 4) {
      groups.push(clean.slice(i, i + 4));
    }
    return groups.join(' ');
  }

  // --- Payload --------------------------------------------------------

  function truncate(value, max) {
    const points = Array.from(value);
    return points.length <= max ? value : points.slice(0, max).join('');
  }

  // The payload is line-based: a line break inside a value would spill into
  // the next field.
  function singleLine(value) {
    return value.replace(/[\s\x00-\x1F\x7F]+/g, ' ').trim();
  }

  /**
   * Builds the EPC069-12 payload.
   * @param {{holderName: string, iban: string, bic?: string}} account
   * @param {number} amount
   * @param {string} reference
   * @returns {string}
   * @throws {Error} mirroring the Dart ArgumentError cases
   */
  function build({ holderName, iban, bic = '', amount, reference = '' }) {
    const name = singleLine(holderName);
    const normalizedIban = normalizeIban(iban);
    if (!name || !normalizedIban) {
      throw new Error('Empfängername und IBAN sind erforderlich.');
    }
    if (!ibanIsValid(normalizedIban)) {
      throw new Error('Die IBAN ist keine gültige SEPA-IBAN.');
    }
    const cents = Number.isFinite(amount) ? Math.round(amount * 100) : 0;
    if (cents < 1 || cents > 99999999999) {
      throw new Error('Der Betrag muss zwischen 0,01 und 999.999.999,99 liegen.');
    }

    const amountField = MANDATED_CURRENCY + amount.toFixed(2);
    const lines = [
      'BCD',                                        // Service tag
      '002',                                        // Version 2
      '1',                                          // Character set: UTF-8
      'SCT',                                        // SEPA Credit Transfer
      singleLine(bic || '').toUpperCase(),             // BIC (optional)
      truncate(name, MAX_NAME_LENGTH),              // Beneficiary name
      normalizedIban,                               // Beneficiary IBAN
      amountField,                                  // EUR amount
      '',                                           // Purpose code
      '',                                           // Structured reference
      truncate(singleLine(reference), MAX_REFERENCE_LENGTH),
    ];
    while (lines.length > 0 && lines[lines.length - 1] === '') {
      lines.pop();
    }
    return lines.join('\n');
  }

  return {
    build,
    parseAmount,
    SEPA_IBAN_LENGTHS,
    ibanIsValid,
    normalizeIban,
    formatIbanForDisplay,
    MAX_REFERENCE_LENGTH,
    MAX_NAME_LENGTH,
    MANDATED_CURRENCY,
  };
})();

if (typeof module !== 'undefined') module.exports = EpcQr; // for tool/check_website.js
