export const SHARED_OWNER_ID = '0700c970-2b05-45ad-80d3-3a9d8396ecc7';

export function withSharedOwnerId<T extends Record<string, unknown>>(record: T) {
  return { ...record, user_id: SHARED_OWNER_ID };
}