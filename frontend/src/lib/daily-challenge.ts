import { supabase } from "./supabase";

export type DailyQuestion = {
  id: string;
  prompt: string;
  options: [string, string];
  category: string;
};

export type DailyChallenge = {
  id: string;
  date: string;
  title: string;
  questions: DailyQuestion[];
};

type ChallengeRow = {
  id: string;
  challenge_date: string;
  title: string;
  challenge_questions: Array<{
    position: number;
    questions: {
      id: string;
      prompt: string;
      options: unknown;
      category: string;
    } | null;
  }>;
};

function malaysiaDate(): string {
  const parts = new Intl.DateTimeFormat("en-CA", {
    timeZone: "Asia/Kuala_Lumpur",
    year: "numeric",
    month: "2-digit",
    day: "2-digit",
  }).formatToParts(new Date());
  const part = (type: string) => parts.find((item) => item.type === type)?.value;
  return `${part("year")}-${part("month")}-${part("day")}`;
}

export async function fetchDailyChallenge(): Promise<DailyChallenge | null> {
  if (!supabase) return null;

  const { data, error } = await supabase
    .from("daily_challenges")
    .select(
      "id, challenge_date, title, challenge_questions(position, questions(id, prompt, options, category))",
    )
    .eq("challenge_date", malaysiaDate())
    .eq("timezone", "Asia/Kuala_Lumpur")
    .eq("status", "published")
    .maybeSingle();

  if (error) throw error;
  if (!data) return null;

  const challenge = data as unknown as ChallengeRow;
  const questions = [...challenge.challenge_questions]
    .sort((a, b) => a.position - b.position)
    .flatMap((item) => {
      const question = item.questions;
      if (!question || !Array.isArray(question.options)) return [];
      const options = question.options.filter(
        (option): option is string => typeof option === "string",
      );
      if (options.length !== 2) return [];
      return [{
        id: question.id,
        prompt: question.prompt,
        options: options as [string, string],
        category: question.category,
      }];
    });

  if (questions.length !== 5) {
    throw new Error("Today's published challenge must contain exactly five valid questions.");
  }

  return {
    id: challenge.id,
    date: challenge.challenge_date,
    title: challenge.title,
    questions,
  };
}
