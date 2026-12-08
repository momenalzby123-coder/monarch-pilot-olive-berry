import { i as __toESM } from "../_runtime.mjs";
import { b as require_jsx_runtime, q as require_react } from "../_libs/@tanstack/react-router+[...].mjs";
import { n as TSS_SERVER_FUNCTION, r as getServerFnById, t as createServerFn } from "./ssr.mjs";
import { a as ImagePlus, i as Plus, r as Send, t as X } from "../_libs/lucide-react.mjs";
//#region node_modules/.nitro/vite/services/ssr/assets/routes-CKX_EXI1.js
var import_react = /* @__PURE__ */ __toESM(require_react());
var import_jsx_runtime = require_jsx_runtime();
var createSsrRpc = (functionId) => {
	const url = "/_serverFn/" + functionId;
	const serverFnMeta = { id: functionId };
	const fn = async (...args) => {
		return (await getServerFnById(functionId, { origin: "server" }))(...args);
	};
	return Object.assign(fn, {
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
var askGrok = createServerFn({ method: "POST" }).validator((input) => clean(input)).handler(createSsrRpc("c934df3e526f3570e1a7f17300945b14fae992187bb6e4db2e6e1e69bcb3fd24"));
var STORAGE_KEY = "wahj-chat-v1";
function uid() {
	return Math.random().toString(36).slice(2, 10);
}
async function shrinkImage(file) {
	const bitmap = await createImageBitmap(file);
	const scale = Math.min(1, 1024 / Math.max(bitmap.width, bitmap.height));
	const w = Math.max(1, Math.round(bitmap.width * scale));
	const h = Math.max(1, Math.round(bitmap.height * scale));
	const canvas = document.createElement("canvas");
	canvas.width = w;
	canvas.height = h;
	const ctx = canvas.getContext("2d");
	if (!ctx) throw new Error("canvas");
	ctx.drawImage(bitmap, 0, 0, w, h);
	bitmap.close();
	return canvas.toDataURL("image/jpeg", .72);
}
function Home() {
	const [messages, setMessages] = (0, import_react.useState)([]);
	const [draft, setDraft] = (0, import_react.useState)("");
	const [pending, setPending] = (0, import_react.useState)([]);
	const [busy, setBusy] = (0, import_react.useState)(false);
	const [error, setError] = (0, import_react.useState)("");
	const [hydrated, setHydrated] = (0, import_react.useState)(false);
	const scroller = (0, import_react.useRef)(null);
	const fileRef = (0, import_react.useRef)(null);
	(0, import_react.useEffect)(() => {
		try {
			const raw = localStorage.getItem(STORAGE_KEY);
			if (raw) setMessages(JSON.parse(raw));
		} catch {}
		setHydrated(true);
	}, []);
	(0, import_react.useEffect)(() => {
		if (!hydrated) return;
		localStorage.setItem(STORAGE_KEY, JSON.stringify(messages.map((m) => ({
			...m,
			images: m.images?.slice(0, 1)
		}))));
	}, [messages, hydrated]);
	(0, import_react.useEffect)(() => {
		const el = scroller.current;
		if (el) el.scrollTop = el.scrollHeight;
	}, [
		messages,
		busy,
		pending
	]);
	async function onFiles(list) {
		if (!list) return;
		const next = [];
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
		if (busy || !text && pending.length === 0) return;
		setError("");
		setBusy(true);
		const images = pending;
		const userMsg = {
			id: uid(),
			role: "user",
			text,
			images
		};
		const history = messages.map((m) => ({
			role: m.role,
			text: m.text
		}));
		setMessages((m) => [...m, userMsg]);
		setDraft("");
		setPending([]);
		try {
			const result = await askGrok({ data: {
				history,
				prompt: text,
				images
			} });
			if (!result.ok) {
				setError(result.error);
				return;
			}
			setMessages((m) => [...m, {
				id: uid(),
				role: "assistant",
				text: result.text
			}]);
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
	return /* @__PURE__ */ (0, import_jsx_runtime.jsxs)("main", {
		className: "mx-auto flex h-dvh max-w-2xl flex-col bg-bg",
		children: [
			/* @__PURE__ */ (0, import_jsx_runtime.jsxs)("header", {
				className: "flex items-center justify-between border-b border-border px-4 py-3",
				children: [/* @__PURE__ */ (0, import_jsx_runtime.jsxs)("div", { children: [/* @__PURE__ */ (0, import_jsx_runtime.jsx)("h1", {
					className: "text-lg font-semibold tracking-tight",
					children: "وهج"
				}), /* @__PURE__ */ (0, import_jsx_runtime.jsx)("p", {
					className: "text-sm text-muted",
					children: "دردشة مع صور"
				})] }), /* @__PURE__ */ (0, import_jsx_runtime.jsxs)("button", {
					type: "button",
					onClick: reset,
					className: "inline-flex min-h-11 items-center gap-2 rounded-md border border-border bg-surface px-3 text-sm text-fg",
					children: [/* @__PURE__ */ (0, import_jsx_runtime.jsx)(Plus, {
						className: "size-4",
						strokeWidth: 1.75
					}), "جديد"]
				})]
			}),
			/* @__PURE__ */ (0, import_jsx_runtime.jsxs)("div", {
				ref: scroller,
				className: "flex-1 space-y-3 overflow-y-auto px-4 py-4",
				children: [
					messages.length === 0 && !busy && /* @__PURE__ */ (0, import_jsx_runtime.jsxs)("div", {
						className: "mt-16 text-center",
						children: [/* @__PURE__ */ (0, import_jsx_runtime.jsx)("p", {
							className: "text-base text-fg",
							children: "اسأل أي شيء، أو أرفق صورة."
						}), /* @__PURE__ */ (0, import_jsx_runtime.jsx)("p", {
							className: "mt-2 text-sm text-muted",
							children: "حتى ثلاث صور في الرسالة الواحدة."
						})]
					}),
					messages.map((m) => /* @__PURE__ */ (0, import_jsx_runtime.jsxs)("article", {
						className: m.role === "user" ? "ms-8 rounded-lg bg-user px-4 py-3" : "me-8 rounded-lg border border-border bg-surface px-4 py-3",
						children: [
							/* @__PURE__ */ (0, import_jsx_runtime.jsx)("p", {
								className: "mb-1 text-xs text-muted",
								children: m.role === "user" ? "أنت" : "وهج"
							}),
							m.images && m.images.length > 0 && /* @__PURE__ */ (0, import_jsx_runtime.jsx)("div", {
								className: "mb-2 flex flex-wrap gap-2",
								children: m.images.map((src) => /* @__PURE__ */ (0, import_jsx_runtime.jsx)("img", {
									src,
									alt: "",
									className: "h-28 w-28 rounded-md object-cover"
								}, src.slice(0, 48)))
							}),
							m.text ? /* @__PURE__ */ (0, import_jsx_runtime.jsx)("p", {
								className: "whitespace-pre-wrap text-sm text-fg",
								children: m.text
							}) : null
						]
					}, m.id)),
					busy && /* @__PURE__ */ (0, import_jsx_runtime.jsx)("p", {
						className: "me-8 rounded-lg border border-border bg-surface px-4 py-3 text-sm text-muted",
						children: "يكتب…"
					})
				]
			}),
			/* @__PURE__ */ (0, import_jsx_runtime.jsxs)("form", {
				className: "border-t border-border bg-bg px-4 py-3",
				onSubmit: (e) => {
					e.preventDefault();
					send();
				},
				children: [
					pending.length > 0 && /* @__PURE__ */ (0, import_jsx_runtime.jsx)("div", {
						className: "mb-2 flex gap-2",
						children: pending.map((src, i) => /* @__PURE__ */ (0, import_jsx_runtime.jsxs)("div", {
							className: "relative",
							children: [/* @__PURE__ */ (0, import_jsx_runtime.jsx)("img", {
								src,
								alt: "",
								className: "h-16 w-16 rounded-md object-cover"
							}), /* @__PURE__ */ (0, import_jsx_runtime.jsx)("button", {
								type: "button",
								"aria-label": "حذف الصورة",
								className: "absolute -top-2 -start-2 flex size-7 items-center justify-center rounded-full bg-raised text-fg",
								onClick: () => setPending((p) => p.filter((_, j) => j !== i)),
								children: /* @__PURE__ */ (0, import_jsx_runtime.jsx)(X, { className: "size-3.5" })
							})]
						}, src.slice(20, 60) + i))
					}),
					error ? /* @__PURE__ */ (0, import_jsx_runtime.jsx)("p", {
						className: "mb-2 text-sm text-accent",
						children: error
					}) : null,
					/* @__PURE__ */ (0, import_jsx_runtime.jsxs)("div", {
						className: "flex items-end gap-2",
						children: [
							/* @__PURE__ */ (0, import_jsx_runtime.jsx)("input", {
								ref: fileRef,
								type: "file",
								accept: "image/*",
								multiple: true,
								className: "hidden",
								onChange: (e) => void onFiles(e.target.files)
							}),
							/* @__PURE__ */ (0, import_jsx_runtime.jsx)("button", {
								type: "button",
								"aria-label": "إرفاق صورة",
								disabled: busy || pending.length >= 3,
								onClick: () => fileRef.current?.click(),
								className: "flex size-11 shrink-0 items-center justify-center rounded-md border border-border bg-surface text-fg disabled:opacity-40",
								children: /* @__PURE__ */ (0, import_jsx_runtime.jsx)(ImagePlus, {
									className: "size-5",
									strokeWidth: 1.75
								})
							}),
							/* @__PURE__ */ (0, import_jsx_runtime.jsx)("textarea", {
								value: draft,
								rows: 1,
								placeholder: "اكتب رسالتك…",
								disabled: busy,
								onChange: (e) => setDraft(e.target.value),
								onKeyDown: (e) => {
									if (e.key === "Enter" && !e.shiftKey) {
										e.preventDefault();
										send();
									}
								},
								className: "max-h-32 min-h-11 flex-1 resize-none rounded-md border border-border bg-surface px-3 py-2.5 text-sm text-fg outline-none placeholder:text-muted"
							}),
							/* @__PURE__ */ (0, import_jsx_runtime.jsx)("button", {
								type: "submit",
								"aria-label": "إرسال",
								disabled: busy || !draft.trim() && pending.length === 0,
								className: "flex size-11 shrink-0 items-center justify-center rounded-md bg-accent text-accent-ink disabled:opacity-40",
								children: /* @__PURE__ */ (0, import_jsx_runtime.jsx)(Send, {
									className: "size-5",
									strokeWidth: 1.75
								})
							})
						]
					})
				]
			})
		]
	});
}
//#endregion
export { Home as component };
