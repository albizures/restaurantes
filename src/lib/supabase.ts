import { createClient } from "@supabase/supabase-js";
import { assert } from "./errors";

const url = import.meta.env.PUBLIC_SUPABASE_URL;
const anonKey = import.meta.env.PUBLIC_SUPABASE_ANON_KEY;

assert(
  url && anonKey,
  "Missing Supabase environment variables: PUBLIC_SUPABASE_URL and/or PUBLIC_SUPABASE_ANON_KEY",
);

export const supabase = createClient(url, anonKey);
