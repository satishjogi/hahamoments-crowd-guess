import { supabase } from "./supabase";

export type GuestSessionStatus = "ready" | "unconfigured";

let guestSessionPromise: Promise<GuestSessionStatus> | null = null;

/**
 * Reuse the persisted Supabase session when one exists. Otherwise create an
 * anonymous Auth user. The promise is shared so React StrictMode's
 * development effect replay cannot create duplicate guest users.
 */
export function ensureGuestSession(): Promise<GuestSessionStatus> {
  if (!supabase) return Promise.resolve("unconfigured");

  if (!guestSessionPromise) {
    const pending: Promise<GuestSessionStatus> = (async (): Promise<GuestSessionStatus> => {
      const { data, error } = await supabase.auth.getSession();
      if (error) throw error;
      if (data.session) return "ready";

      const { error: signInError } = await supabase.auth.signInAnonymously();
      if (signInError) throw signInError;
      return "ready";
    })().catch((error: unknown) => {
      guestSessionPromise = null;
      throw error;
    });
    guestSessionPromise = pending;
  }

  return guestSessionPromise;
}
