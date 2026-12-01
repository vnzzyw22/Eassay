import { describe, expect, it } from "vitest";
import { resolveStatus } from "./atividade-status";

describe("resolveStatus", () => {
  it("retorna 'devolvida' quando a redação foi devolvida pela professora mesmo após o prazo", () => {
    const prazoPassado = new Date(Date.now() - 86_400_000).toISOString();
    const status = resolveStatus(prazoPassado, {
      status: "rascunho",
      devolvida_em: new Date().toISOString(),
    });
    expect(status).toBe("devolvida");
  });

  it("retorna 'encerrada' quando o prazo venceu e a redação não foi devolvida nem entregue", () => {
    const prazoPassado = new Date(Date.now() - 86_400_000).toISOString();
    const status = resolveStatus(prazoPassado, {
      status: "rascunho",
      devolvida_em: null,
    });
    expect(status).toBe("encerrada");
  });

  it("retorna 'entregue' após o aluno reenviar a redação devolvida", () => {
    const prazoPassado = new Date(Date.now() - 86_400_000).toISOString();
    const status = resolveStatus(prazoPassado, {
      status: "entregue",
      devolvida_em: null,
    });
    expect(status).toBe("entregue");
  });
});