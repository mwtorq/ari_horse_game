# Horse and rider replacement shortlist

**Top pick:** the **Sleipner Horse** (free). It is realistic, has idle, walk, trot, canter and gallop clips, includes rider and stirrup sockets, and fits the iOS budget (38.9k triangles, 2K textures). It ships without a saddle or bridle, so tack must be added. For the rider, buy the **AnimalDev Classic Horse** pack ($44.99) to get a realistic rider whose riding and mounting clips match its horse. Use the free Quaternius women only as a stand-in until then.

Scope: shortlist only. Nothing was integrated, pushed or opened as a PR. Our renders use Blender 4.2 Cycles with a neutral ground, a Nishita daylight sky and a sun lamp. Each horse is shown in frame 1 of its Idle clip. The rider's seated pose was set by script. Triangle counts and texture sizes in our rows were measured in Blender. Vendor rows use the listing's figures.

## Comparison

| Rank | Name | Source | License and attribution | Price | Triangles | Textures | Rig and animations | Style | Conversion work |
|---|---|---|---|---|---|---|---|---|---|
| 1 | **Sleipner Horse** (horse) | [3d.sleipner.ai/library/horse](https://3d.sleipner.ai/library/horse) | Sleipner Free Library Licence (custom, not CC). Commercial use is allowed and credit is optional. You may not resell or re-share the model files, and you may not use them for AI training. The mesh is AI-generated and checked by Sleipner. | Free | 38,898 (a 5,700 LOD is offered) | 2048² base, normal and ORM; 1024² hair | 116 bones, including Stirrup.L/R, rein bones and IK legs. Clips: Idle, Idle 2, Walk, Trot, Canter, Gallop (48–80 frames) | Realistic; reads as a heavy chestnut cob | Add saddle, pad and bridle meshes (sockets exist). Optionally slim it toward a warmblood. Export one USDZ per clip or split clips by frame range for RealityKit. The vendor also offers USDZ directly. |
| 2 | **Classic Horse – Medieval Type**, AnimalDev (horse and rider) | [CGTrader](https://www.cgtrader.com/3d-models/animal/mammal/classic-horse-medieval-type) | CGTrader Royalty Free (no AI) | **$44.99** | Horse with tack 85k; rider 20k (listing) | 4K PBR sets (listing) | Horse and rider rigs with 35+ clips: idle variants, walk, trot, canter, gallop, turns, jumps, rear, plus rider mount and dismount | Realistic, western tack | Downscale textures to 2K. Re-dress the western rider in equestrian clothes. A buyer reports the FBX animations import with a wrong rest pose in Blender; the fix is to export them from the included Unreal project. Then convert to USDZ. |
| 3 | **Horse Animset Pro**, Malbers (horse and rider) | [Unity Asset Store](https://assetstore.unity.com/packages/3d/characters/animals/horse-animset-pro-riding-system-79902) | Unity Asset Store EULA. **Unverified:** whether models may be used outside Unity | **$74.99** ($37.49 on sale as of November 2026) | Not published; includes LODs | Several texture sets per style | 100+ horse clips (walk, trot, canter, gallop, sprint, jump and more) and 132 rider clips | **Both** realistic and Poly Art (stylized) horses; cowboy rider | Extract FBX from the Unity package, then retarget and convert to USDZ. Check the EULA's non-Unity terms before buying. Malbers also sells a [CGTrader version](https://www.cgtrader.com/3d-models/animal/mammal/horse-animset) with Blend and FBX files; the page blocked automated access, so its price is unverified. |
| 4 | **Toon Horse with Saddle**, flairetic (horse) | [Sketchfab](https://sketchfab.com/3d-models/toon-horse-with-saddle-rigged-animated-db8fe38f93cb48e7a5c9df446a105f7a) | **CC-BY 4.0.** Credit: "Toon Horse with Saddle" by flairetic (Sketchfab), CC-BY 4.0 | Free | 4,052 | 5 color variants (size not checked) | Simplified Rigify rig with 4 clips: walk, trot, gallop and one other. **No canter is listed** | Stylized toon, closest free match to Horse Tales; saddle and bridle included | Download needs a Sketchfab login, so it was not rendered here. Author a canter (and an idle if missing). Convert to USDZ. Needs a toon or flat shader to look right. |
| 5 | **Warhorse Lite**, Literock Studios (horse) | [itch.io](https://literock-studios.itch.io/warhorse-lite) | Custom free license: commercial use allowed, credit optional, no resale or re-upload. Mesh and textures were AI-generated with Meshy. | Free | 9,938 | 2K PBR | Clips: idle, walk, canter, rear. Includes `saddle_socket` and stirrup bones. **No trot** | Semi-realistic dark-bay destrier with a war saddle | Author a trot. Replace the war saddle with English tack. Convert from GLB to USDZ. The itch download flow rejected scripted access, so this is link-only. |
| 6 | **Quaternius Horse** and **Ultimate Modular Women** (horse and rider) | [Horse (Poly Pizza)](https://poly.pizza/m/qvTrSG9pZF), [Women pack](https://quaternius.com/packs/ultimatemodularwomen.html) | **CC0** (no credit required) | Free | Horse 2,182; women 6,396–6,796 | None (flat-color materials) | Horse has 50 bones with Walk, Gallop, Idle, Eating, Jump and attacks. **No trot or canter.** Women share a 51-bone humanoid rig; the original pack includes idle, walk, run and sitting | Flat low-poly; about the same fidelity as the current horse | Author trot and canter clips and add tack. These only work as placeholders and don't meet the art direction. |

The task asked for a free CC0 or CC-BY realistic rider, and I could not find one that downloads without an account. The MakeHuman CC0 asset server blocked requests from this VM. Two account-based alternatives exist but were not tested: [Mixamo](https://www.mixamo.com) (free with an Adobe login, royalty-free, with sitting and riding-style clips) and MakeHuman/MPFB2 (CC0 output). Nothing on the shortlist matches the concept-art rider, who wears a helmet, puffer jacket, breeches and tall boots. That look will need either re-dressing or a custom character.

For the two paid packs, the store pages grant no license to reuse their preview images, so I linked to the listings instead of saving their images.

## Renders and previews

### 1. Sleipner Horse (realistic, free)

![Sleipner horse 3/4](../media/horse-rider-candidates/sleipner-horse-34.png)
![Sleipner horse side](../media/horse-rider-candidates/sleipner-horse-side.png)

Fit check with the free Quaternius "Casual" rider in a scripted seated pose. There is no saddle yet; the stirrup bones mark where it goes.

![Sleipner horse with rider 3/4](../media/horse-rider-candidates/sleipner-horse-with-quaternius-casual-rider-34.png)
![Sleipner horse with rider side](../media/horse-rider-candidates/sleipner-horse-with-quaternius-casual-rider-side.png)

### 4. Toon Horse with Saddle (stylized, CC-BY, vendor preview)

"Toon Horse with Saddle" by flairetic, CC-BY 4.0, Sketchfab thumbnail.

![Toon horse preview](../media/horse-rider-candidates/toon-horse-flairetic-sketchfab-preview.jpg)

### 6. Quaternius Horse and Adventurer rider (CC0)

![Quaternius horse 3/4](../media/horse-rider-candidates/quaternius-horse-34.png)
![Quaternius horse side](../media/horse-rider-candidates/quaternius-horse-side.png)
![Quaternius horse with Adventurer 3/4](../media/horse-rider-candidates/quaternius-horse-with-adventurer-rider-34.png)
![Quaternius horse with Adventurer side](../media/horse-rider-candidates/quaternius-horse-with-adventurer-rider-side.png)

## Ranking rationale

1. **Sleipner Horse.** It is the only free horse with all four required clips plus rig sockets, and it already fits the iOS budget. The work left is tack and an optional breed reshape.
2. **AnimalDev Classic Horse ($44.99).** The cheapest complete realistic package with a horse, a rider, tack and matched riding and mounting clips. Its 85k triangles sit near the budget cap, and its textures need to come down from 4K to 2K.
3. **Malbers Horse Animset Pro ($74.99, $37.49 on sale).** The only option that covers both the realistic and stylized looks, with the deepest set of clips. It ranks lower because it is Unity-centric and its terms for use outside Unity are unverified.
4. **Toon Horse (CC-BY).** The best free stylized option, but it needs a canter clip and an account to download.
5. **Warhorse Lite.** It has a good rig, but its war-horse look is off-style and it lacks a trot.
6. **Quaternius.** CC0 and very light, but its fidelity is no better than the current horse.

## Reproduce

The render and inspection scripts were run from a temporary folder on the worker VM and are not saved in the repository. The pipeline was: import the GLB in Blender 4.2.3, scale to real size (horse about 2.3 m to the ears, rider 1.62 m), set the seated pose with a bone-direction solver, then render 96 Cycles samples with OIDN denoising at 1280×900.
