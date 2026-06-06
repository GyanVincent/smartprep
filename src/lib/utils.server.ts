export async function hashText(s: string): Promise<string> {
  const data = new TextEncoder().encode(s.toLowerCase().replace(/\s+/g, " ").trim());
  const buf = await crypto.subtle.digest("SHA-256", data);
  return Array.from(new Uint8Array(buf)).map((b) => b.toString(16).padStart(2, "0")).join("");
}
