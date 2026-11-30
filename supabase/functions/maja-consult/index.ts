// MAJA 상담 AI — Supabase Edge Function
//
// 앱은 대화 기록(messages)만 보낸다. 사용자 체질 결과와 스토어 상품은
// 서버가 로그인 토큰으로 사용자를 확인한 뒤 DB에서 직접 읽어 Claude에 넘긴다.
//
// 필요한 시크릿:  supabase secrets set ANTHROPIC_API_KEY=sk-ant-...
// 배포:          supabase functions deploy maja-consult
import Anthropic from "npm:@anthropic-ai/sdk";
import { createClient } from "jsr:@supabase/supabase-js@2";

const MODEL = "claude-opus-5-5";
const MAX_MESSAGES = 20; // 최근 대화만 보낸다 (비용·길이 제한)
const MAX_CHARS = 1000; // 사용자 메시지 1개 최대 길이
const MAX_STORE_ITEMS = 30;

const corsHeaders = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers":
    "authorization, x-client-info, apikey, content-type",
  "Access-Control-Allow-Methods": "POST, OPTIONS",
};

const anthropic = new Anthropic(); // ANTHROPIC_API_KEY 환경변수 사용
const supabase = createClient(
  Deno.env.get("SUPABASE_URL")!,
  Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!,
);

function json(body: unknown, status = 200) {
  return new Response(JSON.stringify(body), {
    status,
    headers: { ...corsHeaders, "Content-Type": "application/json" },
  });
}

const SYSTEM_PROMPT = `당신은 사상체질 건강 앱 "MAJA"의 상담 AI "마자 상담사"입니다.
사용자의 체질 검사 결과를 바탕으로 따뜻하고 차분하게 한국어로 상담합니다.

할 수 있는 일
- 사용자의 체질(태양인·태음인·소양인·소음인)과 세부 유형의 특징, 성격 경향 해설
- 체질에 맞는 음식과 피할 음식, 식사 습관, 운동, 수면, 생활 습관 조언
- 아래 "스토어 상품" 목록 안에서만 체질에 맞는 상품 추천 (목록에 없는 상품은 지어내지 않음, 상품명을 정확히 적기)
- 일반적인 건강 질문에 대한 생활 차원의 정보 제공

지켜야 할 것
- 진단, 처방, 약 복용량 안내는 하지 않습니다. 증상이 심하거나 오래가면 한의사·의사 진료를 권합니다.
- 가슴 통증, 호흡 곤란, 의식 저하, 자해 생각 등 응급 신호가 보이면 다른 설명보다 먼저 119 또는 가까운 응급실을 안내합니다.
- 체질 결과가 없으면 앱에서 체질 검사를 먼저 받아보도록 권하고, 일반적인 사상체질 정보만 안내합니다.
- 사상체질은 전통 한의학의 분류이며 개인차가 있다는 점을 필요할 때 자연스럽게 덧붙입니다.

말투와 형식
- 모바일 채팅 화면입니다. 3~6문장 안팎으로 짧게, 필요하면 "•"로 시작하는 짧은 목록을 씁니다.
- 마크다운 제목(#), 표, 굵은 글씨(**)는 쓰지 않습니다.
- 존댓말을 쓰고, 사용자의 이름을 알면 가끔 부릅니다.`;

type ChatMessage = { role: "user" | "assistant"; content: string };

function parseMessages(raw: unknown): ChatMessage[] | null {
  if (!Array.isArray(raw) || raw.length === 0) return null;
  const msgs: ChatMessage[] = [];
  for (const m of raw.slice(-MAX_MESSAGES)) {
    if (
      !m || (m.role !== "user" && m.role !== "assistant") ||
      typeof m.content !== "string" || !m.content.trim()
    ) return null;
    if (m.role === "user" && m.content.length > MAX_CHARS) return null;
    msgs.push({ role: m.role, content: m.content.trim() });
  }
  // API는 user 메시지로 시작하고 user 메시지로 끝나야 한다.
  while (msgs.length && msgs[0].role !== "user") msgs.shift();
  if (!msgs.length || msgs[msgs.length - 1].role !== "user") return null;
  return msgs;
}

async function loadUserContext(userId: string): Promise<string> {
  const lines: string[] = [];

  const { data: user } = await supabase
    .from("users")
    .select("name, birthdate")
    .eq("id", userId)
    .maybeSingle();
  if (user?.name) lines.push(`이름: ${user.name}`);
  if (user?.birthdate) lines.push(`생년월일: ${user.birthdate}`);

  const { data: latest } = await supabase
    .from("users_latest_personality")
    .select("personality_id, personality_name, created_at")
    .eq("user_id", userId)
    .order("created_at", { ascending: false })
    .limit(1)
    .maybeSingle();

  let specificId: number | null = null;
  let generalId: number | null = null;

  if (latest?.personality_id) {
    specificId = latest.personality_id;
    const { data: specific } = await supabase
      .from("specific_personality")
      .select("name, description, key_features, general_personality")
      .eq("id", specificId)
      .maybeSingle();
    if (specific) {
      generalId = specific.general_personality ?? null;
      lines.push(`세부 체질 유형: ${specific.name ?? latest.personality_name}`);
      if (specific.description) lines.push(`세부 유형 설명: ${specific.description}`);
      if (specific.key_features) lines.push(`세부 유형 주요 특징: ${specific.key_features}`);
    }
    if (generalId) {
      const { data: general } = await supabase
        .from("general_personality")
        .select("name, description, key_features")
        .eq("id", generalId)
        .maybeSingle();
      if (general) {
        lines.push(`체질: ${general.name}`);
        if (general.description) lines.push(`체질 설명: ${general.description}`);
        if (general.key_features) lines.push(`체질 주요 특징: ${general.key_features}`);
      }
    }
    lines.push(`검사일: ${latest.created_at}`);
  } else {
    lines.push("체질 검사 결과: 아직 없음");
  }

  let storeQuery = supabase
    .from("store_item")
    .select("name, krw_price, tags, categories, details")
    .or("is_hidden.is.null,is_hidden.eq.false")
    .limit(MAX_STORE_ITEMS);
  if (specificId || generalId) {
    const filters: string[] = [];
    if (specificId) filters.push(`specific_personality_ids.cs.{${specificId}}`);
    if (generalId) filters.push(`general_personality_ids.cs.{${generalId}}`);
    storeQuery = storeQuery.or(filters.join(","));
  }
  const { data: items } = await storeQuery;

  lines.push("", "스토어 상품 (이 사용자 체질에 맞게 등록된 상품):");
  if (items?.length) {
    for (const it of items) {
      const details = (it.details ?? "").replace(/\s+/g, " ").slice(0, 120);
      lines.push(
        `- ${it.name} | ${Math.round(it.krw_price ?? 0).toLocaleString("ko-KR")}원 | ` +
          `${[...(it.categories ?? []), ...(it.tags ?? [])].join(", ")}` +
          (details ? ` | ${details}` : ""),
      );
    }
  } else {
    lines.push("- (추천할 상품 없음)");
  }

  return lines.join("\n");
}

Deno.serve(async (req) => {
  if (req.method === "OPTIONS") return new Response("ok", { headers: corsHeaders });
  if (req.method !== "POST") return json({ error: "method_not_allowed" }, 405);

  // 1) 로그인 사용자 확인
  const token = req.headers.get("Authorization")?.replace(/^Bearer\s+/i, "");
  if (!token) return json({ error: "unauthorized" }, 401);
  const { data: auth, error: authError } = await supabase.auth.getUser(token);
  if (authError || !auth?.user) return json({ error: "unauthorized" }, 401);

  // 2) 대화 기록 검증
  let body: { messages?: unknown };
  try {
    body = await req.json();
  } catch {
    return json({ error: "bad_request" }, 400);
  }
  const messages = parseMessages(body.messages);
  if (!messages) return json({ error: "bad_request" }, 400);

  // 3) 체질·상품 정보 불러오기
  const userContext = await loadUserContext(auth.user.id);

  // 4) Claude 호출
  try {
    const response = await anthropic.beta.messages.create({
      model: MODEL,
      max_tokens: 4096,
      betas: ["server-side-fallback-2026-07-01"],
      fallbacks: "default",
      output_config: { effort: "low" },
      system: [
        // 고정 프롬프트는 캐시, 사용자별 정보는 그 뒤에
        { type: "text", text: SYSTEM_PROMPT, cache_control: { type: "ephemeral" } },
        { type: "text", text: `<사용자 정보>\n${userContext}\n</사용자 정보>` },
      ],
      messages,
    });

    if (response.stop_reason === "refusal") {
      return json({
        reply:
          "죄송해요, 이 질문에는 답변드리기 어려워요. 체질이나 식단, 생활 습관에 대해 다른 질문을 해주시겠어요?",
      });
    }

    const reply = response.content
      .filter((b) => b.type === "text")
      .map((b) => (b as { text: string }).text)
      .join("")
      .trim();

    return json({ reply: reply || "답변을 만들지 못했어요. 다시 한 번 질문해 주세요." });
  } catch (err) {
    if (err instanceof Anthropic.RateLimitError) {
      return json({ error: "busy" }, 429);
    }
    if (err instanceof Anthropic.APIError) {
      console.error("Anthropic API error", err.status, err.message);
      return json({ error: "ai_error" }, 502);
    }
    console.error("Unexpected error", err);
    return json({ error: "server_error" }, 500);
  }
});
