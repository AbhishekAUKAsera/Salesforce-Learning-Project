import activeLanguages from '@salesforce/site/activeLanguages';
import { LightningElement } from 'lwc';
import currentLanguage from '@salesforce/i18n/lang';
import basepath from '@salesforce/community/basePath';

export default class LanguagePicker extends LightningElement {
    get options() {
        return activeLanguages.map((x) => ({ value: x.code, ...x }));
    }
    get currentValue() {
        return currentLanguage;
    }
    handleLanguageSelect(evt) {
        const selectedLanguageCode = evt.detail.value;
        // locale is in base path and needs to be replaced with new locale
        const newBasePath = this.updateLocaleInBasePath(
            basepath,
            currentLanguage,
            selectedLanguageCode
        );

        const currentUrl = window.location.pathname;
        if (currentUrl) {
            const restOfUrl = currentUrl.substring(basepath.length);
            window.location.href = window.location.origin + newBasePath + restOfUrl;
        } else {
            // WARNING: this is a current limitation of Lightning Locker in LWR sites
            // Locker must be disabled to reference the global window object
            console.warn('Lightning Locker must be disabled for this language picker component to redirect');
        }
    }

    updateLocaleInBasePath(path, oldLocale, newLocale) {
        if (path.endsWith('/' + oldLocale)) {
            // replace with new locale
            return path.replace(new RegExp('/' + oldLocale + '$'), '/' + newLocale);
        } else {
            // since the default locale is not present in the base path,
            // append the new locale
            return path + '/' + newLocale;
        }
    }
}