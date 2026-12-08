import { createFileRoute } from "@tanstack/react-router";
import { useEffect, useRef, useState } from "react";
import { ImagePlus, Plus, Send, X } from "lucide-react";
import { askGrok } from "@/lib/ask-grok";

export const Route = createFileRoute("/")({ component: Home });

type Role = "user" | "assistant";

type Bubble = {
  id: string;
  role: Role;
  text: string;
  images?: string[];
};

const STORAGE_KEY = "wahj-chat-v1";

function uid() {
  return Math.random().toString(36).slice(2, 10);
}

async function shrinkImage(file: File): Promise<string> {
  const bitmap = await createImageBitmap(file);
  const max = 1024;
  const scale = Math.min(1, max / Math.max(bitmap.width, bitmap.height));
  const w = Math.max(1, Math.round(bitmap.width * scale));
  const h = Math.max(1, Math.round(bitmap.height * scale));
  const canvas = document.createElement("canvas");
  canvas.width = w;
  canvas.height = h;
  const ctx = canvas.getContext("2d");
  if (!ctx) throw new Error("canvas");
  ctx.drawImage(bitmap, 0, 0, w, h);
  bitmap.close();
  return canvas.toDataURL("image/jpeg", 0.72);
}

function Home() {
  const [messages, setMessages] = useState<Bubble[]>([]);
  const [draft, setDraft] = useState("");
  const [pending, setPending] = useState<string[]>([]);
  const [busy, setBusy] = useState(false);
  const [error, setError] = useState("");
  const [hydrated, setHydrated] = useState(false);
  const scroller = useRef<HTMLDivElement>(null);
  const fileRef = useRef<HTMLInputElement>(null);

  useEffect(() => {
    try {
      const raw = localStorage.getItem(STORAGE_KEY);
      if (raw) setMessages(JSON.parse(raw) as Bubble[]);
    } catch {
      /* ignore */
    }
    setHydrated(true);
  }, []);

  useEffect(() => {
    if (!hydrated) return;
    localStorage.setItem(
      STORAGE_KEY,
      JSON.stringify(messages.map(({ images: _images, ...m }) => m)),
    );
  }, [messages, hydrated]);

  useEffect(() => {
    const el = scroller.current;
    if (el) el.scrollTop = el.scrollHeight;
  }, [messages, busy, pending]);

  async function onFiles(list: FileList | null) {
    if (!list) return;
    const next: string[] = [];
    for (const file of Array.from(list).slice(0, 3 - pending.length)) {
      if (!file.type.startsWith("image/")) continue;
      try {
        next.push(await shrinkImage(file));
      } catch {
        setError("تعذّر قراءة إحدى الصور");
      }
    }
    if (next.length) setPending((p) => [...p, ...next].slice(0, 3));
    if (fileRef.current) fileRef.current.value = "";
  }

  async function send() {
    const text = draft.trim();
    if (busy || (!text && pending.length === 0)) return;
    setError("");
    setBusy(true);
    const images = pending;
    const userMsg: Bubble = { id: uid(), role: "user", text, images };
    const history = messages.map((m) => ({ role: m.role, text: m.text }));
    setMessages((m) => [...m, userMsg]);
    setDraft("");
    setPending([]);
    try {
      const result = await askGrok({ data: { history, prompt: text, images } });
      if (!result.ok) {
        setError(result.error);
        return;
      }
      setMessages((m) => [...m, { id: uid(), role: "assistant", text: result.text }]);
    } catch {
      setError("انقطع الاتصال. حاول مرة ثانية.");
    } finally {
      setBusy(false);
    }
  }

  function reset() {
    setMessages([]);
    setDraft("");
    setPending([]);
    setError("");
    localStorage.removeItem(STORAGE_KEY);
  }

  return (
    <main className="mx-auto flex h-dvh max-w-2xl flex-col bg-bg pt-[env(safe-area-inset-top)] pb-[env(safe-area-inset-bottom)]">
      <header className="flex items-center justify-between border-b border-border px-4 py-3">
        <div>
          <h1 className="text-lg font-semibold tracking-tight">وهج</h1>
          <p className="text-sm text-muted">دردشة مع صور</p>
        </div>
        <button
          type="button"
          onClick={reset}
          className="inline-flex min-h-11 items-center gap-2 rounded-md border border-border bg-surface px-3 text-sm text-fg"
        >
          <Plus className="size-4" strokeWidth={1.75} />
          جديد
        </button>
      </header>

      <div ref={scroller} className="flex-1 space-y-3 overflow-y-auto px-4 py-4">
        {messages.length === 0 && !busy && (
          <div className="mt-16 text-center">
            <p className="text-base text-fg">اسأل أي شيء، أو أرفق صورة.</p>
            <p className="mt-2 text-sm text-muted">حتى ثلاث صور في الرسالة الواحدة.</p>
          </div>
        )}
        {messages.map((m) => (
          <article
            key={m.id}
            className={
              m.role === "user"
                ? "ms-8 rounded-lg bg-user px-4 py-3"
                : "me-8 rounded-lg border border-border bg-surface px-4 py-3"
            }
          >
            <p className="mb-1 text-xs text-muted">{m.role === "user" ? "أنت" : "وهج"}</p>
            {m.images && m.images.length > 0 && (
              <div className="mb-2 flex flex-wrap gap-2">
                {m.images.map((src) => (
                  <img
                    key={src.slice(0, 48)}
                    src={src}
                    alt=""
                    className="h-28 w-28 rounded-md object-cover"
                  />
                ))}
              </div>
            )}
            {m.text ? (
              <p className="whitespace-pre-wrap text-sm text-fg">{m.text}</p>
            ) : null}
          </article>
        ))}
        {busy && (
          <p className="me-8 rounded-lg border border-border bg-surface px-4 py-3 text-sm text-muted">
            يكتب…
          </p>
        )}
      </div>

      <form
        className="border-t border-border bg-bg px-4 py-3"
        onSubmit={(e) => {
          e.preventDefault();
          void send();
        }}
      >
        {pending.length > 0 && (
          <div className="mb-2 flex gap-2">
            {pending.map((src, i) => (
              <div key={src.slice(20, 60) + i} className="relative">
                <img src={src} alt="" className="h-16 w-16 rounded-md object-cover" />
                <button
                  type="button"
                  aria-label="حذف الصورة"
                  className="absolute -top-2 -start-2 flex size-7 items-center justify-center rounded-full bg-raised text-fg"
                  onClick={() => setPending((p) => p.filter((_, j) => j !== i))}
                >
                  <X className="size-3.5" />
                </button>
              </div>
            ))}
          </div>
        )}
        {error ? <p className="mb-2 text-sm text-accent">{error}</p> : null}
        <div className="flex items-end gap-2">
          <input
            ref={fileRef}
            type="file"
            accept="image/*"
            multiple
            className="hidden"
            onChange={(e) => void onFiles(e.target.files)}
          />
          <button
            type="button"
            aria-label="إرفاق صورة"
            disabled={busy || pending.length >= 3}
            onClick={() => fileRef.current?.click()}
            className="flex size-11 shrink-0 items-center justify-center rounded-md border border-border bg-surface text-fg disabled:opacity-40"
          >
            <ImagePlus className="size-5" strokeWidth={1.75} />
          </button>
          <textarea
            value={draft}
            rows={1}
            placeholder="اكتب رسالتك…"
            disabled={busy}
            onChange={(e) => setDraft(e.target.value)}
            onKeyDown={(e) => {
              if (e.key === "Enter" && !e.shiftKey) {
                e.preventDefault();
                void send();
              }
            }}
            className="max-h-32 min-h-11 flex-1 resize-none rounded-md border border-border bg-surface px-3 py-2.5 text-sm text-fg outline-none placeholder:text-muted"
          />
          <button
            type="submit"
            aria-label="إرسال"
            disabled={busy || (!draft.trim() && pending.length === 0)}
            className="flex size-11 shrink-0 items-center justify-center rounded-md bg-accent text-accent-ink disabled:opacity-40"
          >
            <Send className="size-5" strokeWidth={1.75} />
          </button>
        </div>
      </form>
    </main>
  );
}
