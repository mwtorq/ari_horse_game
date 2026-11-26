import type { Game } from "./Game.ts";
import type { ShowRun } from "./showRuntime.ts";
import { cleanFarmName, FARM_NAME_MAX, BOY_HAIR, GIRL_HAIR, HAIR_COLOR, OUTFIT_SLOTS, PANTS, SHIRTS, SHOES, tackDef, type PlayerLook } from "./systems/appearance.ts";
import { firstEmptyStall, marketPrice, washHorse } from "./systems/horses.ts";
import { npcById, STABLEHANDS } from "./systems/npcs.ts";
import {
  addBuff,
  addCoins,
  addItem,
  bump,
  harvestPlot,
  invQty,
  ownedHorses,
  plantSeed,
  takeItem,
  tryBreed,
  tryDeliver,
  type PlayerState,
} from "./systems/playerState.ts";
import { formatPlayTime } from "./systems/profiles.ts";
import { npcQuestFor, questProgressText } from "./systems/quests.ts";
import { BREED_TIERS, BUYERS, itemById, itemsForShop, SHOP_LABELS } from "./systems/shops.ts";
import type { HorseRecord, ManeStyle, ShopId, TailStyle } from "./systems/types.ts";
import { button, el } from "./ui.ts";
import type { Interactable } from "./world/builders.ts";
import { L, REGIONS, WORLD_HALF } from "./world/layout.ts";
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
        const list = el("div", "item-list", "", body);
        for (const item of itemsForShop(id)) {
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
          const label = owned ? "Owned" : locked ? `Lv ${item.level}` : `${item.price} 🪙`;
          const b = button(label, () => {
            if (p.coins < item.price) return this.ui.toast("Not enough coins.", "warn");
            addCoins(p, -item.price);
            if (item.kind === "tack") p.ownedTack.push(item.id);
            else if (item.kind === "outfit") p.ownedOutfits.push(item.id);
            else if (item.kind === "upgrade") {
              p.upgrades.push(item.effect!);
              this.g.applyRanchState();
              if (item.effect === "upgrade_paint") this.ui.toast("Great-Grandma Nina's barn is red again!", "good", 5000);
            } else addItem(p, item.id);
            this.g.audio.coin();
            this.g.msgs(bump(p, "buy_any"));
            this.g.requestSave();
            render();
          });
          b.disabled = owned || locked;
          row.appendChild(b);
        }
        const buys = BUYERS[id];
        const sellable = buys.filter((s) => invQty(p, s) > 0);
        if (sellable.length) {
          el("h3", "", "Sell", body);
          const sl = el("div", "item-list", "", body);
          for (const s of sellable) {
            const it = itemById(s)!;
            const row = el("div", "item", "", sl);
            const info = el("div", "item-info", "", row);
            el("div", "item-name", `${it.name} ×${invQty(p, s)}`, info);
            row.appendChild(
              button(`Sell ${it.sell} 🪙`, () => {
                takeItem(p, s);
                addCoins(p, it.sell ?? 1);
                this.g.audio.coin();
                this.g.requestSave();
                render();
              }),
            );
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
        el("div", "coins-line", `🪙 ${p.coins} · Stalls used ${ownedHorses(p).filter((h) => h.stallIndex !== null).length}/5`, body);
        el("h3", "", "For sale today", body);
        const list = el("div", "item-list", "", body);
        for (const h of p.market) {
          const row = el("div", "item", "", list);
          const info = el("div", "item-info", "", row);
          el("div", "item-name", `${h.name} — ${h.breed} ${h.sex}`, info);
          el("div", "item-desc", STAT_LABEL(h), info);
          const price = marketPrice(h);
          row.appendChild(
            button(`${price} 🪙`, () => {
              const stall = firstEmptyStall(p.horses);
              if (stall === null) return this.ui.toast("All 5 stalls are full.", "warn");
              if (p.coins < price) return this.ui.toast("Not enough coins.", "warn");
              addCoins(p, -price);
              p.market = p.market.filter((x) => x !== h);
              h.owned = true;
              h.stallIndex = stall;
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

  private tack() {
    const p = this.p;
    const g = this.g;
    this.ui.modal("Tack Room", (body, close) => {
      el("p", "", "Pick the saddle set for your active horse.", body);
      const list = el("div", "item-list", "", body);
      for (const id of p.ownedTack) {
        const t = tackDef(id);
        const row = el("div", `item ${p.tackId === id ? "selected" : ""}`, "", list);
        el("span", "swatch", "", row).style.background = `#${t.pad.toString(16).padStart(6, "0")}`;
        const info = el("div", "item-info", "", row);
        el("div", "item-name", t.label, info);
        el("div", "item-desc", `${t.style === "english" ? "English" : "Western"}${t.martingale ? " · martingale" : ""}`, info);
        row.appendChild(
          button(p.tackId === id ? "On" : "Use", () => {
            p.tackId = id;
            g.activeActor()?.model.setTack(id);
            g.requestSave();
            close();
          }),
        );
      }
    });
  }

  private groom() {
    const p = this.p;
    const g = this.g;
    const a = g.activeActor();
    if (!a || a.pos.distanceTo(g.pos) > 7 || a.state === "stall" || a.state === "pasture")
      return this.ui.toast("Lead your horse to the wash rack first (L).", "warn");
    this.ui.modal(`Wash Rack — ${a.rec.name}`, (body, close) => {
      button("Bathe & rinse", () => {
        washHorse(a.rec);
        g.audio.splash();
        a.model.setCondition(0, a.rec.fancy / 100);
        g.msgs(bump(p, "wash"));
        g.requestSave();
        close();
      }, "btn primary", body);
      const ribbons = invQty(p, "ribbons") > 0;
      el("h3", "", "Mane", body);
      const manes: ManeStyle[] = ["natural", "braided", "ribbons", "rosettes"];
      for (const m of manes) {
        const b = button(m, () => {
          a.rec.mane = m;
          a.rec.fancy = Math.min(100, a.rec.fancy + 15);
          g.msgs(bump(p, "style"));
          g.requestSave();
          close();
        }, `btn ${a.rec.mane === m ? "primary" : ""}`, body);
        if ((m === "ribbons" || m === "rosettes") && !ribbons) {
          b.disabled = true;
          b.title = "Buy Mane Ribbons at Gary's Tack";
        }
      }
      el("h3", "", "Tail", body);
      const tails: TailStyle[] = ["natural", "braided", "ribbon"];
      for (const t of tails) {
        const b = button(t, () => {
          a.rec.tail = t;
          a.rec.fancy = Math.min(100, a.rec.fancy + 10);
          g.msgs(bump(p, "style"));
          g.requestSave();
          close();
        }, `btn ${a.rec.tail === t ? "primary" : ""}`, body);
        if (t === "ribbon" && !ribbons) b.disabled = true;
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
          const b = button("Water", () => {
            pl.watered = true;
            g.audio.pour();
            done("Watered — grows 50% faster today.");
          }, "btn", body);
          if (invQty(p, "watering_can") <= 0) {
            b.disabled = true;
            b.title = "Buy a watering can at Frank's";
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
      el("p", "", "Show Grounds (south of the ranch): Show Jumping, Dressage, Barrel Racing. Bob's Racetrack: Flat Race. One entry per class per day.", body);
      el("p", "", "With a horse trailer you can haul to the Highland Classic and Riverside Fairgrounds for bigger prizes.", body);
      el("h3", "", "Town requests", body);
      el("p", "", "Talk to townsfolk (E) for daily jobs. Some unlock new areas.", body);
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
          "Tip: ← / → choose your canter lead; A / D steer.",
          "Tip: Turned-out horses regain happiness. A pasture shelter helps more.",
          "Tip: Wild horses in the east meadow trust treats. Approach slowly!",
          "Tip: Stablehands feed and train your horses every morning.",
          "Mom: Hi sweetie! Call me when you've settled in. Proud of you. ❤",
        ];
        el("p", "", tips[p.clock.dayIndex % tips.length]!, body);
      }
    });
  }

  // ------------------------------------------------------------ global menus

  quests() {
    const p = this.p;
    this.ui.modal("Quests", (body) => {
      for (const q of p.quests) {
        const box = el("div", `quest-box ${q.done ? "done" : ""}`, "", body);
        el("b", "", `${q.done ? "✓ " : ""}${q.title}`, box);
        el("div", "", q.blurb, box);
        el("div", "q-prog", `${questProgressText(q)} · ${q.rewardCoins} coins · ${q.rewardXp} XP`, box);
      }
    });
  }

  bag() {
    const p = this.p;
    const g = this.g;
    this.ui.modal("Bag", (body) => {
      const render = () => {
        body.innerHTML = "";
        el("div", "coins-line", `🪙 ${p.coins} · Stamina ${Math.round(p.stamina)}%`, body);
        if (!p.inventory.length) el("p", "", "Empty.", body);
        const list = el("div", "item-list", "", body);
        for (const inv of p.inventory) {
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
                if (eff === "player_stamina") p.stamina = 100;
                else if (eff === "player_speed") addBuff(p, "player_speed", 90);
                else if (eff === "player_sprint") {
                  p.stamina = 100;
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
        el("h3", "", "Your horses", body);
        for (const h of ownedHorses(p)) {
          const where = h.inPasture ? "pasture" : h.stallIndex !== null ? `stall ${h.stallIndex + 1}` : "with you";
          el("div", "item-desc", `${h.id === p.activeHorseId ? "★ " : ""}${h.name} (${h.breed}, ${h.sex}) — ${where}. ${STAT_LABEL(h)}`, body);
        }
      };
      render();
    });
  }

  map() {
    const g = this.g;
    this.ui.modal("Map", (body) => {
      const c = el("canvas", "big-map", "", body);
      const N = 520;
      c.width = c.height = N;
      const ctx = c.getContext("2d")!;
      const base = g.miniBase!;
      ctx.imageSmoothingEnabled = true;
      ctx.drawImage(base, 0, 0, N, N);
      const k = N / (WORLD_HALF * 2);
      const m = (x: number, z: number) => [(x + WORLD_HALF) * k, (z + WORLD_HALF) * k] as const;
      for (const r of REGIONS) {
        const [x0, z0] = m(r.rect.x0, r.rect.z0);
        const [x1, z1] = m(r.rect.x1, r.rect.z1);
        const open = g.regionOpen(r.id);
        ctx.fillStyle = open ? "rgba(255,255,255,0.08)" : "rgba(50,30,60,0.45)";
        ctx.fillRect(x0, z0, x1 - x0, z1 - z0);
        ctx.fillStyle = "#fff";
        ctx.font = "bold 12px sans-serif";
        ctx.fillText(open ? r.name : `🔒 ${r.name} (${r.requirement})`, x0 + 4, z0 + 14);
      }
      const label = (x: number, z: number, t: string) => {
        const [mx, mz] = m(x, z);
        ctx.fillStyle = "rgba(255,255,255,0.9)";
        ctx.font = "bold 12px sans-serif";
        ctx.fillText(t, mx - ctx.measureText(t).width / 2, mz);
      };
      label(0, -8, g.p.farmName);
      label(L.town.x, L.town.z, "Town");
      label(L.meadow.x, L.meadow.z, "Wild meadow");
      label(L.orchard.x, L.orchard.z, "Orchard");
      const [px, pz] = m(g.pos.x, g.pos.z);
      ctx.fillStyle = "#e04a6a";
      ctx.beginPath();
      ctx.arc(px, pz, 6, 0, Math.PI * 2);
      ctx.fill();
      ctx.strokeStyle = "#fff";
      ctx.lineWidth = 2;
      ctx.stroke();
    }, undefined, true);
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
        `On foot: WASD / arrows move · Shift run · E interact · mouse drag look · wheel zoom
Horse: M mount · D dismount (halted) · L lead · F feed · R water · B brush
Riding: ↑ / ↓ change gait · ← / → canter lead · A / D steer · Space hold+release jump
        Shift sprint (gallop) · T fast turn · 1–4 collected / passage / piaffe / pirouette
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
    this.ui.modal(`Good morning — Day ${p.clock.dayIndex}`, (body, close) => {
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
