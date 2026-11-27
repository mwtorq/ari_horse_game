import { handleRequest } from "../../src/router.ts";

export const runtime = "nodejs";
export const dynamic = "force-dynamic";

export async function GET(request: Request) {
  return handleRequest(request);
}
