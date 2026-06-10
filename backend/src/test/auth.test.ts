import request from "supertest";
import app from "../app";

describe("Auth APIs", () => {

  const testUser = {
    name: "Jest User",
    email: `jest${Date.now()}@test.com`,
    password: "Password123"
  };

  it("should register a user", async () => {

    const response = await request(app)
      .post("/api/auth/register")
      .send(testUser);

    expect(response.status).toBe(200);
    expect(response.body.email).toBe(testUser.email);

  });

  it("should login a user", async () => {

    const response = await request(app)
      .post("/api/auth/login")
      .send({
        email: testUser.email,
        password: testUser.password
      });

    expect(response.status).toBe(200);
    expect(response.body.token).toBeDefined();

  });

});