// import { createI18n } from 'vue-i18n';

// function loadLocaleMessages() {
//     const locales = require.context('./locales', true, /[A-Za-z0-9-_,\s]+\.json$/i);
//     const messages = {};
//     locales.keys().forEach((key) => {
//         const matched = key.match(/([A-Za-z0-9-_]+)\./i);
//         if (matched && matched.length > 1) {
//             const locale = matched[1];
//             messages[locale] = locales(key);
//         }
//     });
//     return messages;
// }

// export default createI18n({
//     allowComposition: true,
//     locale: 'en',
//     fallbackLocale: 'en',
//     messages: loadLocaleMessages(),
// });

import { createI18n } from 'vue-i18n';

async function loadLocaleMessages() {
    const locales = {};
    // Import each JSON file manually
    const importPromises = ['en', 'fr','da','de','es','it','hu','it','ja','pl','pt','ru','sv','tr','zh'].map(async locale => {
        const { default: messages } = await import(`./locales/${locale}.json`);
        locales[locale] = messages;
    });
    await Promise.all(importPromises);
    return locales;
}

export default createI18n({
    allowComposition: true,
    locale: 'en',
    fallbackLocale: 'en',
    messages: await loadLocaleMessages(),
});

