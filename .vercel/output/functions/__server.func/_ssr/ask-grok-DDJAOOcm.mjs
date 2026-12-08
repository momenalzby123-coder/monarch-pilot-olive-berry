import { n as TSS_SERVER_FUNCTION, t as createServerFn } from "./ssr.mjs";
//#region node_modules/.nitro/vite/services/ssr/assets/ask-grok-DDJAOOcm.js
var createServerRpc = (serverFnMeta, splitImportFn) => {
	const url = "/_serverFn/" + serverFnMeta.id;
	return Object.assign(splitImportFn, {
		url,
		serverFnMeta,
		[TSS_SERVER_FUNCTION]: true
	});
};
var MAX_IMAGES = 3;
var MAX_IMAGE_CHARS = 18e5;
function clean(input) {
	return {
		history: Array.isArray(input.history) ? input.history.filter((t) => t && (t.role === "user" || t.role === "assistant") && typeof t.text === "string").slice(-10).map((t) => ({
			role: t.role,
			text: t.text.slice(0, 4e3)
		})) : [],
		prompt: typeof input.prompt === "string" ? input.prompt.slice(0, 4e3) : "",
		images: Array.isArray(input.images) ? input.images.filter((u) => typeof u === "string" && u.startsWith("data:image/") && u.length < MAX_IMAGE_CHARS).slice(0, MAX_IMAGES) : []
	};
}
var askGrok_createServerFn_handler = createServerRpc({
	id: "c934df3e526f3570e1a7f17300945b14fae992187bb6e4db2e6e1e69bcb3fd24",
	name: "askGrok",
	filename: "src/lib/ask-grok.ts"
}, (opts) => askGrok.__executeServer(opts));
var askGrok = createServerFn({ method: "POST" }).validator((input) => clean(input)).handler(askGrok_createServerFn_handler, async ({ data }) => {
	const apiKey = process.env.XAI_API_KEY;
	if (!apiKey) return {
		ok: false,
		error: "الذكاء الاصطناعي غير متاح حالياً"
	};
	if (!data.prompt.trim() && data.images.length === 0) return {
		ok: false,
		error: "اكتب رسالة أو أرفق صورة"
	};
	const messages = [{
		role: "system",
		content: "أنت مساعد محادثة اسمه وهج. أجب بلغة المستخدم، بوضوح واختصار. إذا أُرسلت صور، صف ما تراه ثم أجب على السؤال. لا تخترع معلومات عن الصورة."
	}];
	for (const turn of data.history) messages.push({
		role: turn.role,
		content: turn.text
	});
	const userText = data.prompt.trim() || "ما الذي في هذه الصورة؟";
	if (data.images.length === 0) messages.push({
		role: "user",
		content: userText
	});
	else messages.push({
		role: "user",
		content: [{
			type: "text",
			text: userText
		}, ...data.images.map((url) => ({
			type: "image_url",
			image_url: { url }
		}))]
	});
	const res = await fetch("https://api.x.ai/v1/chat/completions", {
		method: "POST",
		headers: {
			"Content-Type": "application/json",
			Authorization: `Bearer ${apiKey}`
		},
		body: JSON.stringify({
			model: "grok-4.5",
			max_tokens: 700,
			temperature: .6,
			messages
		})
	});
	if (!res.ok) return {
		ok: false,
		error: `تعذّر الرد (${res.status})`
	};
	const text = (await res.json()).choices?.[0]?.message?.content?.trim() ?? "";
	if (!text) return {
		ok: false,
		error: "رد فارغ من النموذج"
	};
	return {
		ok: true,
		text
	};
});
//#endregion
export { askGrok_createServerFn_handler };
