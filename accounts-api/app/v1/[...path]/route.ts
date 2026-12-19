import { handleRequest } from "../../../src/router.ts";

export const runtime = "nodejs";
export const dynamic = "force-dynamic";

async function run(request: Request) {
  return handleRequest(request);
}

export const GET = run;
export const POST = run;
export const PUT = run;
export const DELETE = run;
