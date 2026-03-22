import { assert } from "./errors";
import { supabase } from "./supabase";
import {
  type Restaurant,
  type Tag,
  type Zone,
  type Mall,
  restaurantSchema,
  tagSchema,
  zoneSchema,
  mallSchema,
} from "./types";
import { z } from "zod";

export async function getZones(): Promise<Zone[]> {
  const { data, error } = await supabase
    .from("zones")
    .select("*")
    .order("name");

  assert(!error, `Error fetching zones: ${error?.message}`);

  const result = z.array(zoneSchema).safeParse(data);

  assert(
    result.success,
    `Error parsing zones: ${result.error && z.prettifyError(result.error!)}`,
  );

  return result.data;
}

export async function getMalls(): Promise<Mall[]> {
  const { data, error } = await supabase
    .from("malls")
    .select("*")
    .order("name");

  assert(!error, `Error fetching malls: ${error?.message}`);

  const result = z.array(mallSchema).safeParse(data);

  assert(
    result.success,
    `Error parsing malls: ${result.error && z.prettifyError(result.error!)}`,
  );

  return result.data;
}

export async function getTags(): Promise<Tag[]> {
  const { data, error } = await supabase.from("tags").select("*").order("name");

  assert(!error, `Error fetching tags: ${error?.message}`);

  const result = z.array(tagSchema).safeParse(data);

  assert(
    result.success,
    `Error parsing tags: ${result.error && z.prettifyError(result.error!)}`,
  );

  return result.data;
}

export async function getRestaurants(): Promise<Restaurant[]> {
  const { data, error } = await supabase
    .from("restaurants")
    .select(
      `
      *,
      locations (*),
      restaurant_tags (
        tags (*)
      )
    `,
    )
    .order("name");

  assert(!error, `Error fetching restaurants: ${error?.message}`);

  const result = z.array(restaurantSchema).safeParse(data);

  assert(
    result.success,
    `Error parsing restaurants: ${result.error && z.prettifyError(result.error!)}`,
  );

  return result.data;
}

export async function getRestaurantBySlug(
  slug: string,
): Promise<Restaurant | null> {
  const { data, error } = await supabase
    .from("restaurants")
    .select(
      `
      *,
      locations (*),
      restaurant_tags (
        tags (*)
      )
    `,
    )
    .eq("slug", slug)
    .maybeSingle();

  console.log(data, error);
  assert(!error, `Error fetching restaurant by slug: ${error?.message}`);

  const result = restaurantSchema.safeParse(data);

  assert(
    result.success,
    `Error parsing restaurant by slug: ${result.error && z.prettifyError(result.error!)}`,
  );

  return result.data;
}
