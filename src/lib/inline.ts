/** Split text on `backticks` so pages can show those parts as code. */
export const inlineParts = (text: string) =>
  text.split(/(`[^`]+`)/g).filter(Boolean).map((part) =>
    part.startsWith('`') && part.endsWith('`')
      ? { code: true, text: part.slice(1, -1) }
      : { code: false, text: part.replaceAll("'", '’') }
  );
