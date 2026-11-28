import type { Game } from "./Game.ts";
import type { ShowRun } from "./showRuntime.ts";
import { cleanFarmName, FARM_NAME_MAX, BOY_HAIR, GIRL_HAIR, HAIR_COLOR, OUTFIT_SLOTS, PANTS, SHIRTS, SHOES, tackDef, type PlayerLook } from "./systems/appearance.ts";
import { firstEmptyStall, marketPrice } from "./systems/horses.ts";
import { npcById, STABLEHANDS } from "./systems/npcs.ts";
import {
  addBuff,
  addCoins,
  spendXp,
  restPerson,
  seasonLabel,
  addItem,
  bump,
  harvestPlot,
  markExplored,
  invQty,
  ownedHorses,
  plantSeed,
  takeItem,
  tryBreed,
  tryDeliver,
  type PlayerState,
} from "./systems/playerState.ts";
import { formatPlayTime } from "./systems/profiles.ts";
import { MAIN_QUESTS, SIDE_QUESTS, npcQuestFor, questProgressText } from "./systems/quests.ts";
import { backpackCategory, BREED_TIERS, BUYER_BLURB, BUYERS, itemById, itemsForShop, ownsMerHorse, SHOP_LABELS, standable, standPrice } from "./systems/shops.ts";
import type { HorseRecord, ManeStyle, ShopId, TailStyle } from "./systems/types.ts";
import { button, el } from "./ui.ts";
import type { Interactable } from "./world/builders.ts";
import { FAST_TRAVEL, L, REGIONS, WILDS, WORLD_HALF } from "./world/layout.ts";
import { heightAt } from "./world/terrain.ts";

const STAT_LABEL = (h: HorseRecord) =>
  `Jump ${h.stats.jumping} · Speed ${h.stats.speed} · Turn ${h.stats.turn} · Obedience ${h.stats.obedience} · Calm ${h.stats.calmness}`;

export class Menus {
  private g: Game;
  constructor(g: Game) {
    this.g = g;
  }
  private get p(): PlayerState {
    return this.g.p;
  }
  private get ui() {
    return this.g.ui;
  }

  open(it: Interactable) {
    switch (it.kind) {
      case "shop":
        return this.shop(String(it.data?.shop) as ShopId);
      case "npc":
        return this.npc(String(it.data?.npc));
      case "stall":
        return this.stall(Number(it.data?.index ?? 0));
      case "tack_rack":
        return this.tack();
      case "wash":
        return this.groom();
      case "wardrobe":
        return this.wardrobe();
      case "bed":
        return this.g.sleep();
      case "plot":
        return this.plot(Number(it.data?.index ?? 0));
      case "pasture_gate":
        return this.pasture();
      case "adopt_board":
        return this.adoptWild();
      case "notice_board":
        return this.notice();
      case "trailer":
        return this.trailer();
      case "mailbox":
        return this.mail();
      default:
        this.ui.toast(it.label);
    }
  }

  // ------------------------------------------------------------ shops

  shop(id: ShopId) {
    if (id === "horse_market") return this.market();
    if (id === "breeder") return this.breeder();
    const p = this.p;
    this.ui.modal(SHOP_LABELS[id], (body) => {
      const render = () => {
        body.innerHTML = "";
        el("div", "coins-line", `🪙 ${p.coins} coins · Level ${p.level}`, body);
        el("h3", "", "Buy", body);
        const list = el("div", "item-list", "", body);
        for (const item of itemsForShop(id, { ownsMerHorse: ownsMerHorse(p.horses) })) {
          const owned =
            (item.kind === "tack" && p.ownedTack.includes(item.id)) ||
            (item.kind === "outfit" && p.ownedOutfits.includes(item.id)) ||
            (item.kind === "upgrade" && p.upgrades.includes(item.effect ?? "")) ||
            (item.kind === "tool" && invQty(p, item.id) > 0);
          const row = el("div", "item", "", list);
          if (item.color !== undefined) el("span", "swatch", "", row).style.background = `#${item.color.toString(16).padStart(6, "0")}`;
          const info = el("div", "item-info", "", row);
          el("div", "item-name", item.name, info);
          el("div", "item-desc", item.desc, info);
          const locked = (item.level ?? 0) > p.level;
          const label = owned ? "Owned" : locked ? `Need Lv ${item.level}` : `${item.price} 🪙`;
          const b = button(label, () => {
            if (locked) return this.ui.toast(`Reach level ${item.level} to buy ${item.name}.`, "warn");
            if (p.coins < item.price) return this.ui.toast("Not enough coins.", "warn");
            addCoins(p, -item.price);
            if (item.kind === "tack") p.ownedTack.push(item.id);
            else if (item.kind === "outfit") p.ownedOutfits.push(item.id);
            else if (item.kind === "upgrade") {
              p.upgrades.push(item.effect!);
              this.g.applyRanchState();
              if (item.effect === "upgrade_paint") this.ui.toast("Great-Grandma Nina's barn is red again!", "good", 5000);
              if (item.effect === "upgrade_autocare") this.ui.toast("Barn Auto-Care is online — stalled horses get grain, hay, and water automatically.", "good", 5500);
            } else addItem(p, item.id);
            this.g.audio.coin();
            this.g.msgs(bump(p, "buy_any"));
            this.g.requestSave();
            render();
          });
          b.disabled = owned || locked;
          row.appendChild(b);
        }
        const buys = BUYERS[id] ?? [];
        if (buys.length) {
          el("h3", "", id === "plant" ? "Sell your harvest" : "Sell resources", body);
          el("p", "hint", BUYER_BLURB[id] ?? "They'll buy what they need from your bag.", body);
          const sellable = buys.filter((s) => invQty(p, s) > 0);
          if (!sellable.length) {
            el("p", "item-desc", "Nothing they want in your bag right now.", body);
          } else {
            const sl = el("div", "item-list", "", body);
            let total = 0;
            for (const s of sellable) {
              const it = itemById(s)!;
              const qty = invQty(p, s);
              const price = it.sell ?? 1;
              total += price * qty;
              const row = el("div", "item", "", sl);
              const info = el("div", "item-info", "", row);
              el("div", "item-name", `${it.name} ×${qty}`, info);
              el("div", "item-desc", `${price} 🪙 each`, info);
              row.appendChild(
                button(`Sell 1 · ${price} 🪙`, () => {
                  takeItem(p, s);
                  addCoins(p, price);
                  this.g.audio.coin();
                  this.g.requestSave();
                  render();
                }),
              );
              if (qty > 1)
                row.appendChild(
                  button(`Sell all · ${price * qty} 🪙`, () => {
                    takeItem(p, s, qty);
                    addCoins(p, price * qty);
                    this.g.audio.coin();
                    this.g.requestSave();
                    render();
                  }, "btn primary"),
                );
            }
            if (sellable.length > 1)
              button(`Sell everything · ${total} 🪙`, () => {
                for (const s of sellable) {
                  const it = itemById(s)!;
                  const qty = invQty(p, s);
                  takeItem(p, s, qty);
                  addCoins(p, (it.sell ?? 1) * qty);
                }
                this.g.audio.coin();
                this.g.ui.toast(`Sold your goods for ${total} coins.`, "good");
                this.g.requestSave();
                render();
              }, "btn primary", body);
          }
        }
      };
      render();
    });
  }

  private market() {
    const p = this.p;
    this.ui.modal("Rosa’s Horses", (body) => {
      const render = () => {
        body.innerHTML = "";
        el("div", "coins-line", `🪙 ${p.coins} · ${p.xp} XP · Stalls used ${ownedHorses(p).filter((h) => h.stallIndex !== null).length}/5`, body);
        el("h3", "", "Trained horses (experience)", body);
        el("p", "hint", `Three stronger mounts — 55–300 XP. Stock changes every 5 days. You have ${p.xp} XP.`, body);
        const xpList = el("div", "item-list", "", body);
        for (const h of p.xpMarket) {
          const row = el("div", "item", "", xpList);
          const info = el("div", "item-info", "", row);
          el("div", "item-name", `${h.name} — ${h.breed} ${h.sex}`, info);
          el("div", "item-desc", `${STAT_LABEL(h)} · trained · tier ${h.tier}`, info);
          const xp = h.xpCost ?? 55;
          row.appendChild(
            button(`${xp} XP`, () => {
              const stall = firstEmptyStall(p.horses);
              if (stall === null) return this.ui.toast("All 5 stalls are full.", "warn");
              if (!spendXp(p, xp)) return this.ui.toast(`Need ${xp} XP (you have ${p.xp}).`, "warn");
              p.xpMarket = p.xpMarket.filter((x) => x !== h);
              delete h.xpCost;
              h.owned = true;
              h.stallIndex = stall;
              h.tackId = p.tackId || "english_brown";
              p.horses.push(h);
              this.g.syncHorses();
              this.g.world.barn.stalls[stall]!.setPlate(h.name);
              this.g.msgs(bump(p, "buy_any"));
              this.ui.toast(`${h.name} joins for ${xp} XP — stall ${stall + 1}.`, "good");
              this.g.requestSave();
              render();
            }),
          );
        }
        el("h3", "", "For sale (coins)", body);
        el("p", "hint", "5–10 horses at a time. Stock changes every 3 days. Rosa always keeps one beginner for 275 coins.", body);
        const list = el("div", "item-list", "", body);
        const coinStock = [...p.market].sort((a, b) => (a.listPrice != null ? 0 : 1) - (b.listPrice != null ? 0 : 1));
        for (const h of coinStock) {
          const row = el("div", "item", "", list);
          const info = el("div", "item-info", "", row);
          const beginner = h.listPrice != null;
          el("div", "item-name", `${beginner ? "★ " : ""}${h.name} — ${h.breed} ${h.sex}`, info);
          el("div", "item-desc", beginner ? `${STAT_LABEL(h)} · beginner` : STAT_LABEL(h), info);
          const price = marketPrice(h);
          row.appendChild(
            button(`${price} 🪙`, () => {
              const stall = firstEmptyStall(p.horses);
              if (stall === null) return this.ui.toast("All 5 stalls are full.", "warn");
              if (p.coins < price) return this.ui.toast("Not enough coins.", "warn");
              addCoins(p, -price);
              p.market = p.market.filter((x) => x !== h);
              delete h.listPrice;
              h.owned = true;
              h.stallIndex = stall;
              h.tackId = p.tackId || "english_brown";
              p.horses.push(h);
              this.g.syncHorses();
              this.g.world.barn.stalls[stall]!.setPlate(h.name);
              this.g.msgs(bump(p, "buy_any"));
              this.ui.toast(`${h.name} will be delivered to stall ${stall + 1}.`, "good");
              this.g.requestSave();
              render();
            }),
          );
        }
        el("h3", "", "Sell one of your horses", body);
        const sl = el("div", "item-list", "", body);
        for (const h of ownedHorses(p)) {
          if (h.id === p.activeHorseId) continue;
          const row = el("div", "item", "", sl);
          el("div", "item-name", `${h.name} (${h.breed})`, el("div", "item-info", "", row));
          const price = Math.round(marketPrice(h) * 0.6);
          row.appendChild(
            button(`Sell ${price} 🪙`, () => {
              if (!confirm(`Sell ${h.name}? This can't be undone.`)) return;
              p.horses = p.horses.filter((x) => x !== h);
              addCoins(p, price);
              if (h.stallIndex !== null) this.g.world.barn.stalls[h.stallIndex]!.setPlate("");
              this.g.syncHorses();
              this.g.requestSave();
              render();
            }),
          );
        }
      };
      render();
    });
  }

  private breeder() {
    const p = this.p;
    this.ui.modal("Juan’s Breeding Barn", (body) => {
      const mares = ownedHorses(p).filter((h) => h.sex === "mare");
      const stallions = ownedHorses(p).filter((h) => h.sex === "stallion");
      el("p", "", "Pick a mare and a stallion you own. The foal is born the next morning in a free stall.", body);
      const ms = el("select", "", "", body);
      for (const h of mares) el("option", "", h.name, ms).value = h.id;
      const ss = el("select", "", "", body);
      for (const h of stallions) el("option", "", h.name, ss).value = h.id;
      if (!mares.length || !stallions.length) el("p", "warn", "You need at least one mare and one stallion. Rosa sells both, and wild horses can be tamed.", body);
      const list = el("div", "item-list", "", body);
      for (const t of BREED_TIERS) {
        const row = el("div", "item", "", list);
        const info = el("div", "item-info", "", row);
        el("div", "item-name", `${t.name} (Lv ${t.level})`, info);
        const res = Object.entries(t.resources).map(([k, v]) => `${v}× ${itemById(k)?.name ?? k}`).join(", ");
        el("div", "item-desc", `${t.desc} Costs ${t.coins} coins + ${t.xp} XP${res ? ` + ${res}` : ""}.`, info);
        row.appendChild(
          button("Breed", () => {
            const msg = tryBreed(p, t.id, ms.value, ss.value);
            this.ui.toast(msg, msg.includes("booked") ? "good" : "warn", 5000);
            this.g.requestSave();
          }),
        );
      }
    });
  }

  // ------------------------------------------------------------ npc

  private npc(id: string) {
    const def = npcById(id);
    if (!def) return;
    const p = this.p;
    const g = this.g;
    g.audio.chime();
    this.ui.modal(`${def.name} — ${def.role}`, (body, close) => {
      el("p", "greet", def.greeting, body);
      markExplored(p, `talk_${id}`);
      g.msgs(bump(p, "talk"));
      if (def.pitch?.length || def.tips?.length) {
        const row = el("div", "chat-btns", "", body);
        const chat = el("div", "chat", "", body);
        const say = (t: string) => {
          el("p", "chat-line", `${def.name}: “${t}”`, chat);
          chat.scrollTop = chat.scrollHeight;
        };
        let pi = 0;
        let ti = 0;
        const pitch = def.pitch ?? [];
        const tips = def.tips ?? [];
        if (pitch.length) button("What do you sell?", () => say(pitch[pi++ % pitch.length]!), "btn", row);
        if (tips.length) button("Any tips for me?", () => say(tips[ti++ % tips.length]!), "btn", row);
      }
      const delivered = tryDeliver(p, id);
      if (delivered) {
        el("p", "good", "Thanks so much! That's exactly what I needed.", body);
        g.msgs(delivered);
      }
      const day = p.clock.dayIndex;
      const existing = p.quests.find((q) => q.giver === id && q.day === day);
      if (existing) {
        el("div", "quest-box", `${existing.title}: ${existing.blurb} — ${questProgressText(existing)}`, body);
      } else {
        const q = npcQuestFor(id, day, p.counters);
        if (q) {
          const box = el("div", "quest-box", "", body);
          el("b", "", q.title, box);
          el("div", "", `${q.blurb}  Reward: ${q.rewardCoins} coins, ${q.rewardXp} XP${q.grants ? " + new area" : ""}.`, box);
          button(
            "Accept",
            () => {
              p.quests.push(q);
              g.ui.toast(`Quest accepted: ${q.title}`, "good");
              g.requestSave();
              close();
            },
            "btn primary",
            box,
          );
        }
      }
      const hand = STABLEHANDS.find((s) => s.id === id);
      if (hand) {
        const st = p.stablehands.find((s) => s.id === id)!;
        const box = el("div", "quest-box", "", body);
        el("div", "", `${hand.desc} Focus: ${hand.showFocus}. Wage ${hand.wage}/day.`, box);
        button(
          st.hired ? "Let go" : `Hire (${st.hireCost} 🪙)`,
          () => {
            if (!st.hired) {
              if (p.coins < st.hireCost) return g.ui.toast("Not enough coins.", "warn");
              addCoins(p, -st.hireCost);
              st.hired = true;
              g.ui.toast(`${st.name} will work your barn every morning.`, "good");
            } else st.hired = false;
            g.syncHands();
            g.requestSave();
            close();
          },
          "btn",
          box,
        );
      }
      const shopIt = g.world.interactables.find((i) => i.kind === "shop" && npcShop(id) === i.data?.shop);
      if (shopIt) button("Browse the shop", () => this.shop(String(shopIt.data!.shop) as ShopId), "btn primary", body);
    });
  }

  // ------------------------------------------------------------ barn

  private stall(index: number) {
    const p = this.p;
    const g = this.g;
    const here = ownedHorses(p).find((h) => h.stallIndex === index && !h.inPasture);
    const act = g.activeActor();
    this.ui.modal(`Stall ${index + 1}`, (body, close) => {
      if (here) {
        el("div", "item-name", `${here.name} — ${here.breed} ${here.sex}`, body);
        el("div", "item-desc", STAT_LABEL(here), body);
        const actor = g.horses.get(here.id);
        if (actor && actor.state === "stall")
          button(`Lead ${here.name} out`, () => {
            g.takeOut(here.id);
            close();
          }, "btn primary", body);
        else el("p", "", `${here.name} is out with you.`, body);
        button("Rename", () => {
          const n = prompt("New name", here.name)?.trim().slice(0, 16);
          if (n) {
            here.name = n;
            g.world.barn.stalls[index]!.setPlate(n);
            g.requestSave();
            close();
          }
        }, "btn", body);
      } else el("p", "", "This stall is empty and freshly bedded.", body);
      if (act && (act.state === "led" || act.state === "tied") && (!here || here.id === act.rec.id))
        button(`Put ${act.rec.name} in this stall`, () => {
          if (act.rec.stallIndex !== null && act.rec.stallIndex !== index) g.world.barn.stalls[act.rec.stallIndex]!.setPlate("");
          g.stableActive(index);
          g.world.barn.stalls[index]!.setPlate(act.rec.name);
          g.audio.door();
          g.requestSave();
          close();
        }, "btn primary", body);
    });
  }

  private pasture() {
    const p = this.p;
    const g = this.g;
    const act = g.activeActor();
    this.ui.modal("Pasture", (body, close) => {
      if (act && (act.state === "led" || act.state === "tied" || act.state === "ridden"))
        button(`Turn ${act.rec.name} out to graze`, () => {
          g.turnOut(act);
          close();
        }, "btn primary", body);
      const out = ownedHorses(p).filter((h) => h.inPasture);
      if (!out.length) el("p", "", "No horses are out right now.", body);
      for (const h of out)
        button(`Bring ${h.name} in`, () => {
          g.takeOut(h.id);
          close();
        }, "btn", body);
      const idle = ownedHorses(p).filter((h) => !h.inPasture && g.horses.get(h.id)?.state === "stall");
      for (const h of idle)
        button(`Send ${h.name} out from the stall`, () => {
          const a = g.horses.get(h.id)!;
          g.turnOut(a);
          close();
        }, "btn", body);
    });
  }

  /** Barn aisle sign — assign a tamed wild horse to an empty stall */
  private adoptWild() {
    const p = this.p;
    const g = this.g;
    const ready = g.adoptableWild();
    const free = firstEmptyStall(p.horses);
    this.ui.modal("Adopt a wild horse", (body, close) => {
      el(
        "p",
        "hint",
        "Pet (E) and feed (F) wild horses in the countryside until they trust you. At 70% trust, assign them a stall here. Mount (M) from 40%.",
        body,
      );
      el("div", "coins-line", `Stalls free: ${free === null ? 0 : 5 - ownedHorses(p).filter((h) => h.stallIndex !== null).length}/5`, body);
      if (free === null) el("p", "warn", "All 5 stalls are full — sell or move a horse first.", body);
      if (!ready.length) {
        el("p", "", "No wild horses are ready yet. Build trust to 70%, then come back.", body);
        return;
      }
      const list = el("div", "item-list", "", body);
      for (const a of ready) {
        const h = a.rec;
        const row = el("div", "item", "", list);
        const info = el("div", "item-info", "", row);
        el("div", "item-name", `${h.name} — ${h.breed}`, info);
        el("div", "item-desc", `${Math.round(h.bonded)}% trust · ${STAT_LABEL(h)}`, info);
        const b = button(free === null ? "No stall" : `Adopt → stall ${free + 1}`, () => {
          if (free === null) return this.ui.toast("All stalls are full.", "warn");
          g.adoptWild(a, free);
          close();
        }, "btn primary");
        b.disabled = free === null;
        row.appendChild(b);
      }
    });
  }

  private tack() {
    const p = this.p;
    const g = this.g;
    const owned = p.horses.filter((h) => h.owned && !h.wild);
    this.ui.modal("Tack Room", (body, close) => {
      el("p", "", "Assign a saddle set to each horse — or ride bareback.", body);
      const list = el("div", "item-list", "", body);
      const setTack = (h: (typeof owned)[0], id: string | null) => {
        h.tackId = id;
        if (id) p.tackId = id;
        g.horses.get(h.id)?.model.setTack(id);
        g.requestSave();
        this.ui.toast(id ? `${h.name}: ${tackDef(id).label}` : `${h.name}: bareback`, "good");
        close();
      };
      for (const h of owned) {
        const cur = h.tackId === undefined ? (h.id === p.activeHorseId ? p.tackId : null) : h.tackId;
        el("h3", "", h.name + (h.id === p.activeHorseId ? " · active" : ""), list);
        const bare = el("div", `item ${cur === null ? "selected" : ""}`, "", list);
        el("span", "swatch", "", bare).style.background = "#c8b8a0";
        const binfo = el("div", "item-info", "", bare);
        el("div", "item-name", "Bareback", binfo);
        el("div", "item-desc", "No saddle — just mane and courage.", binfo);
        bare.appendChild(button(cur === null ? "On" : "Use", () => setTack(h, null)));
        for (const id of p.ownedTack) {
          const t = tackDef(id);
          const row = el("div", `item ${cur === id ? "selected" : ""}`, "", list);
          el("span", "swatch", "", row).style.background = `#${t.pad.toString(16).padStart(6, "0")}`;
          const info = el("div", "item-info", "", row);
          el("div", "item-name", t.label, info);
          el("div", "item-desc", `${t.style === "english" ? "English" : "Western"}${t.martingale ? " · martingale" : ""}`, info);
          row.appendChild(button(cur === id ? "On" : "Use", () => setTack(h, id)));
        }
      }
      if (!owned.length) el("p", "item-desc", "No owned horses yet.", list);
    });
  }

  private groom() {
    const p = this.p;
    const g = this.g;
    const a = g.horseOnWashRack();
    if (!a) return this.ui.toast("Lead your horse onto the wash rack first (tap Lead, then walk onto the gray pad).", "warn");
    this.ui.modal(`Wash Rack — ${a.rec.name}`, (body, close) => {
      button("Give a bath", () => {
        close();
        g.bathe(a);
      }, "btn primary", body);
      const ribbons = invQty(p, "ribbons") > 0;
      el("p", "item-desc", "Pick a look — you'll see it change on the horse right away.", body);
      el("h3", "", "Mane", body);
      const manes: { id: ManeStyle; label: string }[] = [
        { id: "natural", label: "Natural (long & flowing)" },
        { id: "braided", label: "Braided (button braids)" },
        { id: "ribbons", label: "Ribbons (pink bows)" },
        { id: "rosettes", label: "Rosettes (show flowers)" },
      ];
      for (const m of manes) {
        const b = button(m.label, () => {
          a.rec.mane = m.id;
          a.rec.fancy = Math.min(100, a.rec.fancy + 15);
          a.model.setStyle(a.rec.mane, a.rec.tail);
          a.styleKey = `${a.rec.mane}/${a.rec.tail}`;
          g.msgs(bump(p, "style"));
          g.requestSave();
          close();
          g.ui.toast(`${a.rec.name}'s mane is now ${m.id}.`, "good");
        }, `btn ${a.rec.mane === m.id ? "primary" : ""}`, body);
        if ((m.id === "ribbons" || m.id === "rosettes") && !ribbons) {
          b.disabled = true;
          b.title = "Buy Mane Ribbons at Gary's Tack";
        }
      }
      el("h3", "", "Tail", body);
      const tails: { id: TailStyle; label: string }[] = [
        { id: "natural", label: "Natural (full & flowing)" },
        { id: "braided", label: "Braided (neat plait)" },
        { id: "ribbon", label: "Ribbon (big pink bow)" },
      ];
      for (const t of tails) {
        const b = button(t.label, () => {
          a.rec.tail = t.id;
          a.rec.fancy = Math.min(100, a.rec.fancy + 10);
          a.model.setStyle(a.rec.mane, a.rec.tail);
          a.styleKey = `${a.rec.mane}/${a.rec.tail}`;
          g.msgs(bump(p, "style"));
          g.requestSave();
          close();
          g.ui.toast(`${a.rec.name}'s tail is now ${t.id}.`, "good");
        }, `btn ${a.rec.tail === t.id ? "primary" : ""}`, body);
        if (t.id === "ribbon" && !ribbons) b.disabled = true;
      }
    });
  }

  private wardrobe() {
    const p = this.p;
    const g = this.g;
    this.ui.modal("Wardrobe", (body) => {
      const render = () => {
        body.innerHTML = "";
        el("h3", "", "Everyday look", body);
        const look = p.look;
        const row = (label: string, opts: [string, string][], key: keyof PlayerLook) => {
          const r = el("div", "pick-row", "", body);
          el("span", "pick-label", label, r);
          for (const [id, name] of opts)
            button(name, () => {
              (look as Record<string, string>)[key] = id;
              p.outfitId = "";
              g.buildAvatar();
              g.requestSave();
              render();
            }, `chip ${look[key] === id && !p.outfitId ? "on" : ""}`, r);
        };
        row("Shirt", Object.entries(SHIRTS).filter(([, s]) => s.catalog).map(([k, s]) => [k, s.label]), "shirt");
        row("Pants", Object.entries(PANTS).filter(([, s]) => s.catalog).map(([k, s]) => [k, s.label]), "pants");
        row("Boots", Object.entries(SHOES).filter(([, s]) => s.catalog).map(([k, s]) => [k, s.label]), "shoes");
        row("Hair", (look.sex === "male" ? BOY_HAIR : GIRL_HAIR).map((h) => [h.id, h.label]), "hair");
        row("Hair color", Object.entries(HAIR_COLOR).map(([k, h]) => [k, h.label]), "hairColor");
        el("h3", "", "Outfits", body);
        const r = el("div", "pick-row", "", body);
        for (const o of p.ownedOutfits) {
          if (!OUTFIT_SLOTS[o]) continue;
          button(itemById(o)?.name ?? o, () => {
            p.outfitId = p.outfitId === o ? "" : o;
            g.buildAvatar();
            g.requestSave();
            render();
          }, `chip ${p.outfitId === o ? "on" : ""}`, r);
        }
        el("p", "hint", "Ray's Boutique in town sells more outfits.", body);
      };
      render();
    });
  }

  farmStand() {
    const p = this.p;
    const g = this.g;
    if (p.level < 3) return this.ui.toast("Reach level 3 to open your own farm stand.", "warn");
    this.ui.modal(`${p.farmName} Farm Stand`, (body, close) => {
      const render = () => {
        body.innerHTML = "";
        const st = p.stand;
        if (!st.open) {
          el("p", "", "The stand shows CLOSED until you open it. Set out crops, apples and things you find — customers pay more than the shops do.", body);
          button("Open my farm stand", () => {
            st.open = true;
            g.world.places.setStandOpen(true);
            g.requestSave();
            g.ui.toast("Your farm stand is open for business!", "good");
            render();
          }, "btn primary", body);
          return;
        }
        el("p", "", `Sold so far: ${st.sold}. A customer comes by about every ${30} seconds while something is on the shelf.`, body);
        if (st.till > 0)
          button(`Collect ${st.till} coins from the till`, () => {
            addCoins(p, st.till);
            g.ui.toast(`+${st.till} coins from your stand.`, "good");
            st.till = 0;
            g.audio.pick();
            g.requestSave();
            render();
          }, "btn primary", body);
        el("h3", "", "On the shelf", body);
        if (!st.stock.length) el("p", "hint", "Nothing out yet.", body);
        const shelf = el("div", "item-list", "", body);
        for (const line of st.stock) {
          const row = el("div", "item", "", shelf);
          const info = el("div", "item-info", "", row);
          el("div", "item-name", `${itemById(line.id)?.name ?? line.id} ×${line.qty}`, info);
          el("div", "item-desc", `${standPrice(line.id)} coins each`, info);
          row.appendChild(button("Take back", () => {
            addItem(p, line.id, line.qty);
            st.stock = st.stock.filter((l) => l !== line);
            g.requestSave();
            render();
          }));
        }
        el("h3", "", "From your bag", body);
        const bag = p.inventory.filter((i) => i.qty > 0 && standable(i.id));
        if (!bag.length) el("p", "hint", "Harvest crops, pick apples or collect shells and gems to stock your stand.", body);
        const list = el("div", "item-list", "", body);
        for (const inv of bag) {
          const row = el("div", "item", "", list);
          const info = el("div", "item-info", "", row);
          el("div", "item-name", `${itemById(inv.id)?.name ?? inv.id} ×${inv.qty}`, info);
          el("div", "item-desc", `Sells for ${standPrice(inv.id)} each`, info);
          row.appendChild(button("Put out all", () => {
            const n = inv.qty;
            takeItem(p, inv.id, n);
            const line = st.stock.find((l) => l.id === inv.id);
            if (line) line.qty += n;
            else st.stock.push({ id: inv.id, qty: n });
            g.requestSave();
            render();
          }));
        }
        button("Close for the day", () => {
          st.open = false;
          g.world.places.setStandOpen(false);
          g.requestSave();
          g.ui.toast("You hang the CLOSED sign.", "info");
          render();
        }, "btn", body);
        button("Done", close, "btn", body);
      };
      render();
    });
  }

  private plot(idx: number) {
    const p = this.p;
    const g = this.g;
    const pl = p.plots[idx];
    if (!pl) return;
    this.ui.modal(`Garden plot ${idx + 1}`, (body, close) => {
      const done = (msg: string, kind: "good" | "warn" = "good") => {
        g.ui.toast(msg, kind);
        g.syncCrops();
        g.requestSave();
        close();
      };
      if (!pl.seedId) {
        if (!pl.raked && invQty(p, "rake") > 0) button("Rake the soil (+1 harvest)", () => {
          pl.raked = true;
          done("Raked smooth.");
        }, "btn", body);
        const seeds = p.inventory.filter((i) => i.id.startsWith("seed_"));
        if (!seeds.length) el("p", "", "No seeds. Frank's Garden in town sells them.", body);
        for (const s of seeds)
          button(`Plant ${itemById(s.id)?.name} (×${s.qty})`, () => {
            const m = plantSeed(p, idx, s.id);
            g.msgs(bump(p, "plant"));
            done(m);
          }, "btn primary", body);
        return;
      }
      const pct = Math.round((pl.grown / pl.need) * 100);
      el("p", "", `${itemById(pl.seedId)?.name.replace(" Seeds", "")}: ${pct}% grown${pl.watered ? " · watered" : ""}${pl.nutrients ? " · fed" : ""}${pl.big ? " · giant" : ""}`, body);
      if (pct >= 100)
        button("Harvest", () => {
          const m = harvestPlot(p, idx);
          g.msgs(bump(p, "harvest"));
          g.audio.pick();
          done(m);
        }, "btn primary", body);
      else {
        if (!pl.watered) {
          const hasCan = invQty(p, "watering_can") > 0;
          const b = button(hasCan ? `Water (can: ${p.canWater}/4)` : "Water", () => {
            pl.watered = true;
            p.canWater -= 1;
            { const sp = g.world.places.plotSpots[idx]; if (sp) g.sprayAt(sp.x, heightAt(sp.x, sp.z) + 0.3, sp.z, 1.6); }
            g.audio.pour();
            done(`Watered — grows 50% faster today.${p.canWater ? "" : " The can is empty; refill it at the garden well."}`);
          }, "btn", body);
          if (!hasCan || p.canWater <= 0) {
            b.disabled = true;
            b.title = hasCan ? "Fill the can at the garden well" : "Grab the watering can by the garden";
            el("p", "hint", hasCan ? "Your watering can is empty — fill it at the little well beside the garden." : "Pick up the watering can on the crate by the garden, then fill it at the garden well.", body);
          }
        }
        if (!pl.nutrients && invQty(p, "nutrients") > 0) button("Add nutrients", () => {
          takeItem(p, "nutrients");
          pl.nutrients = true;
          done("Nutrients added.");
        }, "btn", body);
        if (invQty(p, "fast_grow") > 0) button("Fast-Grow Elixir", () => {
          takeItem(p, "fast_grow");
          pl.grown += (pl.need - pl.grown) / 2;
          done("Whoosh — it shot up!");
        }, "btn", body);
        if (!pl.big && invQty(p, "big_plant") > 0) button("Bigger-Plant Elixir", () => {
          takeItem(p, "big_plant");
          pl.big = true;
          done("It's going to be huge!");
        }, "btn", body);
      }
    });
  }

  private notice() {
    const p = this.p;
    this.ui.modal("Town Notice Board", (body) => {
      const wd = p.clock.weekday;
      el("p", "", wd === 5 ? "🎀 TODAY: Saturday Championship — all show prizes ×1.5!" : `Saturday Championship in ${(5 - wd + 7) % 7} day(s): show prizes ×1.5.`, body);
      el("p", "", "Show Grounds (a longer ride south of the ranch): Show Jumping, Dressage, Barrel Racing. Bob's Racetrack is past the shows. One entry per class per day.", body);
      el("p", "", "With a horse trailer you can haul to the Highland Classic and Riverside Fairgrounds for bigger prizes.", body);
      el("h3", "", "Town requests", body);
      el("p", "", "Talk to townsfolk (E) for daily jobs. Ride or walk to discover places — then fast travel unlocks.", body);
      el("h3", "", "Your ribbons", body);
      const rib = p.ribbons.slice(-8).reverse();
      if (!rib.length) el("p", "", "No ribbons yet.", body);
      for (const r of rib) el("div", "", `Day ${r.day}: ${r.venue} ${r.kind} — place ${r.place} (${r.score})`, body);
    });
  }

  private trailer() {
    const g = this.g;
    const a = g.activeActor();
    this.ui.modal("Horse Trailer", (body, close) => {
      if (!a || (a.state !== "led" && a.state !== "tied" && a.state !== "ridden") || a.pos.distanceTo(g.pos) > 8) {
        el("p", "", "Bring your horse to the trailer to travel together.", body);
        return;
      }
      const go = (x: number, z: number, label: string) =>
        button(label, () => {
          close();
          void g.ui.fade(1, 500).then(() => {
            g.audio.startEngine();
            setTimeout(() => {
              g.audio.stopEngine();
              if (g.mode === "ride") g.dismount(true);
              g.teleportPlayer(x, z);
              a.pos.set(x + 2, heightAt(x + 2, z), z);
              a.state = "tied";
              void g.ui.fade(0, 700);
            }, 1400);
          });
        }, "btn primary", body);
      go(L.farShows.highland.x + 14, L.farShows.highland.z, `Haul to ${L.farShows.highland.name}`);
      go(L.farShows.riverside.x - 14, L.farShows.riverside.z, `Haul to ${L.farShows.riverside.name}`);
      go(L.trailerSpot.x - 4, L.trailerSpot.z, `Home to ${g.p.farmName}`);
    });
  }

  private mail() {
    const p = this.p;
    const g = this.g;
    const first = !(p.counters.mail_read ?? 0);
    this.ui.modal("Mailbox", (body) => {
      if (first) {
        p.counters.mail_read = 1;
        const letter = el("div", "letter", "", body);
        el("p", "", `My dearest ${p.name},`, letter);
        el("p", "", `If you're reading this, ${p.farmName} is yours now. I know the old place looks tired. Fences sag, the barn has lost its red, and junk has piled up since my knees gave out. But the bones are good, and so is ${activeName(p)}.`, letter);
        el("p", "", "Clear the yard, paint the barn, and ride every day. Be kind to the townsfolk; they were kind to me. And never forget that little girl on the brown lesson horse, grinning under her pink helmet.", letter);
        el("p", "", "All my love, Great-Grandma Nina", letter);
        el("p", "good", "Tucked inside: 50 coins.", body);
        addCoins(p, 50);
        g.requestSave();
      } else {
        const tips = [
          "Tip: hold Space while cantering, then release at the takeoff ring to jump.",
          "Tip: ← / → (or A / D) steer — your canter lead follows the turn. Z / C pick a lead.",
          "Tip: Turned-out horses regain happiness. A pasture shelter helps more.",
          "Tip: Wild herds roam the countryside — E pet, F feed, M mount at 40% trust, then use the barn Adopt sign at 70%.",
          "Tip: Stablehands feed and train your horses every morning.",
          "Mom: Hi sweetie! Call me when you've settled in. Proud of you. ❤",
        ];
        el("p", "", tips[p.clock.dayIndex % tips.length]!, body);
      }
    });
  }

  // ------------------------------------------------------------ global menus

  quests() {
    this.map("quests");
  }

  bag() {
    this.map("backpack");
  }

  map(view: "map" | "horse" | "quests" | "backpack" = "map") {
    const views = ["map", "horse", "quests", "backpack"] as const;
    const titles = { map: "Map", horse: "Horse Stats", quests: "Quests", backpack: "Backpack" };
    const tabLabel = { map: "Map", horse: "Horse", quests: "Quests", backpack: "Backpack" };
    this.ui.modal(titles[view], (body) => {
      const head = body.parentElement!.querySelector(".modal-head h2")!;
      const tabs = el("div", "map-tabs", "", body);
      const content = el("div", "", "", body);
      const show = (v: (typeof views)[number]) => {
        head.textContent = titles[v];
        tabs.innerHTML = "";
        content.innerHTML = "";
        for (const id of views) {
          button(tabLabel[id], () => show(id), `tab ${id === v ? "on" : ""}`, tabs);
        }
        if (v === "map") this.drawMap(content);
        else if (v === "horse") this.horseStats(content);
        else if (v === "quests") this.questList(content);
        else this.drawBackpack(content);
      };
      show(view);
    }, undefined, true);
  }

  private drawBackpack(body: HTMLElement) {
    const p = this.p;
    const g = this.g;
    const render = () => {
      body.innerHTML = "";
      el("div", "coins-line", `🪙 ${p.coins} · Mood ${Math.round(p.person?.emotion ?? 80)}%`, body);
      el("p", "hint", "Everything you’ve collected, sorted by type. Sell crops at Frank’s and resources at Mark’s, Mary’s, or Gary’s.", body);
      if (!p.inventory.length) {
        el("p", "", "Your backpack is empty.", body);
        return;
      }
      const groups = new Map<string, { title: string; order: number; rows: typeof p.inventory }>();
      for (const inv of p.inventory) {
        const it = itemById(inv.id);
        const cat = backpackCategory(it?.kind ?? "other");
        let g0 = groups.get(cat.id);
        if (!g0) {
          g0 = { title: cat.title, order: cat.order, rows: [] };
          groups.set(cat.id, g0);
        }
        g0.rows.push(inv);
      }
      const sorted = [...groups.values()].sort((a, b) => a.order - b.order);
      for (const group of sorted) {
        el("h3", "backpack-cat", group.title, body);
        const list = el("div", "item-list", "", body);
        for (const inv of group.rows) {
          const it = itemById(inv.id);
          const row = el("div", "item", "", list);
          const info = el("div", "item-info", "", row);
          el("div", "item-name", `${it?.name ?? inv.id} ×${inv.qty}`, info);
          if (it) el("div", "item-desc", it.desc, info);
          const eff = it?.effect;
          if (it?.kind === "consumable" || (it?.kind === "boost" && eff && ["horse_speed", "horse_jump", "calm_tea"].includes(eff)))
            row.appendChild(
              button("Use", () => {
                takeItem(p, inv.id);
                if (eff === "player_stamina") restPerson(p, "drink");
                else if (eff === "player_speed") addBuff(p, "player_speed", 90);
                else if (eff === "player_sprint") {
                  restPerson(p, "snack");
                  addBuff(p, "player_sprint", 60);
                } else if (eff === "horse_speed") addBuff(p, "horse_speed", 120);
                else if (eff === "horse_jump") addBuff(p, "horse_jump", 120);
                else if (eff === "calm_tea") {
                  const h = g.activeActor()?.rec;
                  if (h) h.stats.calmness = Math.min(99, h.stats.calmness + 2);
                }
                g.ui.toast(`Used ${it.name}.`, "good");
                g.requestSave();
                render();
              }),
            );
        }
      }
    };
    render();
  }

  private drawMap(body: HTMLElement) {
    const g = this.g;
    const travel = el("div", "travel-panel", "", body);
    el("h3", "", "Fast travel", travel);
    el("p", "hint", "Discover a place by riding or walking there, then you can jump back anytime.", travel);
    const list = el("div", "travel-list", "", travel);
    const unlocked = new Set(g.travelUnlocked().map((s) => s.id));
    for (const spot of FAST_TRAVEL) {
      const open = unlocked.has(spot.id);
      const row = el("div", `travel-row ${open ? "" : "locked"}`, "", list);
      el("span", "travel-name", open ? spot.name : `🔒 ${spot.name}`, row);
      if (open) {
        row.appendChild(button("Go", () => {
          const err = g.fastTravel(spot.id);
          if (err) return this.ui.toast(err, "warn");
          this.ui.closeModal();
        }, "btn primary"));
      } else {
        el("span", "travel-need", "Not found yet — ride or walk there first", row);
      }
    }
    const c = el("canvas", "big-map", "", body);
    const hint = el("p", "map-hint", "Click the map to zoom in there · click again to zoom out · use Fast travel above for places you’ve found", body);
    const N = 900;
    c.width = c.height = N;
    const ctx = c.getContext("2d")!;
    const base = g.miniBase!;
    let view = { x: 0, z: 0, half: WORLD_HALF };
    const draw = () => {
      const k = N / (view.half * 2);
      const m = (x: number, z: number) => [(x - view.x + view.half) * k, (z - view.z + view.half) * k] as const;
      const bk = base.width / (WORLD_HALF * 2);
      ctx.imageSmoothingEnabled = true;
      ctx.fillStyle = "#3d6f86";
      ctx.fillRect(0, 0, N, N);
      ctx.drawImage(base, (view.x - view.half + WORLD_HALF) * bk, (view.z - view.half + WORLD_HALF) * bk, view.half * 2 * bk, view.half * 2 * bk, 0, 0, N, N);
      const fs = view.half < WORLD_HALF ? 16 : 13;
      for (const r of REGIONS) {
        const [x0, z0] = m(r.rect.x0, r.rect.z0);
        const [x1, z1] = m(r.rect.x1, r.rect.z1);
        const open = g.regionOpen(r.id);
        ctx.fillStyle = open ? "rgba(255,255,255,0.08)" : "rgba(50,30,60,0.45)";
        ctx.fillRect(x0, z0, x1 - x0, z1 - z0);
        ctx.fillStyle = "#fff";
        ctx.font = `bold ${fs - 2}px sans-serif`;
        ctx.fillText(open ? r.name : `🔒 ${r.name} (${r.requirement})`, x0 + 4, z0 + fs);
      }
      const label = (x: number, z: number, t: string, size = fs, color = "rgba(255,255,255,0.95)") => {
        const [mx, mz] = m(x, z);
        ctx.font = `bold ${size}px sans-serif`;
        ctx.lineWidth = 3;
        ctx.strokeStyle = "rgba(0,0,0,0.45)";
        ctx.strokeText(t, mx - ctx.measureText(t).width / 2, mz);
        ctx.fillStyle = color;
        ctx.fillText(t, mx - ctx.measureText(t).width / 2, mz);
      };
      for (const w of WILDS) {
        const explored = g.p.explored.includes(w.id);
        label((w.rect.x0 + w.rect.x1) / 2, (w.rect.z0 + w.rect.z1) / 2, explored ? w.name : `${w.name}?`, fs + 1, explored ? "#fff4c8" : "rgba(255,255,255,0.7)");
      }
      label(0, -8, g.p.farmName);
      label(L.town.x, L.town.z, g.p.explored.includes("town") || unlocked.has("town") ? "Willow Creek Town ✦" : "Willow Creek Town");
      for (const spot of FAST_TRAVEL) {
        if (!unlocked.has(spot.id) || spot.starter) continue;
        const [mx, mz] = m(spot.x, spot.z);
        ctx.fillStyle = "#ffe08a";
        ctx.beginPath();
        ctx.arc(mx, mz, 5, 0, Math.PI * 2);
        ctx.fill();
      }
      label(L.meadow.x, L.meadow.z, "Wild meadow");
      label(L.orchard.x, L.orchard.z, "Orchard");
      for (const s of Object.values(L.farShows)) label(s.x, s.z - 34, `🏆 ${s.name}`);
      const [px, pz] = m(g.pos.x, g.pos.z);
      ctx.fillStyle = "#e04a6a";
      ctx.beginPath();
      ctx.arc(px, pz, 7, 0, Math.PI * 2);
      ctx.fill();
      ctx.strokeStyle = "#fff";
      ctx.lineWidth = 2;
      ctx.stroke();
    };
    c.addEventListener("click", (e) => {
      if (view.half < WORLD_HALF) view = { x: 0, z: 0, half: WORLD_HALF };
      else {
        const r = c.getBoundingClientRect();
        const half = WORLD_HALF / 3;
        const clamp = (v: number) => Math.max(-WORLD_HALF + half, Math.min(WORLD_HALF - half, v));
        view = { x: clamp(((e.clientX - r.left) / r.width) * 2 * WORLD_HALF - WORLD_HALF), z: clamp(((e.clientY - r.top) / r.height) * 2 * WORLD_HALF - WORLD_HALF), half };
      }
      hint.textContent = view.half < WORLD_HALF ? "Zoomed in · click to zoom back out" : "Click the map to zoom in there · click again to zoom out";
      draw();
    });
    draw();
  }

  private horseStats(body: HTMLElement) {
    const g = this.g;
    const a = g.activeActor();
    if (!a) return void el("p", "", "You don't have a horse yet.", body);
    const h = a.rec;
    const where =
      a.state === "ridden" ? "You're riding" : a.state === "led" ? "On the lead rope" : a.state === "tied" ? "Waiting for you" : h.inPasture ? "Grazing in the pasture" : h.stallIndex !== null ? `Resting in stall ${h.stallIndex + 1}` : "With you";
    el("div", "horse-name", h.name, body);
    el("div", "item-desc", `${h.breed} ${h.sex} · ${h.coat} coat · Tier ${h.tier} · ${where}`, body);
    const grid = el("div", "stat-grid", "", body);
    const col = (title: string) => {
      const c = el("div", "stat-col", "", grid);
      el("h3", "", title, c);
      return c;
    };
    const bar = (parent: HTMLElement, label: string, v: number, color: string) => {
      const row = el("div", "stat-row", "", parent);
      el("span", "stat-label", label, row);
      const b = el("div", "stat-bar", "", row);
      const f = el("i", "", "", b);
      f.style.width = `${Math.max(0, Math.min(100, v))}%`;
      f.style.background = color;
      el("span", "stat-val", String(Math.round(v)), row);
    };
    const abil = col("Abilities");
    bar(abil, "Jumping", h.stats.jumping, "#6a8ad8");
    bar(abil, "Speed", h.stats.speed, "#e0705a");
    bar(abil, "Turning", h.stats.turn, "#e0a040");
    bar(abil, "Obedience", h.stats.obedience, "#5aaa6a");
    bar(abil, "Calmness", h.stats.calmness, "#8a7ad0");
    const care = col("Care");
    const n = h.needs;
    bar(care, "Food", n.hunger, "#d8a040");
    bar(care, "Water", n.thirst, "#4aa8d8");
    bar(care, "Clean", n.cleanliness, "#6ac8b8");
    bar(care, "Energy", n.energy, "#e8c040");
    bar(care, "Happy", n.happiness, "#e88ab0");
    bar(care, "Bond", h.bonded, "#c05a8a");
    el("p", "item-desc", `Mane: ${h.mane} · Tail: ${h.tail} · Fancy ${Math.round(h.fancy)}% · ${h.hayToday ? "Had hay today (+speed)" : "No hay yet today"}`, body);
  }

  private questList(body: HTMLElement) {
    const p = this.p;
    const box = (parent: HTMLElement, title: string, blurb: string, prog: string, done: boolean) => {
      const b = el("div", `quest-box ${done ? "done" : ""}`, "", parent);
      el("b", "", `${done ? "✓ " : ""}${title}`, b);
      el("div", "", blurb, b);
      if (prog) el("div", "q-prog", prog, b);
    };
    el("h3", "q-head", "⭐ Main quests", body);
    const cur = MAIN_QUESTS[p.mainStep];
    if (cur) box(body, cur.title, cur.blurb, `${cur.progress ? `${cur.progress(p)} · ` : ""}Chapter ${p.mainStep + 1} of ${MAIN_QUESTS.length} · ${cur.coins} coins · ${cur.xp} XP`, false);
    else box(body, "Story complete!", "You've finished every chapter so far. More adventures are coming.", "", true);
    if (p.mainStep > 0) el("div", "q-done-list", `Done: ${MAIN_QUESTS.slice(0, p.mainStep).map((q) => q.title).join(" · ")}`, body);

    el("h3", "q-head", "🧭 Side quests", body);
    for (const q of SIDE_QUESTS) {
      const done = p.sideDone.includes(q.id);
      box(body, q.title, q.blurb, done ? "" : `${q.progress ? `${q.progress(p)} · ` : ""}${q.coins} coins · ${q.xp} XP`, done);
    }

    el("h3", "q-head", "📅 Daily quests", body);
    const daily = p.quests.filter((q) => q.kind === "trail");
    if (!daily.length) el("p", "item-desc", "New daily quests arrive each morning.", body);
    for (const q of daily) box(body, q.title, q.blurb, `${questProgressText(q)} · ${q.rewardCoins} coins · ${q.rewardXp} XP`, q.done);

    el("h3", "q-head", "🤝 Townsfolk quests", body);
    const town = p.quests.filter((q) => q.kind !== "trail" && !q.id.startsWith("story_"));
    if (!town.length) el("p", "item-desc", "Talk to people in town and on the farms — each has a request for you every day.", body);
    for (const q of town) box(body, `${q.title}${q.giver ? ` — ${npcById(q.giver)?.name ?? ""}` : ""}`, q.blurb, `${questProgressText(q)} · ${q.rewardCoins} coins · ${q.rewardXp} XP`, q.done);
  }

  pause() {
    const g = this.g;
    const p = this.p;
    this.ui.modal("Paused", (body, close) => {
      el("p", "", `${p.name} · ${p.farmName} · Level ${p.level} · Day ${p.clock.dayIndex} · Played ${formatPlayTime(p.playSeconds)}`, body);
      button("Resume", close, "btn primary", body);
      button("Save now", () => {
        g.ui.toast(g.save(true) ? "Game saved." : "Couldn't save (browser storage is blocked).", "good");
      }, "btn", body);
      button("Rename farm", () => {
        const n = prompt(`Farm name (up to ${FARM_NAME_MAX} letters)`, p.farmName);
        if (n === null) return;
        p.farmName = cleanFarmName(n);
        g.world.setFarmName(p.farmName);
        g.save(true);
        close();
        g.ui.toast(`Welcome to ${p.farmName}!`, "good");
      }, "btn", body);
      const vol = el("label", "slider", "Volume ", body);
      const r = el("input", "", "", vol);
      r.type = "range";
      r.min = "0";
      r.max = "1";
      r.step = "0.05";
      r.value = String(g.audio.volume);
      r.oninput = () => g.audio.setVolume(Number(r.value));
      el("h3", "", "Controls", body);
      el(
        "pre",
        "controls",
        `On foot: WASD / arrows move · Shift run · E interact / pet wild · mouse drag look · wheel zoom
Mow: buy Push Mower at Mark's Equipment · E on ranch yard grass (on foot) · Cut Grass feeds as hay or sells to Mark · grows overnight
Wild: E pet · F feed · M mount (40% trust) · barn Adopt sign (70% trust → stall)
Horse: M mount · D dismount (halted) · L lead · F feed · R water · B brush
Riding: ↑ / ↓ (W / S) walk → trot → canter → gallop · ← / → (A / D) steer · Z / C canter lead · Space hold+release jump
        Shift sprint (gallop) · T fast turn (barrel / flat race)
        Free-play gaits (keys): 1 walk · 2 trot · 3 canter · 4 gallop · 5 passage · 6 piaffe · 7 pirouette
        0 / 8 collected (any gait); ↑↓ clear passage/piaffe/pirouette
Menus: J quests · I bag · N map · V camera · Esc pause`,
        body,
      );
      button("Save & quit to title", () => {
        close();
        g.quit();
      }, "btn danger", body);
    });
  }

  result(s: ShowRun, ribbon: string, coins: number, xp: number, weekly: boolean) {
    this.ui.modal(`${s.venue} — ${s.label()}`, (body, close) => {
      el("div", "ribbon", ribbon, body);
      el("p", "", s.message, body);
      el("p", "", `Score ${s.finalScore} · +${coins} coins${weekly ? " (Saturday ×1.5)" : ""} · +${xp} XP`, body);
      button("Continue", close, "btn primary", body);
    });
  }

  morning(report: string[], slept: boolean) {
    const p = this.p;
    this.ui.modal(`Good morning — Day ${p.clock.dayIndex} · ${seasonLabel(p.clock.dayIndex)}`, (body, close) => {
      el("p", "", slept ? "You slept well in Great-Grandma's old quilt." : "A new day dawns over the farm.", body);
      for (const r of report) el("div", "", "• " + r, body);
      el("p", "", "New trail tasks are posted. Rosa has new horses, and the wild herd may have moved on.", body);
      button("Let's go!", close, "btn primary", body);
    });
  }
}

function npcShop(id: string): ShopId | null {
  const m: Record<string, ShopId> = { mary: "treat", gary: "tack", ray: "clothes", mark: "equipment", frank: "plant", rosa: "horse_market", juan: "breeder" };
  return m[id] ?? null;
}

function activeName(p: PlayerState) {
  return p.horses.find((h) => h.id === p.activeHorseId)?.name ?? "your horse";
}
