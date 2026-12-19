import { createServer } from "node:http";
import { handleRequest } from "./router.ts";

const PORT = Number(process.env.PORT ?? 8787);

const server = createServer(async (req, res) => {
  try {
    const host = req.headers.host ?? `127.0.0.1:${PORT}`;
    const url = `http://${host}${req.url ?? "/"}`;
    const headers = new Headers();
    for (const [k, v] of Object.entries(req.headers)) {
      if (typeof v === "string") headers.set(k, v);
      else if (Array.isArray(v)) headers.set(k, v.join(", "));
    }
    const chunks: Buffer[] = [];
    for await (const chunk of req) chunks.push(Buffer.isBuffer(chunk) ? chunk : Buffer.from(chunk));
    const bodyBuf = Buffer.concat(chunks);
    const request = new Request(url, {
      method: req.method,
      headers,
      body: ["GET", "HEAD"].includes(req.method ?? "GET") ? undefined : bodyBuf,
    });
    const response = await handleRequest(request);
    res.writeHead(response.status, Object.fromEntries(response.headers.entries()));
    res.end(Buffer.from(await response.arrayBuffer()));
  } catch (err) {
    res.writeHead(500, { "content-type": "application/json", "cache-control": "private, no-store" });
    res.end(JSON.stringify({ error: "internal_error" }));
    console.error("accounts-api error", err instanceof Error ? err.message : "unknown");
  }
});

server.listen(PORT, "127.0.0.1", () => {
  console.log(`accounts-api listening on http://127.0.0.1:${PORT}`);
});
