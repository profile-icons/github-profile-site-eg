export function openGraphLocale(language: string): string | undefined {
  try {
    const locale = new Intl.Locale(language).maximize();
    return locale.region ? `${locale.language}_${locale.region}` : undefined;
  } catch {
    return undefined;
  }
}
