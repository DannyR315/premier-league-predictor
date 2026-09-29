import { NextResponse } from "next/server";
import { prisma } from "@/lib/prisma";

// Hit daily by the Vercel cron in vercel.json. Supabase's free tier pauses
// projects after ~7 days without database activity, which happens mid-season
// once everyone has submitted predictions — a trivial query keeps it awake.
export async function GET(request: Request): Promise<NextResponse> {
  const secret = process.env.CRON_SECRET;
  if (!secret || request.headers.get("authorization") !== `Bearer ${secret}`) {
    return NextResponse.json({ error: "Unauthorized" }, { status: 401 });
  }

  await prisma.$queryRaw`SELECT 1`;

  return NextResponse.json({ ok: true });
}
