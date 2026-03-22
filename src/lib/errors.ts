export type OkResult<D> = {
  ok: true;
  data: D;
};
export type FailResult<E = unknown> = {
  ok: false;
  error: E;
};

export type Result<D, E = unknown> = OkResult<D> | FailResult<E>;

export function okResult<D>(data: D): OkResult<D> {
  return {
    ok: true,
    data,
  };
}

export function failResult<E>(error: E): FailResult<E> {
  return {
    ok: false,
    error,
  };
}

export async function to<D, E = unknown>(
  promise: Promise<D>,
): Promise<Result<D, E>> {
  try {
    const data = await promise;

    return okResult(data);
  } catch (error) {
    return failResult(error as E);
  }
}

export function assert(
  condition: unknown,
  message: string,
  details?: Record<string, unknown>,
): asserts condition {
  if (!condition) {
    if (details) {
      // eslint-disable-next-line no-console
      console.error(details, message);
    }
    const error = new Error(message);
    // @ts-expect-error not standard
    Error.captureStackTrace?.(error, assert);
    throw error;
  }
}
