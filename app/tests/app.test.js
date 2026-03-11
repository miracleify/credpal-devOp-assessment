const request = require("supertest");
const app = require("../server");

describe("CredPal DevOps Assessment API", () => {

  test("GET /health should return healthy status", async () => {
    const res = await request(app).get("/health");

    expect(res.statusCode).toBe(200);
    expect(res.body).toEqual({
      status: "healthy"
    });
  });

  test("GET /status should return running status", async () => {
    const res = await request(app).get("/status");

    expect(res.statusCode).toBe(200);
    expect(res.body).toEqual({
      status: "running"
    });
  });

});