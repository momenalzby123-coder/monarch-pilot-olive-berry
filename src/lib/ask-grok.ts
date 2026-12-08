import { createServerFn } from "@tanstack/react-start";

type Turn = { role: "user" | "assistant"; text: string };

type ChatInput = {
  history: Turn[];
  prompt: string;
  images: string[];
};

const MAX_HISTORY = 6;
const MAX_IMAGES = 3;
const MAX_IMAGE_CHARS = 1_800_000;

function clean(input: ChatInput): ChatInput {
  const history = Array.isArray(input.history)
    ? input.history
        .filter(
          (t) =>
            t &&
            (t.role === "user" || t.role === "assistant") &&
            typeof t.text === "string",
        )
        .slice(-MAX_HISTORY)
        .map((t) => ({ role: t.role, text: t.text.slice(0, 4000) }))
    : [];
  const prompt = typeof input.prompt === "string" ? input.prompt.slice(0, 4000) : "";
  const images = Array.isArray(input.images)
    ? input.images
        .filter(
          (u) =>
            typeof u === "string" &&
            u.startsWith("data:image/") &&
            u.length < MAX_IMAGE_CHARS,
        )
        .slice(0, MAX_IMAGES)
    : [];
  return { history, prompt, images };
}

export const askGrok = createServerFn({ method: "POST" })
  .validator((input: ChatInput) => clean(input))
  .handler(async ({ data }) => {
    const apiKey = process.env.XAI_API_KEY;
    if (!apiKey) {
      return { ok: false as const, error: "الذكاء الاصطناعي غير متاح حالياً" };
    }
    if (!data.prompt.trim() && data.images.length === 0) {
      return { ok: false as const, error: "اكتب رسالة أو أرفق صورة" };
    }

    const messages: Array<{
      role: "system" | "user" | "assistant";
      content: string | Array<{ type: string; text?: string; image_url?: { url: string } }>;
    }> = [
      {
        role: "system",
        content:
          "أنت مساعد محادثة اسمه وهج. أجب بلغة المستخدم، بوضوح واختصار. إذا أُرسلت صور، صف ما تراه ثم أجب على السؤال. لا تخترع معلومات عن الصورة.",
      },
    ];

    for (const turn of data.history) {
      messages.push({ role: turn.role, content: turn.text });
    }

    const userText = data.prompt.trim() || "ما الذي في هذه الصورة؟";
    if (data.images.length === 0) {
      messages.push({ role: "user", content: userText });
    } else {
      messages.push({
        role: "user",
        content: [
          { type: "text", text: userText },
          ...data.images.map((url) => ({
            type: "image_url",
            image_url: { url },
          })),
        ],
      });
    }

    const res = await fetch("https://api.x.ai/v1/chat/completions", {
      method: "POST",
      signal: AbortSignal.timeout(25_000),
      headers: {
        "Content-Type": "application/json",
        Authorization: `Bearer ${apiKey}`,
      },
      body: JSON.stringify({
        model: "grok-4.5",
        reasoning_effort: "low",
        max_tokens: 400,
        temperature: 0.4,
        messages,
      }),
    });

    if (!res.ok) {
      return { ok: false as const, error: `تعذّر الرد (${res.status})` };
    }

    const body = (await res.json()) as {
      choices?: { message?: { content?: string } }[];
    };
    const text = body.choices?.[0]?.message?.content?.trim() ?? "";
    if (!text) return { ok: false as const, error: "رد فارغ من النموذج" };
    return { ok: true as const, text };
  });
