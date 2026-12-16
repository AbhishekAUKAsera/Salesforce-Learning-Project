import { LightningElement, track } from "lwc";
const THEMES = {
  light: {
    "--bg": "#ffffff",
    "--text-primary": "#10233b",
    "--brand-primary": "#0b6dd8",
    "--card-bg": "#f4f6f9"
  },
  dark: {
    "--bg": "#0b1220",
    "--text-primary": "#e6eef8",
    "--brand-primary": "#58a6ff",
    "--card-bg": "#0f1724"
  }
};

export default class ThemeDemo extends LightningElement {
  @track current = "light";

  connectedCallback() {
    /*
    Local Storage is browser storage that persists even after: Refreshing the page Closing the browser Restarting the system Data remains until explicitly removed.
    The localStorage object allows you to save key/value pairs in the browser.
    */
    const saved = window.localStorage.getItem("lwc_theme") || "light";
    console.log("SAVED THEME " + JSON.stringify(saved)); //light
    this.applyTheme(saved);
  }

  get buttonLabel() {
    return this.current === "dark" ? "Switch to Light" : "Switch to Dark";
  }

  toggleTheme() {
    const next = this.current === "dark" ? "light" : "dark";
    this.applyTheme(next);
  }

  applyTheme(name) {
    const theme = THEMES[name] || THEMES.light;
    console.log('THEMES in APPLYTHEME METHOD ' + JSON.stringify(theme));
    Object.keys(theme).forEach((key) => {
      document.documentElement.style.setProperty(key, theme[key]);
    });
    this.current = name;
    window.localStorage.setItem("lwc_theme", name);
    // dispatch an event if other components should react
    this.dispatchEvent(
      new CustomEvent("themechanged", {
        detail: { theme: name },
        composed: true,
        bubbles: true
      })
    );
  }
}