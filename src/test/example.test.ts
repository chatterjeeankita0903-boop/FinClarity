import { describe, it, expect } from "vitest";
import { SHARED_OWNER_ID, withSharedOwnerId } from "@/lib/sharedData";

describe("example", () => {
  it("should pass", () => {
    expect(true).toBe(true);
  });
});

describe("shared data ownership", () => {
  it("assigns writes to the retained account even if another owner is supplied", () => {
    expect(withSharedOwnerId({ user_id: "another-account", amount: 1000 })).toEqual({
      user_id: SHARED_OWNER_ID,
      amount: 1000,
    });
  });
});
