import { describe, expect, it, vi } from "vitest";

vi.mock("server-only", () => ({}));

const { isMissingTableError } = await import("./content");

describe("isMissingTableError", () => {
  it("detects PostgREST and Postgres missing-table codes", () => {
    expect(isMissingTableError({ code: "PGRST205", message: "Could not find the table" })).toBe(true);
    expect(isMissingTableError({ code: "42P01" })).toBe(true);
  });
  it("ignores other errors", () => {
    expect(isMissingTableError({ code: "42501" })).toBe(false);
    expect(isMissingTableError(null)).toBe(false);
    expect(isMissingTableError("boom")).toBe(false);
  });
});
