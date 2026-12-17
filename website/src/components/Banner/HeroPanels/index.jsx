import "./index.less";

/** Bloco de código simples: cada linha tem o seu texto e cor. */
function Code({lines}) {
  return (
    <pre className="hero-panel hero-panel--code">
      {lines.map((segments, i) => (
        <div key={i} style={{minHeight: "1.6em"}}>
          {segments.map(([text, color], j) => (
            <span key={j} style={{color}}>{text}</span>
          ))}
        </div>
      ))}
    </pre>
  );
}

const TEXT = "#C9D4EA"; // texto comum, variáveis, pontuação
const PURPLE = "#C4A7E7"; // const
const CYAN = "#22D3EE"; // _req, _db, _out, _val
const GREEN = "#86EFAC"; // strings

/** 1. Service-Code — services/pedidos/get.js */
export function ServiceCodePanel() {
  return (
    <Code
      className="hero-panel__service"
      lines={[
        [["const ", PURPLE], ["concluido = ", TEXT], ["_req", CYAN], [".getBoolean(", TEXT], ["'concluido'", GREEN], [")", TEXT]],
        [["const ", PURPLE], ["dia = ", TEXT], ["_req", CYAN], [".getSQLDate(", TEXT], ["'dia'", GREEN], [")", TEXT]],
        [["const ", PURPLE], ["pedidos = ", TEXT], ["_db", CYAN], [".form(", TEXT], ["'pedido'", GREEN], [")", TEXT]],
        [[" .where(", TEXT]],
        [["   ", TEXT], ["_db", CYAN], [".where(", TEXT], ["'concluido'", GREEN], [").equals(concluido)", TEXT]],
        [["   .and(", TEXT], ["_db", CYAN], [".where(", TEXT], ["'dia'", GREEN], [").greaterOrEqualsThan(dia))", TEXT]],
        [[" ).all()", TEXT]],
        [],
        [["_out", CYAN], [".json(", TEXT]],
        [["  ", TEXT], ["_val", CYAN], [".map().set(", TEXT], ["'pedidos'", GREEN], [", pedidos)", TEXT]],
        [[")", TEXT]],
      ]}
    />
  );
}

/** 2. OpenAPI — endpoints gerados automaticamente. */
export function OpenApiPanel() {
  const routes = [
    {method: "GET", path: "/pedido", params: ["concluido", "dia"], active: true},
    {method: "POST", path: "/pedido", params: ["cliente"]},
    {method: "DELETE", path: "/pedido", params: ["uid"]},
    {method: "GET", path: "/cliente/list", params: []},
    {method: "GET", path: "/produto/list", params: []},
  ];
  return (
    <div className="hero-panel hero-panel--api">
      {routes.map((r) => (
        <div key={r.method + r.path} className={`hero-panel__route ${r.active ? "is-active" : ""}`}>
          <span className={`hero-panel__method hero-panel__method--${r.method.toLowerCase()}`}>
            {r.method}
          </span>
          <span className="hero-panel__path">{r.path}</span>
          {r.params.map((p) => (
            <span key={p} className="hero-panel__chip">{p}</span>
          ))}
        </div>
      ))}
    </div>
  );
}

/** 3. Service-Client — consumo do serviço no frontend. */
function CodeClient({lines}) {
  return (
    <pre className="hero-panel hero-panel--code-client">
      {lines.map((segments, i) => (
        <div key={i} style={{minHeight: "1.6em"}}>
          {segments.map(([text, color], j) => (
            <span key={j} style={{color}}>{text}</span>
          ))}
        </div>
      ))}
    </pre>
  );
}

export function ServiceClientPanel() {
  return (
    <div className="hero-panel">
      <CodeClient
        lines={[
          [["_service({", CYAN]],
          [["  url:", TEXT], ["'pedidos'", GREEN]],
          [["  data: { concluido:", TEXT], [" true, ", CYAN], ["dia:", TEXT], ["'2026-08-25'", GREEN], ["}", TEXT]],
          [["  start: () => setLoading", TEXT], ["(true)", CYAN], [",", TEXT]],
          [["  success: ({ json }) => setPedidos(json.pedidos),", TEXT]],
          [["  fail: (error) => "]],
          [["     console.error", TEXT], ["(", TEXT], ["'Falha nos pedidos.'", GREEN], [", error),", TEXT]],
          [["  end: () =>", TEXT], ["setLoading", TEXT], ["(false)", CYAN], [",", TEXT]],
          [["})", TEXT]],
        ]}
      />
      <div className="hero-panel__status">
        <div className="hero-panel__progress">
        </div>
        <span>26/08</span>
        <span className="hero-panel__badge">concluído</span>
      </div>
    </div>
  );
}

/** 4. Diagrama — entidades ligadas, representando o modelo de dados. */
export function DiagramPanel() {
  const boxes = [
    {name: "cliente", fields: ["nome", "email"], x: 10, y: 20},
    {name: "produto", fields: ["nome", "preco"], x: 10, y: 160},
    {name: "pedido", fields: ["cliente_id", "produto_id", "concluido", "dia"], x: 212, y: 65, active: true},
  ];
  return (
    <div className="hero-panel hero-panel--diagram">
      <svg className="hero-panel__lines" aria-hidden>
        {/* cliente → pedido.cliente_id */}
        <path className="line-top" d="M10 69 H175 V120 H210"/>
        {/* produto → pedido.produto_id */}
        <path className="line-bottom" d="M10 209 H175 V141 H210"/>
        {/* bolinhas na ponta, em cima da borda do pedido */}
        <circle className="dot-start" cx="210" cy="120" r="4"/>
        <circle className="dot-end" cx="210" cy="141" r="4"/>
      </svg>
      {boxes.map((b) => (
        <div
          key={b.name}
          className={`hero-panel__box ${b.active ? "is-active" : ""}`}
          style={{left: b.x, top: b.y}}
        >
          <strong>{b.name}</strong>
          {b.fields.map((f) => (
            <span key={f} className={f.endsWith("_id") ? "is-fk" : ""}>{f}</span>
          ))}
        </div>
      ))}
    </div>
  );
}

/** Seta dos selects (compartilhada pelos painéis de formulário). */
function Chevron() {
  return (
    <svg className="hero-panel__chevron" viewBox="0 0 12 8" aria-hidden>
      <path
        d="M1 1.5 6 6.5 11 1.5"
        fill="none"
        stroke="currentColor"
        strokeWidth="1.8"
        strokeLinecap="round"
        strokeLinejoin="round"
      />
    </svg>
  );
}

/** 5. Fields Builder — construtor de campos do backoffice. */
export function FormBuilderPanel() {
  const rows = [
    {label: "Título", value: "Cliente"},
    {label: "Coluna", value: "cliente_id", toggle: "auto"},
    {label: "Tipo", value: "select", select: true},
    {label: "Link", value: "cliente:", accent: "nome", focus: true},
  ];
  const action = "Configurar";

  return (
    <div className="hero-panel hero-panel--form">
      <div className="hero-panel__head hero-panel__muted">
        <span>pedido · novo campo</span>
      </div>

      {rows.map((r) => (
        <div key={r.label} className="hero-panel__row">
          <span className="hero-panel__label hero-panel__muted">{r.label}</span>

          <div className={`hero-panel__input ${r.focus ? "is-active" : ""}`}>
            <span>
              {r.value}
              {r.accent && <span className="is-fk">{r.accent}</span>}
            </span>
            {r.select && <Chevron/>}
          </div>

          {r.toggle && (
            <span className="hero-panel__toggle">
              <i/>
              {r.toggle}
            </span>
          )}
        </div>
      ))}

      <div className="hero-panel__action">
        <span className="hero-panel__ghost">{action}</span>
      </div>
    </div>
  );
}
/** 6. Form no Backoffice — o formulário gerado automaticamente. */
export function GeneratedFormPanel() {
  return (
    <div className="hero-panel hero-panel--order">
      <div className="hero-panel__muted">PEDIDO</div>

      <label className="hero-panel__label hero-panel__label--strong">
        Cliente
        <span className="hero-panel__badge">cliente:nome</span>
      </label>
      <div className="hero-panel__input is-active">
        <span>Ana Ribeiro</span>
        <Chevron/>
      </div>

      <label className="hero-panel__label">Produto</label>
      <div className="hero-panel__input">
        <span>Caneca térmica</span>
        <Chevron/>
      </div>

      <div className="hero-panel__footer">
        <span className="hero-panel__toggle">
          <i/>
          Concluído
        </span>
        <span className="hero-panel__button">Guardar</span>
      </div>
    </div>
  );
}