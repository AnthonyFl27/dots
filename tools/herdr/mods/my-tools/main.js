// The dropdown of the tab bar's arrow: Quiet mode, Files, Changes and Live ports.
// Opened as a popup by my-tabs with props { at: {x, y} | "pointer" }.
import { div, svg } from "gpui-kit";
import { v_flex, h_flex } from "gpui-base";
import { props, closeOverlay, openOverlay, theme, layout, shared, run, spaces, settings } from "herdr";

const ROW = 32;

function find(node, id) {
  if (node?.id === id) return node;
  for (const child of node?.children ?? []) {
    const found = find(child, id);
    if (found) return found;
  }
  return null;
}

// live-ports' popup has fixed row heights: head 40, group 34, row 54.
function portsHeight(d) {
  const groups = spaces().filter((s) => d.bySpace[s.id]?.length);
  const body = groups.length ? groups.reduce((h, s) => h + 34 + d.bySpace[s.id].length * 54, 0) : 44;
  return 40 + Math.min(440, body + (d.external.length ? 34 : 0));
}

export default class Tools {
  render() {
    const t = theme();
    const p = props() ?? {};
    const root = layout(), panel = find(root, "panel"), body = find(root, "panel-body");
    const shown = panel && !panel.hidden ? body?.active : null;
    const enabled = shared("workspace.panels") ?? ["files", "changes"];
    const ports = shared("live-ports") ?? { bySpace: {}, external: [] };
    const count = Object.values(ports.bySpace).reduce((n, l) => n + l.length, 0);
    const zoom = settings().zoom ?? 1;
    // A popup opened from here sits where this one was, right-aligned and still under the arrow.
    const next = (width, height) => {
      const a = p.at;
      return a && a !== "pointer" ? { x: Math.max(8, a.x + 200 * zoom - width * zoom), y: a.y } : "pointer";
    };
    const panelRow = (id, label, icon) => ({
      label, icon, on: shown === id,
      act: () => {
        if (shown === id) run("layout.hide", { id: "panel" });
        else { run("layout.select", { stack: "panel-body", child: id }); run("layout.show", { id: "panel" }); }
      },
    });
    const rows = [
      { label: "Quiet mode", icon: "mods/workspace-chrome/clock.svg", on: Boolean(shared("quiet.view")?.unlocked),
        act: () => openOverlay({ mod: "quiet-hours", kind: "popup", at: next(170), width: 170, height: 214, props: { role: "menu" } }) },
      ...(enabled.includes("files") ? [panelRow("files", "Files", "mods/files/folder.svg")] : []),
      panelRow("changes", "Changes", "mods/changes/changes.svg"),
      { label: "Ports", icon: "mods/live-ports/plug.svg", note: String(count),
        act: () => { const height = portsHeight(ports); openOverlay({ mod: "live-ports", kind: "popup", at: next(380), props: { view: "popup", height }, width: 380, height }); } },
    ];
    // Closes when the pointer leaves it (after it has been over it), so it needs no second click.
    return v_flex().id("tools").w_full().p(5).bg(t.popover).text_size(12.8)
      .on_hover((over) => { if (over) this.entered = true; else if (this.entered) closeOverlay(p.overlay); })
      .children(rows.map((r, i) => h_flex().id(`tool-${i}`).h(ROW).px(8).gap(9).items_center().rounded(7).cursor_pointer()
        .text_color(t.foreground).bg(r.on ? t.selected : t.popover).hover((s) => s.bg(t.hover))
        .on_click(() => { closeOverlay(p.overlay); r.act(); })
        .child(svg(r.icon).size(14).flex_none().text_color(r.on ? t.accent : t.muted))
        .child(div().flex_1().min_w(0).truncate().child(r.label))
        .when(Boolean(r.note), (el) => el.child(div().text_size(12).text_color(t.muted).child(r.note)))));
  }
}
