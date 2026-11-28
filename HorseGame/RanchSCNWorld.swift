import SceneKit
import UIKit

/// Lush Emerald Pasture — Horse Tales soft light, dense meadow, detailed barn interior.
/// Vegetation: Models/tree + meadow_clump + Models/turf photo albedo (HARD BAN runtime egg/capsule trees).
enum RanchSCNWorld {
    static func build(
        into scene: SCNScene,
        farmName: String,
        weathered: Double,
        lawnHeight: Double
    ) -> SCNNode {
        let root = SCNNode()
        root.name = "ranch3d"
        scene.rootNode.addChildNode(root)

        // Soft HT atmospheric fog — warm emerald haze (world-map-render afternoon)
        scene.fogStartDistance = 78
        scene.fogEndDistance = 190
        scene.fogColor = UIColor(red: 0.82, green: 0.88, blue: 0.78, alpha: 1)
        scene.background.contents = TextureFactory3D.sky
        scene.lightingEnvironment.contents = TextureFactory3D.sky
        // Low env intensity — kills plastic specular on USDZ coats
        scene.lightingEnvironment.intensity = 0.24

        addLighting(to: scene)
        addSkyDome(to: root)
        addTerrain(to: root, weathered: weathered, lawnHeight: lawnHeight)
        addDistantHills(to: root)
        addBarnWithInterior(to: root, at: WorldCoords3D.place(.barn), weathered: weathered)
        addHouse(to: root, at: WorldCoords3D.place(.house), farmName: farmName)
        addYardPath(to: root, from: WorldCoords3D.place(.house), to: WorldCoords3D.place(.barn))
        addFenceRing(to: root, center: WorldCoords3D.place(.pasture), radius: 9.5)
        addPastureGate(to: root, at: WorldCoords3D.place(.pasture) + SCNVector3(0, 0, 9.5))
        addTrailSignposts(to: root)
        addOrchardLadder(to: root, at: WorldCoords3D.place(.orchard))
        addBeachDriftwood(to: root, at: WorldCoords3D.place(.beach))
        addPastureSaltLick(to: root, at: WorldCoords3D.place(.pasture))
        addMeadowPicnic(to: root, at: WorldCoords3D.place(.wildMeadow))
        addLawnBirdbath(to: root, at: WorldCoords3D.place(.lawn))
        addPlazaBench(to: root, at: WorldCoords3D.place(.townPlaza))
        addForestStump(to: root, at: WorldCoords3D.place(.forest))
        addGardenWheelbarrow(to: root, at: WorldCoords3D.place(.gardenPlots))
        addGardenScarecrow(to: root, at: WorldCoords3D.place(.gardenPlots))
        addTackRail(to: root, at: WorldCoords3D.place(.garyTack))
        addTreatsCart(to: root, at: WorldCoords3D.place(.maryTreats))
        addRosaHitch(to: root, at: WorldCoords3D.place(.rosaHorses))
        addHouseLaundry(to: root, at: WorldCoords3D.place(.house))
        addMarkEquipment(to: root, at: WorldCoords3D.place(.markEquipment))
        addFrankPlanters(to: root, at: WorldCoords3D.place(.frankGarden))
        addJuanBreedingSign(to: root, at: WorldCoords3D.place(.juanBreeding))
        addRayBoutiqueDisplay(to: root, at: WorldCoords3D.place(.rayBoutique))
        addRaceBleachers(to: root, at: WorldCoords3D.place(.raceTrack))
        addDressageCornerFlowers(to: root, at: WorldCoords3D.place(.dressageArena))
        addBarrelChute(to: root, at: WorldCoords3D.place(.barrelArena))
        addJumpWingCups(to: root, at: WorldCoords3D.place(.jumpArena))
        addHouseMailbox(to: root, at: WorldCoords3D.place(.house))
        addPastureTrough(to: root, at: WorldCoords3D.place(.pasture))
        addForestLogPile(to: root, at: WorldCoords3D.place(.forest))
        addOrchardBaskets(to: root, at: WorldCoords3D.place(.orchard))
        addWashBrushShelf(to: root, at: WorldCoords3D.place(.washRack))
        addLawnSteppingStones(to: root, at: WorldCoords3D.place(.lawn))
        addBeachDock(to: root, at: WorldCoords3D.place(.beach))
        addPlazaFountain(to: root, at: WorldCoords3D.place(.townPlaza))
        addMeadowLanterns(to: root, at: WorldCoords3D.place(.wildMeadow))
        addRaceBanner(to: root, at: WorldCoords3D.place(.raceTrack))
        addGardenCompost(to: root, at: WorldCoords3D.place(.gardenPlots))
        addHouseWindowBoxes(to: root, at: WorldCoords3D.place(.house))
        addJumpBrushBoxes(to: root, at: WorldCoords3D.place(.jumpArena))
        addForestMushrooms(to: root, at: WorldCoords3D.place(.forest))
        addBarnExteriorLadder(to: root, at: WorldCoords3D.place(.barn))
        addMeadowStoneRing(to: root, at: WorldCoords3D.place(.wildMeadow))
        addTownFlowerBoxes(to: root)
        addPastureManureFork(to: root, at: WorldCoords3D.place(.pasture))
        addWellFlowerRing(to: root, at: WorldCoords3D.place(.well))
        addDressageCenterX(to: root, at: WorldCoords3D.place(.dressageArena))
        addBarrelEntryCones(to: root, at: WorldCoords3D.place(.barrelArena))
        addOrchardWateringCan(to: root, at: WorldCoords3D.place(.orchard))
        addBeachRopePosts(to: root, at: WorldCoords3D.place(.beach))
        addRaceStartBoxes(to: root, at: WorldCoords3D.place(.raceTrack))
        addLawnBirdFeeder(to: root, at: WorldCoords3D.place(.lawn))
        addForestCampfire(to: root, at: WorldCoords3D.place(.forest))
        addWashSoapShelf(to: root, at: WorldCoords3D.place(.washRack))
        addPlazaLamps(to: root, at: WorldCoords3D.place(.townPlaza))
        addPastureShadeAwning(to: root, at: WorldCoords3D.place(.pasture))
        addJumpNumberPlaques(to: root, at: WorldCoords3D.place(.jumpArena))
        addMeadowButterflyBush(to: root, at: WorldCoords3D.place(.wildMeadow))
        addBarnStrawCart(to: root, at: WorldCoords3D.place(.barn))
        addHousePorchChair(to: root, at: WorldCoords3D.place(.house))
        addHouseRainBarrel(to: root, at: WorldCoords3D.place(.house))
        addDressageMirrors(to: root, at: WorldCoords3D.place(.dressageArena))
        addBeachUmbrella(to: root, at: WorldCoords3D.place(.beach))
        addOrchardCrateStack(to: root, at: WorldCoords3D.place(.orchard))
        addJumpJudgeBooth(to: root, at: WorldCoords3D.place(.jumpArena))
        addWashBuckets(to: root, at: WorldCoords3D.place(.washRack))
        addForestPathLanterns(to: root, at: WorldCoords3D.place(.forest))
        addRaceDistanceMarkers(to: root, at: WorldCoords3D.place(.raceTrack))
        addPastureHayNet(to: root, at: WorldCoords3D.place(.pasture))
        addPlazaPlanters(to: root, at: WorldCoords3D.place(.townPlaza))
        addDressageCornerFlags(to: root, at: WorldCoords3D.place(.dressageArena))
        addGardenTrellis(to: root, at: WorldCoords3D.place(.gardenPlots))
        addBarnGritBox(to: root, at: WorldCoords3D.place(.barn))
        addBarrelTimingStand(to: root, at: WorldCoords3D.place(.barrelArena))
        addOrchardBirdhouse(to: root, at: WorldCoords3D.place(.orchard))
        addBeachOarRack(to: root, at: WorldCoords3D.place(.beach))
        addWashSpongeTray(to: root, at: WorldCoords3D.place(.washRack))
        addPastureHitchRail(to: root, at: WorldCoords3D.place(.pasture))
        addTownNoticeBoard(to: root, at: WorldCoords3D.place(.townPlaza))
        addRaceWinnerCircle(to: root, at: WorldCoords3D.place(.raceTrack))
        addMeadowFlowerCrates(to: root, at: WorldCoords3D.place(.wildMeadow))
        addHouseDoormat(to: root, at: WorldCoords3D.place(.house))
        addDressageMountingBlock(to: root, at: WorldCoords3D.place(.dressageArena))
        addGardenTomatoCages(to: root, at: WorldCoords3D.place(.gardenPlots))
        addForestCampStools(to: root, at: WorldCoords3D.place(.forest))
        addBeachCooler(to: root, at: WorldCoords3D.place(.beach))
        addBarnPitchforkRack(to: root, at: WorldCoords3D.place(.barn))
        addLawnHoseReel(to: root, at: WorldCoords3D.place(.lawn))
        addJumpWingFlowers(to: root, at: WorldCoords3D.place(.jumpArena))
        addRaceWaterBuckets(to: root, at: WorldCoords3D.place(.raceTrack))
        addWashBootScraper(to: root, at: WorldCoords3D.place(.washRack))
        addBarnGrainSacks(to: root, at: WorldCoords3D.place(.barn))
        addPlazaMarketTable(to: root, at: WorldCoords3D.place(.townPlaza))
        addPastureWaterHydrant(to: root, at: WorldCoords3D.place(.pasture))
        addHousePorchLantern(to: root, at: WorldCoords3D.place(.house))
        addOrchardBeeSkep(to: root, at: WorldCoords3D.place(.orchard))
        addGardenColdFrame(to: root, at: WorldCoords3D.place(.gardenPlots))
        addForestTrailCairn(to: root, at: WorldCoords3D.place(.forest))
        addBeachPicnicBlanket(to: root, at: WorldCoords3D.place(.beach))
        addBarrelHayBales(to: root, at: WorldCoords3D.place(.barrelArena))
        addDressageLetterStand(to: root, at: WorldCoords3D.place(.dressageArena))
        addTownClock(to: root, at: WorldCoords3D.place(.townPlaza))
        addPastureFenceStile(to: root, at: WorldCoords3D.place(.pasture))
        addBarnExteriorDutchDoors(to: root, at: WorldCoords3D.place(.barn))
        addHouseBarnLaneEdging(to: root)
        addWashBarnDirtApron(to: root, at: WorldCoords3D.place(.washRack))
        addTownPathGuidePosts(to: root)
        addDressageBoardFence(to: root, at: WorldCoords3D.place(.dressageArena))
        addJumpWarmupWing(to: root, at: WorldCoords3D.place(.jumpArena))
        addForestUndergrowthClumps(to: root, at: WorldCoords3D.place(.forest))
        addBarnAisleFeedCart(to: root, at: WorldCoords3D.place(.barn))
        addMarkScubaRack(to: root, at: WorldCoords3D.place(.markEquipment))
        addMarkShowTrailer(to: root, at: WorldCoords3D.place(.markEquipment))
        addForestCaveMouth(to: root, at: WorldCoords3D.place(.forest))
        addRaceInnerRail(to: root, at: WorldCoords3D.place(.raceTrack))
        addRosaStallFronts(to: root, at: WorldCoords3D.place(.rosaHorses))
        addMaryTreatBarrels(to: root, at: WorldCoords3D.place(.maryTreats))
        addJuanBreedingPens(to: root, at: WorldCoords3D.place(.juanBreeding))
        addOrchardLadderRail(to: root, at: WorldCoords3D.place(.orchard))
        addPastureTurnoutGatePair(to: root, at: WorldCoords3D.place(.pasture))
        addHouseKitchenGardenEdge(to: root, at: WorldCoords3D.place(.house))
        addGarySaddleRack(to: root, at: WorldCoords3D.place(.garyTack))
        addBeachTideWrack(to: root, at: WorldCoords3D.place(.beach))
        addBarrelPracticeDrum(to: root, at: WorldCoords3D.place(.barrelArena))
        addWellWinchBucket(to: root, at: WorldCoords3D.place(.well))
        addWashBrushWall(to: root, at: WorldCoords3D.place(.washRack))
        addFrankSeedBins(to: root, at: WorldCoords3D.place(.frankGarden))
        addRayClothingRail(to: root, at: WorldCoords3D.place(.rayBoutique))
        addMeadowWildflowerDrift(to: root, at: WorldCoords3D.place(.wildMeadow))
        addJumpCourseBrushLine(to: root, at: WorldCoords3D.place(.jumpArena))
        addTownPlazaBenchPair(to: root, at: WorldCoords3D.place(.townPlaza))
        addShowStewardBooth(to: root, at: WorldCoords3D.place(.dressageArena), label: "Abby")
        addShowStewardBooth(to: root, at: WorldCoords3D.place(.jumpArena), label: "Hilary")
        addShowStewardBooth(to: root, at: WorldCoords3D.place(.barrelArena), label: "Olivia")
        addShowStewardBooth(to: root, at: WorldCoords3D.place(.raceTrack), label: "Bob")
        addArenaApproachDirt(to: root)
        addLawnDryTurfPatches(to: root, at: WorldCoords3D.place(.lawn))
        addForestResourceStumps(to: root, at: WorldCoords3D.place(.forest))
        addBarnTackShelfJars(to: root, at: WorldCoords3D.place(.barn))
        addDressageLetterCones(to: root, at: WorldCoords3D.place(.dressageArena))
        addPastureCornerShelter(to: root, at: WorldCoords3D.place(.pasture))
        addBeachBoardwalkPlanks(to: root, at: WorldCoords3D.place(.beach))
        addGardenRowLabels(to: root, at: WorldCoords3D.place(.gardenPlots))
        addRacePaddockFence(to: root, at: WorldCoords3D.place(.raceTrack))
        addHouseChimneySmokeStack(to: root, at: WorldCoords3D.place(.house))
        addOrchardFenceSpur(to: root, at: WorldCoords3D.place(.orchard))
        addMeadowPicnicBlanketSet(to: root, at: WorldCoords3D.place(.wildMeadow))
        addJumpJudgeFlags(to: root, at: WorldCoords3D.place(.jumpArena))
        addWashHoseReelCart(to: root, at: WorldCoords3D.place(.washRack))
        addBarrelAlleyPoles(to: root, at: WorldCoords3D.place(.barrelArena))
        addTownShopAwnings(to: root)
        addForestPineNeedleCarpet(to: root, at: WorldCoords3D.place(.forest))
        addBarnManureWheelbarrow(to: root, at: WorldCoords3D.place(.barn))
        addPastureMineralBlock(to: root, at: WorldCoords3D.place(.pasture))
        addDressageQuarterLine(to: root, at: WorldCoords3D.place(.dressageArena))
        addPlazaFountainRimPlanters(to: root, at: WorldCoords3D.place(.townPlaza))
        addHouseBarnGravelRibbon(to: root)
        addBarnHayLoftLadder(to: root, at: WorldCoords3D.place(.barn))
        addWashSteamDrainGrate(to: root, at: WorldCoords3D.place(.washRack))
        addRaceOddsBoard(to: root, at: WorldCoords3D.place(.raceTrack))
        addCaveLanternPosts(to: root, at: WorldCoords3D.place(.forest))
        addMaryDisplayShelves(to: root, at: WorldCoords3D.place(.maryTreats))
        addGaryBridleWallRails(to: root, at: WorldCoords3D.place(.garyTack))
        addJumpWarmupStandards(to: root, at: WorldCoords3D.place(.jumpArena))
        addMeadowStonePath(to: root, at: WorldCoords3D.place(.wildMeadow))
        addRosaSaleSignage(to: root, at: WorldCoords3D.place(.rosaHorses))
        addJuanWaterTrough(to: root, at: WorldCoords3D.place(.juanBreeding))
        addBeachLifeguardPost(to: root, at: WorldCoords3D.place(.beach))
        addOrchardIrrigationCanal(to: root, at: WorldCoords3D.place(.orchard))
        addFrankCompostBins(to: root, at: WorldCoords3D.place(.frankGarden))
        addRayFittingMirror(to: root, at: WorldCoords3D.place(.rayBoutique))
        addMarkJumpStandardsStack(to: root, at: WorldCoords3D.place(.markEquipment))
        addLawnClothesline(to: root, at: WorldCoords3D.place(.lawn))
        addPastureFenceCornerBraces(to: root, at: WorldCoords3D.place(.pasture))
        addDressageJudgeTable(to: root, at: WorldCoords3D.place(.dressageArena))
        addBarrelTimingFlags(to: root, at: WorldCoords3D.place(.barrelArena))
        addTownPlazaLampPosts(to: root, at: WorldCoords3D.place(.townPlaza))
        addTownBarnDirtSpine(to: root)
        addBarnFeedRoomBins(to: root, at: WorldCoords3D.place(.barn))
        addWashMirrorRail(to: root, at: WorldCoords3D.place(.washRack))
        addForestTrailMileMarkers(to: root, at: WorldCoords3D.place(.forest))
        addJumpOxerPair(to: root, at: WorldCoords3D.place(.jumpArena))
        addRaceFinishBannerArch(to: root, at: WorldCoords3D.place(.raceTrack))
        addBeachSandDriftPads(to: root, at: WorldCoords3D.place(.beach))
        addHouseFrontSteps(to: root, at: WorldCoords3D.place(.house))
        addGardenScarecrowPole(to: root, at: WorldCoords3D.place(.gardenPlots))
        addWellStoneRing(to: root, at: WorldCoords3D.place(.well))
        addMeadowFenceGapStile(to: root, at: WorldCoords3D.place(.wildMeadow))
        addOrchardBeeHiveRow(to: root, at: WorldCoords3D.place(.orchard))
        addDressageCenterlineCones(to: root, at: WorldCoords3D.place(.dressageArena))
        addBarnAisleMats(to: root, at: WorldCoords3D.place(.barn))
        addPastureRoundBales(to: root, at: WorldCoords3D.place(.pasture))
        addGaryBitDisplay(to: root, at: WorldCoords3D.place(.garyTack))
        addMaryElixirJars(to: root, at: WorldCoords3D.place(.maryTreats))
        addForestFallenLogBridge(to: root, at: WorldCoords3D.place(.forest))
        addJumpLandingPoles(to: root, at: WorldCoords3D.place(.jumpArena))
        addBarrelCloverleafDrums(to: root, at: WorldCoords3D.place(.barrelArena))
        addRaceSpectatorUmbrellas(to: root, at: WorldCoords3D.place(.raceTrack))
        addPlazaMarketCrates(to: root, at: WorldCoords3D.place(.townPlaza))
        addWashCrossTies(to: root, at: WorldCoords3D.place(.washRack))
        addHouseWindowShutters(to: root, at: WorldCoords3D.place(.house))
        addBeachTidePoolRocks(to: root, at: WorldCoords3D.place(.beach))
        addLawnDryDirtPatchRing(to: root, at: WorldCoords3D.place(.lawn))
        addRosaHitchPosts(to: root, at: WorldCoords3D.place(.rosaHorses))
        addJuanBreedingRailFence(to: root, at: WorldCoords3D.place(.juanBreeding))
        addFrankToolLeanTo(to: root, at: WorldCoords3D.place(.frankGarden))
        addRayHatStand(to: root, at: WorldCoords3D.place(.rayBoutique))
        addMarkBarrelStack(to: root, at: WorldCoords3D.place(.markEquipment))
        addDressageMirrorPanel(to: root, at: WorldCoords3D.place(.dressageArena))
        addJumpBrushWingBoxes(to: root, at: WorldCoords3D.place(.jumpArena))
        addPastureShadeTreeRing(to: root, at: WorldCoords3D.place(.pasture))
        addMeadowDryTurfIslands(to: root, at: WorldCoords3D.place(.wildMeadow))
        addBarnDutchLatchHardware(to: root, at: WorldCoords3D.place(.barn))
        addOrchardFruitLadder(to: root, at: WorldCoords3D.place(.orchard))
        addBeachRopeCoil(to: root, at: WorldCoords3D.place(.beach))
        addCaveMouthMossLedge(to: root, at: WorldCoords3D.place(.forest))
        addBarnStallNamePlates(to: root, at: WorldCoords3D.place(.barn))
        addWashBucketShelf(to: root, at: WorldCoords3D.place(.washRack))
        addRaceStartingBell(to: root, at: WorldCoords3D.place(.raceTrack))
        addPlazaCobbleRing(to: root, at: WorldCoords3D.place(.townPlaza))
        addGardenWateringCans(to: root, at: WorldCoords3D.place(.gardenPlots))
        addHousePorchSwing(to: root, at: WorldCoords3D.place(.house))
        addPastureWaterTank(to: root, at: WorldCoords3D.place(.pasture))
        addJumpNumberStandards(to: root, at: WorldCoords3D.place(.jumpArena))
        addBarrelAlleyHayWall(to: root, at: WorldCoords3D.place(.barrelArena))
        addDressageLetterFlags(to: root, at: WorldCoords3D.place(.dressageArena))
        addForestBerryBushes(to: root, at: WorldCoords3D.place(.forest))
        addBeachDriftwoodBench(to: root, at: WorldCoords3D.place(.beach))
        addTownPathDryShoulder(to: root)
        addBarnPitchforkLean(to: root, at: WorldCoords3D.place(.barn))
        addGaryBlanketShelf(to: root, at: WorldCoords3D.place(.garyTack))
        addMaryCandyJars(to: root, at: WorldCoords3D.place(.maryTreats))
        addWellHandPump(to: root, at: WorldCoords3D.place(.well))
        addMeadowButterflyPatch(to: root, at: WorldCoords3D.place(.wildMeadow))
        addRaceOuterRailPosts(to: root, at: WorldCoords3D.place(.raceTrack))
        addJumpCupStandards(to: root, at: WorldCoords3D.place(.jumpArena))
        addOrchardCrateLadderPair(to: root, at: WorldCoords3D.place(.orchard))
        addHouseChimneyPot(to: root, at: WorldCoords3D.place(.house))
        addWashSoapBottles(to: root, at: WorldCoords3D.place(.washRack))
        addPastureGateLatchPost(to: root, at: WorldCoords3D.place(.pasture))
        addForestFernClumps(to: root, at: WorldCoords3D.place(.forest))
        addLawnSteppingDirtPads(to: root, at: WorldCoords3D.place(.lawn))
        addRosaFeedBuckets(to: root, at: WorldCoords3D.place(.rosaHorses))
        addJuanSaltBlockStand(to: root, at: WorldCoords3D.place(.juanBreeding))
        addFrankSeedSackStack(to: root, at: WorldCoords3D.place(.frankGarden))
        addRayBootRack(to: root, at: WorldCoords3D.place(.rayBoutique))
        addMarkTrailerHitchBlock(to: root, at: WorldCoords3D.place(.markEquipment))
        addDressageCornerRails(to: root, at: WorldCoords3D.place(.dressageArena))
        addBarrelStartCones(to: root, at: WorldCoords3D.place(.barrelArena))
        addRacePaddockGate(to: root, at: WorldCoords3D.place(.raceTrack))
        addBeachSandbagSeam(to: root, at: WorldCoords3D.place(.beach))
        addBarnAisleLanterns(to: root, at: WorldCoords3D.place(.barn))
        addWashRubberMat(to: root, at: WorldCoords3D.place(.washRack))
        addPlazaNoticeKiosk(to: root, at: WorldCoords3D.place(.townPlaza))
        addCaveApproachDirtPads(to: root, at: WorldCoords3D.place(.forest))
        addJumpInGate(to: root, at: WorldCoords3D.place(.jumpArena))
        addGaryStirrupHooks(to: root, at: WorldCoords3D.place(.garyTack))
        addMaryElixirShelf(to: root, at: WorldCoords3D.place(.maryTreats))
        addMeadowTrailGritPads(to: root, at: WorldCoords3D.place(.wildMeadow))
        addRosaHayWallRack(to: root, at: WorldCoords3D.place(.rosaHorses))
        addJuanBreedingBoard(to: root, at: WorldCoords3D.place(.juanBreeding))
        addFrankCompostForkLean(to: root, at: WorldCoords3D.place(.frankGarden))
        addBeachKelpTreatCrate(to: root, at: WorldCoords3D.place(.beach))
        addPastureDutchLatchPlate(to: root, at: WorldCoords3D.place(.pasture))
        addDressageMountingBlockPad(to: root, at: WorldCoords3D.place(.dressageArena))
        addBarrelAlleyDirt(to: root, at: WorldCoords3D.place(.barrelArena))
        addRaceJudgeUmbrella(to: root, at: WorldCoords3D.place(.raceTrack))
        addOrchardLadderLean(to: root, at: WorldCoords3D.place(.orchard))
        addWashBrushCaddy(to: root, at: WorldCoords3D.place(.washRack))
        addHouseMudroomBench(to: root, at: WorldCoords3D.place(.house))
        addForestTrailCairnStack(to: root, at: WorldCoords3D.place(.forest))
        addHilaryJumpBrushBox(to: root, at: WorldCoords3D.place(.jumpArena))
        addAbbyLetterCone(to: root, at: WorldCoords3D.place(.dressageArena))
        addOliviaBarrelPad(to: root, at: WorldCoords3D.place(.barrelArena))
        addBobFinishBunting(to: root, at: WorldCoords3D.place(.raceTrack))
        addGardenRowMarkers(to: root, at: WorldCoords3D.place(.gardenPlots))
        addWildMeadowNestBox(to: root, at: WorldCoords3D.place(.wildMeadow))
        addBarnDutchTopLeaf(to: root, at: WorldCoords3D.place(.barn))
        addTownPathDirtSeam(to: root, at: WorldCoords3D.place(.townPlaza))
        addMaryDisplayBasket(to: root, at: WorldCoords3D.place(.maryTreats))
        addGaryBitBoard(to: root, at: WorldCoords3D.place(.garyTack))
        addMarkTrailerChock(to: root, at: WorldCoords3D.place(.markEquipment))
        addJumpWarmupPoleRack(to: root, at: WorldCoords3D.place(.jumpArena))
        addDressageSandEdge(to: root, at: WorldCoords3D.place(.dressageArena))
        addBeachDriftwoodLog(to: root, at: WorldCoords3D.place(.beach))
        addLawnBootScraperStone(to: root, at: WorldCoords3D.place(.lawn))
        addCaveMouthTorch(to: root, at: WorldCoords3D.place(.forest))
        addPastureShadePost(to: root, at: WorldCoords3D.place(.pasture))
        addOliviaTimingStand(to: root, at: WorldCoords3D.place(.barrelArena))
        addAbbyJudgeChair(to: root, at: WorldCoords3D.place(.dressageArena))
        addHilaryNumberPegs(to: root, at: WorldCoords3D.place(.jumpArena))
        addBobRailFlag(to: root, at: WorldCoords3D.place(.raceTrack))
        addOrchardWheelbarrow(to: root, at: WorldCoords3D.place(.orchard))
        addRosaLeadRopeHooks(to: root, at: WorldCoords3D.place(.rosaHorses))
        addFrankPottingBench(to: root, at: WorldCoords3D.place(.frankGarden))
        addJuanFoalingStraw(to: root, at: WorldCoords3D.place(.juanBreeding))
        addWellBucketOnHook(to: root, at: WorldCoords3D.place(.well))
        addHousePorchRail(to: root, at: WorldCoords3D.place(.house))
        addBarnGroomingTote(to: root, at: WorldCoords3D.place(.barn))
        addRacePaddockDirt(to: root, at: WorldCoords3D.place(.raceTrack))
        addBeachTidePost(to: root, at: WorldCoords3D.place(.beach))
        addTownBenchPair(to: root, at: WorldCoords3D.place(.townPlaza))
        addMeadowPathFenceStile(to: root, at: WorldCoords3D.place(.wildMeadow))
        addBarrelConeCaddy(to: root, at: WorldCoords3D.place(.barrelArena))
        addJumpLandingDirt(to: root, at: WorldCoords3D.place(.jumpArena))
        addGarySaddlePadStack(to: root, at: WorldCoords3D.place(.garyTack))
        addPastureWaterTroughRim(to: root, at: WorldCoords3D.place(.pasture))
        addForestMushroomRing(to: root, at: WorldCoords3D.place(.forest))
        addMaryKelpJar(to: root, at: WorldCoords3D.place(.maryTreats))
        addMarkScubaFinRack(to: root, at: WorldCoords3D.place(.markEquipment))
        addWashDrainGrate(to: root, at: WorldCoords3D.place(.washRack))
        addGardenColdFrameLid(to: root, at: WorldCoords3D.place(.gardenPlots))
        addLawnSteppingRing(to: root, at: WorldCoords3D.place(.lawn))
        addStallDutchBottomLeaf(to: root, at: WorldCoords3D.place(.barn))
        addOrchardFruitCrate(to: root, at: WorldCoords3D.place(.orchard))
        addBobStartingGateLeaf(to: root, at: WorldCoords3D.place(.raceTrack))
        addAbbyArenaGritPads(to: root, at: WorldCoords3D.place(.dressageArena))
        addOliviaCloverleafDirt(to: root, at: WorldCoords3D.place(.barrelArena))
        addHilaryWingStandards(to: root, at: WorldCoords3D.place(.jumpArena))
        addRosaHaltersRail(to: root, at: WorldCoords3D.place(.rosaHorses))
        addJuanTeasingRail(to: root, at: WorldCoords3D.place(.juanBreeding))
        addBeachDuneGrassClump(to: root, at: WorldCoords3D.place(.beach))
        addTownLampPostBase(to: root, at: WorldCoords3D.place(.townPlaza))
        addMaryCounterScale(to: root, at: WorldCoords3D.place(.maryTreats))
        addGaryBridleTree(to: root, at: WorldCoords3D.place(.garyTack))
        addMarkJumpCupBin(to: root, at: WorldCoords3D.place(.markEquipment))
        addBarnAisleDirt(to: root, at: WorldCoords3D.place(.barn))
        addFrankSeedFlat(to: root, at: WorldCoords3D.place(.frankGarden))
        addForestLogBench(to: root, at: WorldCoords3D.place(.forest))
        addPastureGateStop(to: root, at: WorldCoords3D.place(.pasture))
        addRaceWinnerPodium(to: root, at: WorldCoords3D.place(.raceTrack))
        addWellStoneCurb(to: root, at: WorldCoords3D.place(.well))
        addDressageBootsRack(to: root, at: WorldCoords3D.place(.dressageArena))
        addJumpGroundLine(to: root, at: WorldCoords3D.place(.jumpArena))
        addRayScarvesRail(to: root, at: WorldCoords3D.place(.rayBoutique))
        addOrchardIrrigationRill(to: root, at: WorldCoords3D.place(.orchard))
        addLawnHoseBib(to: root, at: WorldCoords3D.place(.lawn))
        addCaveEntranceRubble(to: root, at: WorldCoords3D.place(.forest))
        addOliviaAlleyCones(to: root, at: WorldCoords3D.place(.barrelArena))
        addStallLatchBar(to: root, at: WorldCoords3D.place(.barn))
        addBobRailCap(to: root, at: WorldCoords3D.place(.raceTrack))
        addAbbyMirrorStand(to: root, at: WorldCoords3D.place(.dressageArena))
        addHilaryBrushFill(to: root, at: WorldCoords3D.place(.jumpArena))
        addRosaWaterBucket(to: root, at: WorldCoords3D.place(.rosaHorses))
        addJuanMuckFork(to: root, at: WorldCoords3D.place(.juanBreeding))
        addTownCobbleSeam(to: root, at: WorldCoords3D.place(.townPlaza))
        addBeachPicnicCrate(to: root, at: WorldCoords3D.place(.beach))
        addPastureMineralFeeder(to: root, at: WorldCoords3D.place(.pasture))
        addWashSaddlePadRail(to: root, at: WorldCoords3D.place(.washRack))
        addMeadowBeeSkep(to: root, at: WorldCoords3D.place(.wildMeadow))
        addGaryLeadShankHooks(to: root, at: WorldCoords3D.place(.garyTack))
        addOliviaBarrelLids(to: root, at: WorldCoords3D.place(.barrelArena))
        addFrankTrellisArch(to: root, at: WorldCoords3D.place(.frankGarden))
        addMarkTrailerJack(to: root, at: WorldCoords3D.place(.markEquipment))
        addDressageLetterBlock(to: root, at: WorldCoords3D.place(.dressageArena))
        addForestPineNeedlePad(to: root, at: WorldCoords3D.place(.forest))
        addBarnDutchHingeSet(to: root, at: WorldCoords3D.place(.barn))
        addTownPlanterRing(to: root, at: WorldCoords3D.place(.townPlaza))
        addJumpLandingFlags(to: root, at: WorldCoords3D.place(.jumpArena))
        addMaryTreatScoopBin(to: root, at: WorldCoords3D.place(.maryTreats))
        addRayBootBrush(to: root, at: WorldCoords3D.place(.rayBoutique))
        addWellWinchHandle(to: root, at: WorldCoords3D.place(.well))
        addRacePaddockHitch(to: root, at: WorldCoords3D.place(.raceTrack))
        addPastureHayRing(to: root, at: WorldCoords3D.place(.pasture))
        addWashSoapDish(to: root, at: WorldCoords3D.place(.washRack))
        addOrchardLadderRest(to: root, at: WorldCoords3D.place(.orchard))
        addBobJudgeClipboard(to: root, at: WorldCoords3D.place(.raceTrack))
        addLawnBirdBath(to: root, at: WorldCoords3D.place(.lawn))
        addRosaBlanketBar(to: root, at: WorldCoords3D.place(.rosaHorses))
        addJuanWaterYoke(to: root, at: WorldCoords3D.place(.juanBreeding))
        addAbbyCornerConePair(to: root, at: WorldCoords3D.place(.dressageArena))
        addHilaryStandardCups(to: root, at: WorldCoords3D.place(.jumpArena))
        addOliviaTimerCone(to: root, at: WorldCoords3D.place(.barrelArena))
        addTownNoticePin(to: root, at: WorldCoords3D.place(.townPlaza))
        addBarnStallNameplate(to: root, at: WorldCoords3D.place(.barn))
        addGaryCurryCombCup(to: root, at: WorldCoords3D.place(.garyTack))
        addMarkJumpPoleCart(to: root, at: WorldCoords3D.place(.markEquipment))
        addFrankWheelHoe(to: root, at: WorldCoords3D.place(.frankGarden))
        addBeachUmbrellaPole(to: root, at: WorldCoords3D.place(.beach))
        addMeadowFenceZigzag(to: root, at: WorldCoords3D.place(.wildMeadow))
        addDressageSandRake(to: root, at: WorldCoords3D.place(.dressageArena))
        addForestMossPatch(to: root, at: WorldCoords3D.place(.forest))
        addPastureGateBrace(to: root, at: WorldCoords3D.place(.pasture))
        addOliviaBarrelChalk(to: root, at: WorldCoords3D.place(.barrelArena))
        addHilaryWarmupRail(to: root, at: WorldCoords3D.place(.jumpArena))
        addTownFountainRim(to: root, at: WorldCoords3D.place(.townPlaza))
        addWashLeadTieRing(to: root, at: WorldCoords3D.place(.washRack))
        addMaryJarShelf(to: root, at: WorldCoords3D.place(.maryTreats))
        addRayMannequinBase(to: root, at: WorldCoords3D.place(.rayBoutique))
        addWellMossRing(to: root, at: WorldCoords3D.place(.well))
        addBobFinishRail(to: root, at: WorldCoords3D.place(.raceTrack))
        addRosaLeadBucket(to: root, at: WorldCoords3D.place(.rosaHorses))
        addJuanBrushHook(to: root, at: WorldCoords3D.place(.juanBreeding))
        addLawnSteppingArc(to: root, at: WorldCoords3D.place(.lawn))
        addCaveDripStalagmite(to: root, at: WorldCoords3D.place(.forest))
        addAbbyMountingRail(to: root, at: WorldCoords3D.place(.dressageArena))
        addOliviaBarrelPadRing(to: root, at: WorldCoords3D.place(.barrelArena))
        addBarnDutchCatchPlate(to: root, at: WorldCoords3D.place(.barn))
        addOrchardBeeBox(to: root, at: WorldCoords3D.place(.orchard))
        addGarySaddleSoap(to: root, at: WorldCoords3D.place(.garyTack))
        addMarkStandardBase(to: root, at: WorldCoords3D.place(.markEquipment))
        addFrankMulchPile(to: root, at: WorldCoords3D.place(.frankGarden))
        addMeadowWildRose(to: root, at: WorldCoords3D.place(.wildMeadow))
        addDressageBootsMat(to: root, at: WorldCoords3D.place(.dressageArena))
        addForestFernFrond(to: root, at: WorldCoords3D.place(.forest))
        addBeachSandToyBin(to: root, at: WorldCoords3D.place(.beach))
        addHilaryNumberBlock(to: root, at: WorldCoords3D.place(.jumpArena))
        addStallKickboard(to: root, at: WorldCoords3D.place(.barn))
        addTownMarketCrate(to: root, at: WorldCoords3D.place(.townPlaza))
        addOliviaPracticePole(to: root, at: WorldCoords3D.place(.barrelArena))
        addWashSpongeRack(to: root, at: WorldCoords3D.place(.washRack))
        addMaryCandyScoop(to: root, at: WorldCoords3D.place(.maryTreats))
        addRayHatPeg(to: root, at: WorldCoords3D.place(.rayBoutique))
        addWellRopeCoil(to: root, at: WorldCoords3D.place(.well))
        addBobRailReflector(to: root, at: WorldCoords3D.place(.raceTrack))
        addRosaHaltersPeg(to: root, at: WorldCoords3D.place(.rosaHorses))
        addJuanFoalBlanket(to: root, at: WorldCoords3D.place(.juanBreeding))
        addLawnWheelbarrow(to: root, at: WorldCoords3D.place(.lawn))
        addCaveGlowFungus(to: root, at: WorldCoords3D.place(.forest))
        addAbbyCenterMarker(to: root, at: WorldCoords3D.place(.dressageArena))
        addOliviaAlleyRail(to: root, at: WorldCoords3D.place(.barrelArena))
        addPastureDutchStop(to: root, at: WorldCoords3D.place(.pasture))
        addGaryBitHookExtra(to: root, at: WorldCoords3D.place(.garyTack))
        addMarkPoleCupCrate(to: root, at: WorldCoords3D.place(.markEquipment))
        addFrankSeedDibber(to: root, at: WorldCoords3D.place(.frankGarden))
        addBeachTideRope(to: root, at: WorldCoords3D.place(.beach))
        addMeadowLogSeat(to: root, at: WorldCoords3D.place(.wildMeadow))
        addForestPineConePile(to: root, at: WorldCoords3D.place(.forest))
        addBarnAisleBroom(to: root, at: WorldCoords3D.place(.barn))
        addTownCobblePatch(to: root, at: WorldCoords3D.place(.townPlaza))
        addHilaryGroundLineBlock(to: root, at: WorldCoords3D.place(.jumpArena))
        addOliviaBarrelChock(to: root, at: WorldCoords3D.place(.barrelArena))
        addAbbyRailFlowerBox(to: root, at: WorldCoords3D.place(.dressageArena))
        addStallHingeStrap(to: root, at: WorldCoords3D.place(.barn))
        addWashDrainPad(to: root, at: WorldCoords3D.place(.washRack))
        addMaryTreatBag(to: root, at: WorldCoords3D.place(.maryTreats))
        addRayMirrorStandSmall(to: root, at: WorldCoords3D.place(.rayBoutique))
        addWellCapStone(to: root, at: WorldCoords3D.place(.well))
        addBobWinnerFlag(to: root, at: WorldCoords3D.place(.raceTrack))
        addRosaGrainScoop(to: root, at: WorldCoords3D.place(.rosaHorses))
        addJuanTeasingGate(to: root, at: WorldCoords3D.place(.juanBreeding))
        addLawnSteppingOval(to: root, at: WorldCoords3D.place(.lawn))
        addOrchardPropLadder(to: root, at: WorldCoords3D.place(.orchard))
        addGaryLeatherRoll(to: root, at: WorldCoords3D.place(.garyTack))
        addMarkStandardUpright(to: root, at: WorldCoords3D.place(.markEquipment))
        addFrankHoseReelStake(to: root, at: WorldCoords3D.place(.frankGarden))
        addCaveMouthDirtFan(to: root, at: WorldCoords3D.place(.forest))
        addHilaryWingFlag(to: root, at: WorldCoords3D.place(.jumpArena))
        addOliviaConeCaddy(to: root, at: WorldCoords3D.place(.barrelArena))
        addPastureShadeRail(to: root, at: WorldCoords3D.place(.pasture))
        addBeachKelpBucket(to: root, at: WorldCoords3D.place(.beach))
        addTownBenchArm(to: root, at: WorldCoords3D.place(.townPlaza))
        addDressageJudgeUmbrella(to: root, at: WorldCoords3D.place(.dressageArena))
        addBarnDutchBolt(to: root, at: WorldCoords3D.place(.barn))
        addMeadowThistleClump(to: root, at: WorldCoords3D.place(.wildMeadow))
        addWashSaddleSoapShelf(to: root, at: WorldCoords3D.place(.washRack))
        addBobInnerRailPost(to: root, at: WorldCoords3D.place(.raceTrack))
        addForestRootKnob(to: root, at: WorldCoords3D.place(.forest))
        addHousePorchMat(to: root, at: WorldCoords3D.place(.house))
        addMaryCounterJar(to: root, at: WorldCoords3D.place(.maryTreats))
        addRayBootTray(to: root, at: WorldCoords3D.place(.rayBoutique))
        addWellBucketRest(to: root, at: WorldCoords3D.place(.well))
        addRosaSaddlePadBar(to: root, at: WorldCoords3D.place(.rosaHorses))
        addJuanStallFan(to: root, at: WorldCoords3D.place(.juanBreeding))
        addOrchardCrateLid(to: root, at: WorldCoords3D.place(.orchard))
        addCaveTorchBracket(to: root, at: WorldCoords3D.place(.forest))
        addAbbyRailMountBlock(to: root, at: WorldCoords3D.place(.dressageArena))
        addOliviaBarrelNumber(to: root, at: WorldCoords3D.place(.barrelArena))
        addHilaryBrushStake(to: root, at: WorldCoords3D.place(.jumpArena))
        addPastureGatePin(to: root, at: WorldCoords3D.place(.pasture))
        addTownPlanterSoil(to: root, at: WorldCoords3D.place(.townPlaza))
        addGaryBridleOil(to: root, at: WorldCoords3D.place(.garyTack))
        addMarkJumpFlagBag(to: root, at: WorldCoords3D.place(.markEquipment))
        addFrankColdFrameProp(to: root, at: WorldCoords3D.place(.frankGarden))
        addBeachSandBag(to: root, at: WorldCoords3D.place(.beach))
        addMeadowFenceStile(to: root, at: WorldCoords3D.place(.wildMeadow))
        addDressageLetterRail(to: root, at: WorldCoords3D.place(.dressageArena))
        addBarnDutchTopBolt(to: root, at: WorldCoords3D.place(.barn))
        addForestTrailMarker(to: root, at: WorldCoords3D.place(.forest))
        addOliviaTimingCone(to: root, at: WorldCoords3D.place(.barrelArena))
        addHilaryStandardLean(to: root, at: WorldCoords3D.place(.jumpArena))
        addWashBucketHook(to: root, at: WorldCoords3D.place(.washRack))
        addHouseSillFlowerBox(to: root, at: WorldCoords3D.place(.house))
        addMaryScoopTray(to: root, at: WorldCoords3D.place(.maryTreats))
        addRayScarfHook(to: root, at: WorldCoords3D.place(.rayBoutique))
        addWellStoneLip(to: root, at: WorldCoords3D.place(.well))
        addBobRailTie(to: root, at: WorldCoords3D.place(.raceTrack))
        addRosaHayNet(to: root, at: WorldCoords3D.place(.rosaHorses))
        addJuanWaterBucket(to: root, at: WorldCoords3D.place(.juanBreeding))
        addLawnHoseCoil(to: root, at: WorldCoords3D.place(.lawn))
        addCaveRubbleFan(to: root, at: WorldCoords3D.place(.forest))
        addAbbyCornerFlag(to: root, at: WorldCoords3D.place(.dressageArena))
        addOliviaAlleyPost(to: root, at: WorldCoords3D.place(.barrelArena))
        addStallKickBolt(to: root, at: WorldCoords3D.place(.barn))
        addGaryPadStackExtra(to: root, at: WorldCoords3D.place(.garyTack))
        addJumpWingBase(to: root, at: WorldCoords3D.place(.jumpCourse))
        addBeachSandRake(to: root, at: WorldCoords3D.place(.beach))
        addPlazaBenchArm(to: root, at: WorldCoords3D.place(.plaza))
        addOrchardAugerBit(to: root, at: WorldCoords3D.place(.orchard))
        addPastureSaltBlock(to: root, at: WorldCoords3D.place(.pasture))
        addTownLampBase(to: root, at: WorldCoords3D.place(.town))
        addWashBrushCrate(to: root, at: WorldCoords3D.place(.washRack))
        addForestMossClump(to: root, at: WorldCoords3D.place(.forest))
        addRaceRailEndKnob(to: root, at: WorldCoords3D.place(.raceTrack))
        addMeadowRoseTuft(to: root, at: WorldCoords3D.place(.wildMeadow))
        addPorchBootJack(to: root, at: WorldCoords3D.place(.house))
        addMarkDockRope(to: root, at: WorldCoords3D.place(.markEquipment))
        addDressageLetterPeg(to: root, at: WorldCoords3D.place(.dressageArena))
        addBarrelConePair(to: root, at: WorldCoords3D.place(.barrelArena))
        addBarnGrainScoop(to: root, at: WorldCoords3D.place(.barn))
        addBeachDriftPost(to: root, at: WorldCoords3D.place(.beach))
        addJumpStandardWedge(to: root, at: WorldCoords3D.place(.jumpCourse))
        addGaryBridlePeg(to: root, at: WorldCoords3D.place(.garyTack))
        addPlazaCobbleFan(to: root, at: WorldCoords3D.place(.plaza))
        addFrankTrellisStake(to: root, at: WorldCoords3D.place(.frankGarden))
        addWashSoapTray(to: root, at: WorldCoords3D.place(.washRack))
        addPastureRailWedge(to: root, at: WorldCoords3D.place(.pasture))
        addTownNoticePeg(to: root, at: WorldCoords3D.place(.town))
        addCaveLedgeLip(to: root, at: WorldCoords3D.place(.forest))
        addAbbyMountCrate(to: root, at: WorldCoords3D.place(.dressageArena))
        addOliviaGateCone(to: root, at: WorldCoords3D.place(.barrelArena))
        addBarnDutchPinPair(to: root, at: WorldCoords3D.place(.barn))
        addMarySpiceJar(to: root, at: WorldCoords3D.place(.maryTreats))
        addRayMirrorStand(to: root, at: WorldCoords3D.place(.rayBoutique))
        addLawnStoneBath(to: root, at: WorldCoords3D.place(.lawn))
        addOrchardPropCrate(to: root, at: WorldCoords3D.place(.orchard))
        addWellBucketHook(to: root, at: WorldCoords3D.place(.well))
        addRosaBlanketRail(to: root, at: WorldCoords3D.place(.rosaHorses))
        addJuanStallBrush(to: root, at: WorldCoords3D.place(.juanBreeding))
        addPorchDoormatEdge(to: root, at: WorldCoords3D.place(.house))
        addBeachKelpCrate(to: root, at: WorldCoords3D.place(.beach))
        addJumpFlowerTub(to: root, at: WorldCoords3D.place(.jumpCourse))
        addRaceWinnerPlaque(to: root, at: WorldCoords3D.place(.raceTrack))
        addGarySoapTin(to: root, at: WorldCoords3D.place(.garyTack))
        addPlazaShadePole(to: root, at: WorldCoords3D.place(.plaza))
        addForestPineConeFan(to: root, at: WorldCoords3D.place(.forest))
        addWashScrapeGrid(to: root, at: WorldCoords3D.place(.washRack))
        addPastureMineralTub(to: root, at: WorldCoords3D.place(.pasture))
        addTownCurbStone(to: root, at: WorldCoords3D.place(.town))
        addAbbyLetterStake(to: root, at: WorldCoords3D.place(.dressageArena))
        addOliviaChuteRail(to: root, at: WorldCoords3D.place(.barrelArena))
        addBarnHayTwine(to: root, at: WorldCoords3D.place(.barn))
        addMarkScubaCrate(to: root, at: WorldCoords3D.place(.markEquipment))
        addAbbySandDrag(to: root, at: WorldCoords3D.place(.dressageArena))
        addBarrelHayBale(to: root, at: WorldCoords3D.place(.barrelArena))
        addStallWaterCup(to: root, at: WorldCoords3D.place(.barn))
        addWildMeadowFern(to: root, at: WorldCoords3D.place(.wildMeadow))
        addHouseWindowLatch(to: root, at: WorldCoords3D.place(.house))
        addFrankCompostBin(to: root, at: WorldCoords3D.place(.frankGarden))
        addCaveTorchArm(to: root, at: WorldCoords3D.place(.forest))
        addLawnClocheFrame(to: root, at: WorldCoords3D.place(.lawn))
        addJumpWingFlag(to: root, at: WorldCoords3D.place(.jumpCourse))
        addRaceRailBracket(to: root, at: WorldCoords3D.place(.raceTrack))
        addGaryBootJack(to: root, at: WorldCoords3D.place(.garyTack))
        addPlazaFountainRim(to: root, at: WorldCoords3D.place(.plaza))
        addRosaFeedScoop(to: root, at: WorldCoords3D.place(.rosaHorses))
        addJuanBreedBoard(to: root, at: WorldCoords3D.place(.juanBreeding))
        addMaryTinShelf(to: root, at: WorldCoords3D.place(.maryTreats))
        addRayRibbonSpool(to: root, at: WorldCoords3D.place(.rayBoutique))
        addWashHoseBib(to: root, at: WorldCoords3D.place(.washRack))
        addPastureLickHolder(to: root, at: WorldCoords3D.place(.pasture))
        addOrchardBeeBrick(to: root, at: WorldCoords3D.place(.orchard))
        addBeachTideMarker(to: root, at: WorldCoords3D.place(.beach))
        addAbbyJudgeStool(to: root, at: WorldCoords3D.place(.dressageArena))
        addOliviaChuteGatePin(to: root, at: WorldCoords3D.place(.barrelArena))
        addBarnDutchLatchKnob(to: root, at: WorldCoords3D.place(.barn))
        addTownLampWick(to: root, at: WorldCoords3D.place(.town))
        addForestRootKnoll(to: root, at: WorldCoords3D.place(.forest))
        addWellCrankHandle(to: root, at: WorldCoords3D.place(.well))
        addMarkFinMask(to: root, at: WorldCoords3D.place(.markEquipment))
        addFrankTrellisTie(to: root, at: WorldCoords3D.place(.frankGarden))
        addJumpRailCup(to: root, at: WorldCoords3D.place(.jumpCourse))
        addRaceStartBell(to: root, at: WorldCoords3D.place(.raceTrack))
        addGaryPadRoll(to: root, at: WorldCoords3D.place(.garyTack))
        addPlazaBenchSlat(to: root, at: WorldCoords3D.place(.plaza))
        addWashDrainMesh(to: root, at: WorldCoords3D.place(.washRack))
        addPastureHitchRing(to: root, at: WorldCoords3D.place(.pasture))
        addCaveDripStone(to: root, at: WorldCoords3D.place(.forest))
        addLawnStepDisk(to: root, at: WorldCoords3D.place(.lawn))
        addAbbyArenaRailEnd(to: root, at: WorldCoords3D.place(.dressageArena))
        addOliviaBarrelChalkLine(to: root, at: WorldCoords3D.place(.barrelArena))
        addBarnPitchforkRest(to: root, at: WorldCoords3D.place(.barn))
        addMaryTreatScale(to: root, at: WorldCoords3D.place(.maryTreats))
        addRayDressForm(to: root, at: WorldCoords3D.place(.rayBoutique))
        addRosaLeadHook(to: root, at: WorldCoords3D.place(.rosaHorses))
        addJuanNamePlate(to: root, at: WorldCoords3D.place(.juanBreeding))
        addHousePorchBell(to: root, at: WorldCoords3D.place(.house))
        addBeachOarBracket(to: root, at: WorldCoords3D.place(.beach))
        addTownCobbleEdge(to: root, at: WorldCoords3D.place(.town))
        addWildMeadowThistle(to: root, at: WorldCoords3D.place(.wildMeadow))
        addOrchardPickLadder(to: root, at: WorldCoords3D.place(.orchard))
        addJumpGuideRail(to: root, at: WorldCoords3D.place(.jumpCourse))
        addRacePodiumStep(to: root, at: WorldCoords3D.place(.raceTrack))
        addGaryBlanketFold(to: root, at: WorldCoords3D.place(.garyTack))
        addFrankSeedTray(to: root, at: WorldCoords3D.place(.frankGarden))
        addAbbyCornerMirror(to: root, at: WorldCoords3D.place(.dressageArena))
        addOliviaAlleyChalk(to: root, at: WorldCoords3D.place(.barrelArena))
        addBarnDutchLeafBolt(to: root, at: WorldCoords3D.place(.barn))
        addWashSpongeCaddy(to: root, at: WorldCoords3D.place(.washRack))
        addCaveWallNiche(to: root, at: WorldCoords3D.place(.forest))
        addPlazaPlanterRim(to: root, at: WorldCoords3D.place(.plaza))
        addMarkTankStrap(to: root, at: WorldCoords3D.place(.markEquipment))
        addPastureGateWedge(to: root, at: WorldCoords3D.place(.pasture))
        addRosaLeadBucketTray(to: root, at: WorldCoords3D.place(.rosaHorses))
        addJuanGrainBinLid(to: root, at: WorldCoords3D.place(.juanBreeding))
        addMaryHerbMortar(to: root, at: WorldCoords3D.place(.maryTreats))
        addRayScarfPeg(to: root, at: WorldCoords3D.place(.rayBoutique))
        addHouseBootRack(to: root, at: WorldCoords3D.place(.house))
        addLawnHoseCart(to: root, at: WorldCoords3D.place(.lawn))
        addWellMossPad(to: root, at: WorldCoords3D.place(.well))
        addBeachDriftRope(to: root, at: WorldCoords3D.place(.beach))
        addJumpWingBrace(to: root, at: WorldCoords3D.place(.jumpCourse))
        addRaceRailSpike(to: root, at: WorldCoords3D.place(.raceTrack))
        addGaryOilTin(to: root, at: WorldCoords3D.place(.garyTack))
        addTownNoticeClip(to: root, at: WorldCoords3D.place(.town))
        addAbbyMountStep(to: root, at: WorldCoords3D.place(.dressageArena))
        addOliviaAlleyPad(to: root, at: WorldCoords3D.place(.barrelArena))
        addBarnHayFork(to: root, at: WorldCoords3D.place(.barn))
        addWashSpongeShelf(to: root, at: WorldCoords3D.place(.washRack))
        addForestFernTuft(to: root, at: WorldCoords3D.place(.forest))
        addOrchardCrateRow(to: root, at: WorldCoords3D.place(.orchard))
        addPlazaLampHook(to: root, at: WorldCoords3D.place(.plaza))
        addFrankWaterCan(to: root, at: WorldCoords3D.place(.frankGarden))
        addJumpRailStop(to: root, at: WorldCoords3D.place(.jumpCourse))
        addRaceFinishBunting(to: root, at: WorldCoords3D.place(.raceTrack))
        addPastureShadeCloth(to: root, at: WorldCoords3D.place(.pasture))
        addCaveFloorGrit(to: root, at: WorldCoords3D.place(.forest))
        addMaryJarRow(to: root, at: WorldCoords3D.place(.maryTreats))
        addRosaSaddleSoap(to: root, at: WorldCoords3D.place(.rosaHorses))
        addJuanLeadHook(to: root, at: WorldCoords3D.place(.juanBreeding))
        addRayHatPole(to: root, at: WorldCoords3D.place(.rayBoutique))
        addHouseLanternBracket(to: root, at: WorldCoords3D.place(.house))
        addBeachShellFan(to: root, at: WorldCoords3D.place(.beach))
        addWildMeadowClover(to: root, at: WorldCoords3D.place(.wildMeadow))
        addGaryStirrupHook(to: root, at: WorldCoords3D.place(.garyTack))
        addAbbyLetterBox(to: root, at: WorldCoords3D.place(.dressageArena))
        addOliviaConeStack(to: root, at: WorldCoords3D.place(.barrelArena))
        addBarnDutchHasp(to: root, at: WorldCoords3D.place(.barn))
        addWashSoapBar(to: root, at: WorldCoords3D.place(.washRack))
        addMarkRegulator(to: root, at: WorldCoords3D.place(.markEquipment))
        addLawnStoneBorder(to: root, at: WorldCoords3D.place(.lawn))
        addWellRopeSpool(to: root, at: WorldCoords3D.place(.well))
        addTownBenchSlat(to: root, at: WorldCoords3D.place(.town))
        addJumpFlowerBox(to: root, at: WorldCoords3D.place(.jumpCourse))
        addRaceStartingGatePin(to: root, at: WorldCoords3D.place(.raceTrack))
        addPastureWaterTrough(to: root, at: WorldCoords3D.place(.pasture))
        addCaveMossShelf(to: root, at: WorldCoords3D.place(.forest))
        addPlazaStoneCircle(to: root, at: WorldCoords3D.place(.plaza))
        addOrchardBasket(to: root, at: WorldCoords3D.place(.orchard))
        addFrankColdFrame(to: root, at: WorldCoords3D.place(.frankGarden))
        addBeachBuoyPost(to: root, at: WorldCoords3D.place(.beach))
        addRosaBrushCaddy(to: root, at: WorldCoords3D.place(.rosaHorses))
        addJuanStallTag(to: root, at: WorldCoords3D.place(.juanBreeding))
        addMaryScoopBag(to: root, at: WorldCoords3D.place(.maryTreats))
        addGaryGirthHook(to: root, at: WorldCoords3D.place(.garyTack))
        addAbbyRailCap(to: root, at: WorldCoords3D.place(.dressageArena))
        addOliviaBarrelTag(to: root, at: WorldCoords3D.place(.barrelArena))
        addBarnGrainBin(to: root, at: WorldCoords3D.place(.barn))
        addWashHoseHook(to: root, at: WorldCoords3D.place(.washRack))
        addForestPineNeedle(to: root, at: WorldCoords3D.place(.forest))
        addHouseSillPlanter(to: root, at: WorldCoords3D.place(.house))
        addRaceMileMarker(to: root, at: WorldCoords3D.place(.raceTrack))
        addLawnPathDisk(to: root, at: WorldCoords3D.place(.lawn))
        addJumpWingNumber(to: root, at: WorldCoords3D.place(.jumpCourse))
        addPastureFenceBrace(to: root, at: WorldCoords3D.place(.pasture))
        addCaveLichenPatch(to: root, at: WorldCoords3D.place(.forest))
        addTownLampBracket(to: root, at: WorldCoords3D.place(.town))
        addMarkMaskStrap(to: root, at: WorldCoords3D.place(.markEquipment))
        addOrchardPropHook(to: root, at: WorldCoords3D.place(.orchard))
        addFrankHoseBib(to: root, at: WorldCoords3D.place(.frankGarden))
        addBeachKelpPile(to: root, at: WorldCoords3D.place(.beach))
        addAbbySandEdge(to: root, at: WorldCoords3D.place(.dressageArena))
        addOliviaChuteLatch(to: root, at: WorldCoords3D.place(.barrelArena))
        addBarnDutchStrike(to: root, at: WorldCoords3D.place(.barn))
        addPlazaFountainEdge(to: root, at: WorldCoords3D.place(.plaza))
        addRosaFeedBag(to: root, at: WorldCoords3D.place(.rosaHorses))
        addJuanBrushRack(to: root, at: WorldCoords3D.place(.juanBreeding))
        addMaryTinRow(to: root, at: WorldCoords3D.place(.maryTreats))
        addRayMirrorFrame(to: root, at: WorldCoords3D.place(.rayBoutique))
        addWashDrainChannel(to: root, at: WorldCoords3D.place(.washRack))
        addWellCopingRing(to: root, at: WorldCoords3D.place(.well))
        addWildMeadowDaisy(to: root, at: WorldCoords3D.place(.wildMeadow))
        addGaryPadRail(to: root, at: WorldCoords3D.place(.garyTack))
        addJumpStandardPin(to: root, at: WorldCoords3D.place(.jumpCourse))
        addRaceRailTie(to: root, at: WorldCoords3D.place(.raceTrack))
        addPastureHayCradle(to: root, at: WorldCoords3D.place(.pasture))
        addHouseBootTray(to: root, at: WorldCoords3D.place(.house))
        addForestRootCurl(to: root, at: WorldCoords3D.place(.forest))
        addCaveWallCrack(to: root, at: WorldCoords3D.place(.forest))
        addTownFlowerSoil(to: root, at: WorldCoords3D.place(.town))
        addLawnClocheGlass(to: root, at: WorldCoords3D.place(.lawn))
        addAbbyJudgeTable(to: root, at: WorldCoords3D.place(.dressageArena))
        addOliviaBarrelWedge(to: root, at: WorldCoords3D.place(.barrelArena))
        addBarnDutchHingeStrap(to: root, at: WorldCoords3D.place(.barn))
        addBeachSandRidge(to: root, at: WorldCoords3D.place(.beach))
        addMarkFinRack(to: root, at: WorldCoords3D.place(.markEquipment))
        addOrchardHandCart(to: root, at: WorldCoords3D.place(.orchard))
        addFrankTrellisCross(to: root, at: WorldCoords3D.place(.frankGarden))
        addPlazaCobblePad(to: root, at: WorldCoords3D.place(.plaza))
        addRaceWinnerFlag(to: root, at: WorldCoords3D.place(.raceTrack))
        addJumpGroundCup(to: root, at: WorldCoords3D.place(.jumpCourse))
        addPastureGateLatch(to: root, at: WorldCoords3D.place(.pasture))
        addWashPailHook(to: root, at: WorldCoords3D.place(.washRack))
        addRosaHalterShelf(to: root, at: WorldCoords3D.place(.rosaHorses))
        addJuanWaterHose(to: root, at: WorldCoords3D.place(.juanBreeding))
        addMaryTreatScoop(to: root, at: WorldCoords3D.place(.maryTreats))
        addRayDressFormBase(to: root, at: WorldCoords3D.place(.rayBoutique))
        addCaveStalactite(to: root, at: WorldCoords3D.place(.forest))
        addForestMossPad(to: root, at: WorldCoords3D.place(.forest))
        addTownCobbleStrip(to: root, at: WorldCoords3D.place(.town))
        addWellBucketRope(to: root, at: WorldCoords3D.place(.well))
        addAbbyLetterStakeBase(to: root, at: WorldCoords3D.place(.dressageArena))
        addOliviaAlleyMirror(to: root, at: WorldCoords3D.place(.barrelArena))
        addBarnDutchLatchBar(to: root, at: WorldCoords3D.place(.barn))
        addBeachTideStaff(to: root, at: WorldCoords3D.place(.beach))
        addGaryBlanketPeg(to: root, at: WorldCoords3D.place(.garyTack))
        addHousePorchSpindle(to: root, at: WorldCoords3D.place(.house))
        addLawnTapStem(to: root, at: WorldCoords3D.place(.lawn))
        addWildMeadowRock(to: root, at: WorldCoords3D.place(.wildMeadow))
        addJumpWingBracePin(to: root, at: WorldCoords3D.place(.jumpCourse))
        addRaceRailCapKnob(to: root, at: WorldCoords3D.place(.raceTrack))
        addPastureSaltTray(to: root, at: WorldCoords3D.place(.pasture))
        addFrankSeedFlatBox(to: root, at: WorldCoords3D.place(.frankGarden))
        addBarnDutchSlideBolt(to: root, at: WorldCoords3D.place(.barn))
        addOliviaAlleyMirrorRim(to: root, at: WorldCoords3D.place(.washRack))
        addDressageLetterPad(to: root, at: WorldCoords3D.place(.dressageArena))
        addBeachTidePole(to: root, at: WorldCoords3D.place(.beach))
        addRosaGrainBinLid(to: root, at: WorldCoords3D.place(.rosaHorses))
        addMaryTreatJar(to: root, at: WorldCoords3D.place(.maryTreats))
        addJuanBreedingGateLatch(to: root, at: WorldCoords3D.place(.juanBreeding))
        addMarkToolCaddy(to: root, at: WorldCoords3D.place(.markEquipment))
        addRayBoutiqueHanger(to: root, at: WorldCoords3D.place(.rayBoutique))
        addTownPlazaBenchLeg(to: root, at: WorldCoords3D.place(.townPlaza))
        addForestCampStool(to: root, at: WorldCoords3D.place(.forest))
        addBarrelConeBase(to: root, at: WorldCoords3D.place(.barrelArena))
        addWashRackDrainGrate(to: root, at: WorldCoords3D.place(.washRack))
        addHouseDoormatEdge(to: root, at: WorldCoords3D.place(.house))
        addOrchardLadderRung(to: root, at: WorldCoords3D.place(.orchard))
        addWellLipMoss(to: root, at: WorldCoords3D.place(.well))
        addGardenPlotStake(to: root, at: WorldCoords3D.place(.gardenPlots))
        addLawnSprinklerHead(to: root, at: WorldCoords3D.place(.lawn))
        addPastureFenceInsulator(to: root, at: WorldCoords3D.place(.pasture))
        addRaceStartFlagBase(to: root, at: WorldCoords3D.place(.raceTrack))
        addJumpGroundFlowerPot(to: root, at: WorldCoords3D.place(.jumpCourse))
        addPlazaCobbleWedge(to: root, at: WorldCoords3D.place(.plaza))
        addAbbyLetterClip(to: root, at: WorldCoords3D.place(.dressageArena))
        addGaryConditionerTin(to: root, at: WorldCoords3D.place(.garyTack))
        addBarnManureForkRest(to: root, at: WorldCoords3D.place(.barn))
        addTownNoticeTack(to: root, at: WorldCoords3D.place(.town))
        addBeachPail(to: root, at: WorldCoords3D.place(.beach))
        addWildMeadowAster(to: root, at: WorldCoords3D.place(.wildMeadow))
        addFrankHoeRest(to: root, at: WorldCoords3D.place(.frankGarden))
        addRosaWaterTrough(to: root, at: WorldCoords3D.place(.rosaHorses))
        addMaryCandyBox(to: root, at: WorldCoords3D.place(.maryTreats))
        addJuanStallCard(to: root, at: WorldCoords3D.place(.juanBreeding))
        addMarkWrenchTray(to: root, at: WorldCoords3D.place(.markEquipment))
        addOliviaSpongeTray(to: root, at: WorldCoords3D.place(.washRack))
        addDressageMountBlock(to: root, at: WorldCoords3D.place(.dressageArena))
        addForestTrailCairnExtra(to: root, at: WorldCoords3D.place(.forest))
        addRayBootShelf(to: root, at: WorldCoords3D.place(.rayBoutique))
        addBarrelTimerPad(to: root, at: WorldCoords3D.place(.barrelArena))
        addRaceRailBrace(to: root, at: WorldCoords3D.place(.raceTrack))
        addPastureHayNetRing(to: root, at: WorldCoords3D.place(.pasture))
        addOrchardPropCrateLid(to: root, at: WorldCoords3D.place(.orchard))
        addHouseStoopRug(to: root, at: WorldCoords3D.place(.house))
        addLawnHoseCoupler(to: root, at: WorldCoords3D.place(.lawn))
        addJumpWingBracePlate(to: root, at: WorldCoords3D.place(.jumpCourse))
        addPlazaLampGlow(to: root, at: WorldCoords3D.place(.plaza))
        addTownClockHand(to: root, at: WorldCoords3D.place(.town))
        addAbbyLetterBaseRing(to: root, at: WorldCoords3D.place(.dressageArena))
        addWellBucketRopeKnot(to: root, at: WorldCoords3D.place(.well))
        addGaryOilBrush(to: root, at: WorldCoords3D.place(.garyTack))
        addBarnDutchHingePin(to: root, at: WorldCoords3D.place(.barn))
        addBeachKelpStake(to: root, at: WorldCoords3D.place(.beach))
        addWildMeadowDandelion(to: root, at: WorldCoords3D.place(.wildMeadow))
        addFrankWateringCan(to: root, at: WorldCoords3D.place(.frankGarden))
        addRosaBridleHook(to: root, at: WorldCoords3D.place(.rosaHorses))
        addJuanBreedingGatePin(to: root, at: WorldCoords3D.place(.juanBreeding))
        addMarkScubaTankStand(to: root, at: WorldCoords3D.place(.markEquipment))
        addOliviaWashSoapBar(to: root, at: WorldCoords3D.place(.washRack))
        addRaceWinnerRibbon(to: root, at: WorldCoords3D.place(.raceTrack))
        addMaryTreatTin(to: root, at: WorldCoords3D.place(.maryTreats))
        addDressageRailCap(to: root, at: WorldCoords3D.place(.dressageArena))
        addBarrelStartCone(to: root, at: WorldCoords3D.place(.barrelArena))
        addJumpGroundLinePole(to: root, at: WorldCoords3D.place(.jumpCourse))
        addForestLanternHook(to: root, at: WorldCoords3D.place(.forest))
        addGardenPlotMulch(to: root, at: WorldCoords3D.place(.gardenPlots))
        addLawnCroquetWicket(to: root, at: WorldCoords3D.place(.lawn))
        addPastureFencePostCap(to: root, at: WorldCoords3D.place(.pasture))
        addRayMannequinPeg(to: root, at: WorldCoords3D.place(.rayBoutique))
        addOrchardAppleCrate(to: root, at: WorldCoords3D.place(.orchard))
        addHouseWindowShutter(to: root, at: WorldCoords3D.place(.house))
        addTownPlanterRim(to: root, at: WorldCoords3D.place(.town))
        addWashRackHoseBib(to: root, at: WorldCoords3D.place(.washRack))
        addPlazaCobbleEdge(to: root, at: WorldCoords3D.place(.plaza))
        addBeachTideGauge(to: root, at: WorldCoords3D.place(.beach))
        addAbbyLetterStakeRing(to: root, at: WorldCoords3D.place(.dressageArena))
        addGarySaddlePadClip(to: root, at: WorldCoords3D.place(.garyTack))
        addBarnDutchThumbLatch(to: root, at: WorldCoords3D.place(.barn))
        addFrankSeedRowMarker(to: root, at: WorldCoords3D.place(.frankGarden))
        addRosaHayFork(to: root, at: WorldCoords3D.place(.rosaHorses))
        addMaryLollipopJar(to: root, at: WorldCoords3D.place(.maryTreats))
        addMarkToolPegboard(to: root, at: WorldCoords3D.place(.markEquipment))
        addOliviaBrushCup(to: root, at: WorldCoords3D.place(.washRack))
        addRaceFinishBanner(to: root, at: WorldCoords3D.place(.raceTrack))
        addJumpNumberPlaque(to: root, at: WorldCoords3D.place(.jumpCourse))
        addJuanStallClip(to: root, at: WorldCoords3D.place(.juanBreeding))
        addDressageJudgeBoothStep(to: root, at: WorldCoords3D.place(.dressageArena))
        addBarrelRailPost(to: root, at: WorldCoords3D.place(.barrelArena))
        addPastureShadePole(to: root, at: WorldCoords3D.place(.pasture))
        addForestMossStone(to: root, at: WorldCoords3D.place(.forest))
        addRayScarfFold(to: root, at: WorldCoords3D.place(.rayBoutique))
        addGardenTomatoCage(to: root, at: WorldCoords3D.place(.gardenPlots))
        addLawnSprinklerValve(to: root, at: WorldCoords3D.place(.lawn))
        addOrchardBirdBath(to: root, at: WorldCoords3D.place(.orchard))
        addHouseChimneyCap(to: root, at: WorldCoords3D.place(.house))
        addWildMeadowButtercup(to: root, at: WorldCoords3D.place(.wildMeadow))
        addBarnStrawBale(to: root, at: WorldCoords3D.place(.barn))
        addBeachShellPile(to: root, at: WorldCoords3D.place(.beach))
        addGaryBitPolishRag(to: root, at: WorldCoords3D.place(.garyTack))
        addAbbyLetterBrace(to: root, at: WorldCoords3D.place(.dressageArena))
        addTownPlazaSeatRail(to: root, at: WorldCoords3D.place(.town))
        addWellWinchKnob(to: root, at: WorldCoords3D.place(.well))
        addWashRackDrainCover(to: root, at: WorldCoords3D.place(.washRack))
        addPlazaFountainLip(to: root, at: WorldCoords3D.place(.plaza))
        addRacePaddockLatch(to: root, at: WorldCoords3D.place(.raceTrack))
        addJumpWingSandbag(to: root, at: WorldCoords3D.place(.jumpCourse))
        addOliviaSpongeRack(to: root, at: WorldCoords3D.place(.washRack))
        addPastureSaltBrick(to: root, at: WorldCoords3D.place(.pasture))
        addFrankCompostMound(to: root, at: WorldCoords3D.place(.frankGarden))
        addRosaOatScoop(to: root, at: WorldCoords3D.place(.rosaHorses))
        addMaryRibbonSpool(to: root, at: WorldCoords3D.place(.maryTreats))
        addJuanGateHinge(to: root, at: WorldCoords3D.place(.juanBreeding))
        addMarkScubaMaskHook(to: root, at: WorldCoords3D.place(.markEquipment))
        addDressageWarmupCone(to: root, at: WorldCoords3D.place(.dressageArena))
        addBarrelTimingGate(to: root, at: WorldCoords3D.place(.barrelArena))
        addHouseRainBarrelSpigot(to: root, at: WorldCoords3D.place(.house))
        addLawnGardenGnome(to: root, at: WorldCoords3D.place(.lawn))
        addForestTrailBlaze(to: root, at: WorldCoords3D.place(.forest))
        addOrchardPropLadderRung(to: root, at: WorldCoords3D.place(.orchard))
        addRayHatBox(to: root, at: WorldCoords3D.place(.rayBoutique))
        addPlazaLampBracket(to: root, at: WorldCoords3D.place(.plaza))
        addBeachOarRest(to: root, at: WorldCoords3D.place(.beach))
        addGarySaddleSoapBrush(to: root, at: WorldCoords3D.place(.garyTack))
        addBarnDutchTopLatch(to: root, at: WorldCoords3D.place(.barn))
        addWashBucketStack(to: root, at: WorldCoords3D.place(.washRack))
        addJumpGroundFlag(to: root, at: WorldCoords3D.place(.jumpCourse))
        addRaceRailReflector(to: root, at: WorldCoords3D.place(.raceTrack))
        addDressageLetterStake(to: root, at: WorldCoords3D.place(.dressageArena))
        addPastureHitchCleat(to: root, at: WorldCoords3D.place(.pasture))
        addWildMeadowFernClump(to: root, at: WorldCoords3D.place(.wildMeadow))
        addFrankWheelbarrow(to: root, at: WorldCoords3D.place(.frankGarden))
        addRosaStallBroom(to: root, at: WorldCoords3D.place(.rosaHorses))
        addJuanBreedingGateHook(to: root, at: WorldCoords3D.place(.juanBreeding))
        addMarkWrenchHook(to: root, at: WorldCoords3D.place(.markEquipment))
        addOliviaHoseNozzle(to: root, at: WorldCoords3D.place(.washRack))
        addTownClockNumeral(to: root, at: WorldCoords3D.place(.town))
        addWellBucketBail(to: root, at: WorldCoords3D.place(.well))
        addMaryTreatWeight(to: root, at: WorldCoords3D.place(.maryTreats))
        addBarrelArenaConeNest(to: root, at: WorldCoords3D.place(.barrelArena))
        addGardenPlotEdgeStone(to: root, at: WorldCoords3D.place(.gardenPlots))
        addLawnHoseReelStand(to: root, at: WorldCoords3D.place(.lawn))
        addOrchardPropCrateStack(to: root, at: WorldCoords3D.place(.orchard))
        addHousePorchSwingChain(to: root, at: WorldCoords3D.place(.house))
        addPlazaCobbleInset(to: root, at: WorldCoords3D.place(.plaza))
        addRayBoutiqueDrawerKnob(to: root, at: WorldCoords3D.place(.rayBoutique))
        addBeachDriftLog(to: root, at: WorldCoords3D.place(.beach))
        addGaryBlanketClip(to: root, at: WorldCoords3D.place(.garyTack))
        addBarnDutchBottomLatch(to: root, at: WorldCoords3D.place(.barn))
        addDressageWarmupRail(to: root, at: WorldCoords3D.place(.dressageArena))
        addForestCampfireRing(to: root, at: WorldCoords3D.place(.forest))
        addPastureWaterTroughLip(to: root, at: WorldCoords3D.place(.pasture))
        addAbbyLetterShadowBoard(to: root, at: WorldCoords3D.place(.dressageArena))
        addWashRackSpongeHook(to: root, at: WorldCoords3D.place(.washRack))
        addRaceStartChime(to: root, at: WorldCoords3D.place(.raceTrack))
        addJumpWingBraceBolt(to: root, at: WorldCoords3D.place(.jumpCourse))
        addFrankSeedSack(to: root, at: WorldCoords3D.place(.frankGarden))
        addRosaHayNetRing(to: root, at: WorldCoords3D.place(.rosaHorses))
        addJuanStallWaterBowl(to: root, at: WorldCoords3D.place(.juanBreeding))
        addOliviaSoapShelf(to: root, at: WorldCoords3D.place(.washRack))
        addMarkScubaMaskShelf(to: root, at: WorldCoords3D.place(.markEquipment))
        addBarrelPracticeCone(to: root, at: WorldCoords3D.place(.barrelArena))
        addMaryRibbonTin(to: root, at: WorldCoords3D.place(.maryTreats))
        addTownPlanterBracket(to: root, at: WorldCoords3D.place(.town))
        addWellStoneCoping(to: root, at: WorldCoords3D.place(.well))
        addHouseDoormatBrush(to: root, at: WorldCoords3D.place(.house))
        addLawnBirdFeederPole(to: root, at: WorldCoords3D.place(.lawn))
        addOrchardPropBeeBrick(to: root, at: WorldCoords3D.place(.orchard))
        addRayScarfHookExtra(to: root, at: WorldCoords3D.place(.rayBoutique))
        addPlazaBenchBack(to: root, at: WorldCoords3D.place(.plaza))
        addBeachTideLine(to: root, at: WorldCoords3D.place(.beach))
        addGaryOilBottle(to: root, at: WorldCoords3D.place(.garyTack))
        addBarnPitchforkTines(to: root, at: WorldCoords3D.place(.barn))
        addDressageMirrorBrace(to: root, at: WorldCoords3D.place(.dressageArena))
        addForestLanternGlass(to: root, at: WorldCoords3D.place(.forest))
        addPastureFenceWire(to: root, at: WorldCoords3D.place(.pasture))
        addJumpNumberStake(to: root, at: WorldCoords3D.place(.jumpCourse))
        addRaceWinnerRosette(to: root, at: WorldCoords3D.place(.raceTrack))
        addWildMeadowQueenAnne(to: root, at: WorldCoords3D.place(.wildMeadow))
        addWashRackDrainTrap(to: root, at: WorldCoords3D.place(.washRack))
        addHouseChimneyFlue(to: root, at: WorldCoords3D.place(.house))
        addGardenPlotTrellis(to: root, at: WorldCoords3D.place(.gardenPlots))
        addBarrelRailCap(to: root, at: WorldCoords3D.place(.barrelArena))
        addFrankCompostFork(to: root, at: WorldCoords3D.place(.frankGarden))
        addRosaBridleNameTag(to: root, at: WorldCoords3D.place(.rosaHorses))
        addMaryTreatScoopExtra(to: root, at: WorldCoords3D.place(.maryTreats))
        addJuanGateSpring(to: root, at: WorldCoords3D.place(.juanBreeding))
        addMarkToolOilCan(to: root, at: WorldCoords3D.place(.markEquipment))
        addOliviaWashMitt(to: root, at: WorldCoords3D.place(.washRack))
        addTownNoticeBoardRail(to: root, at: WorldCoords3D.place(.town))
        addWellRopePulley(to: root, at: WorldCoords3D.place(.well))
        addDressageWarmupBlock(to: root, at: WorldCoords3D.place(.dressageArena))
        addGaryCurryComb(to: root, at: WorldCoords3D.place(.garyTack))
        addBarnDutchHingeLeaf(to: root, at: WorldCoords3D.place(.barn))
        addOrchardPropAppleBasket(to: root, at: WorldCoords3D.place(.orchard))
        addRayHatStandBase(to: root, at: WorldCoords3D.place(.rayBoutique))
        addPlazaFountainSpout(to: root, at: WorldCoords3D.place(.plaza))
        addLawnSprinklerArc(to: root, at: WorldCoords3D.place(.lawn))
        addBeachSandComb(to: root, at: WorldCoords3D.place(.beach))
        addJumpWingSandbagStrap(to: root, at: WorldCoords3D.place(.jumpCourse))
        addRaceRailSpacer(to: root, at: WorldCoords3D.place(.raceTrack))
        addPastureShadeClothTie(to: root, at: WorldCoords3D.place(.pasture))
        addForestTrailLogSeat(to: root, at: WorldCoords3D.place(.forest))
        addAbbyLetterStakeFoot(to: root, at: WorldCoords3D.place(.dressageArena))
        addHousePorchLight(to: root, at: WorldCoords3D.place(.house))
        addWashRackBrushRack(to: root, at: WorldCoords3D.place(.washRack))
        addBarrelStartLine(to: root, at: WorldCoords3D.place(.barrelArena))
        addWildMeadowCloverPatch(to: root, at: WorldCoords3D.place(.wildMeadow))
        addGarySaddleRackPin(to: root, at: WorldCoords3D.place(.garyTack))
        addDressageCenterMarker(to: root, at: WorldCoords3D.place(.dressageArena))
        addTownClockFaceRim(to: root, at: WorldCoords3D.place(.town))
        addFrankSeedTrayLid(to: root, at: WorldCoords3D.place(.frankGarden))
        addRosaStallLatch(to: root, at: WorldCoords3D.place(.rosaHorses))
        addMaryJarLid(to: root, at: WorldCoords3D.place(.maryTreats))
        addJuanFeedBucket(to: root, at: WorldCoords3D.place(.juanBreeding))
        addMarkScubaHoseCoil(to: root, at: WorldCoords3D.place(.markEquipment))
        addOliviaTowelHook(to: root, at: WorldCoords3D.place(.washRack))
        addJumpGroundPoleCup(to: root, at: WorldCoords3D.place(.jumpCourse))
        addRacePaddockPostCap(to: root, at: WorldCoords3D.place(.raceTrack))
        addPastureSaltHolder(to: root, at: WorldCoords3D.place(.pasture))
        addBeachShellScatter(to: root, at: WorldCoords3D.place(.beach))
        addHouseWindowLatchBar(to: root, at: WorldCoords3D.place(.house))
        addGardenPlotHoseGuide(to: root, at: WorldCoords3D.place(.gardenPlots))
        addLawnCroquetMallet(to: root, at: WorldCoords3D.place(.lawn))
        addOrchardPropLadderFoot(to: root, at: WorldCoords3D.place(.orchard))
        addPlazaLampPostBase(to: root, at: WorldCoords3D.place(.plaza))
        addForestFernBed(to: root, at: WorldCoords3D.place(.forest))
        addBarnDutchBoltCatch(to: root, at: WorldCoords3D.place(.barn))
        addGaryPadClipExtra(to: root, at: WorldCoords3D.place(.garyTack))
        addDressageRailBrace(to: root, at: WorldCoords3D.place(.dressageArena))
        addWashSoapDishExtra(to: root, at: WorldCoords3D.place(.washRack))
        addBarrelConeStack(to: root, at: WorldCoords3D.place(.barrelArena))
        addRayDrawerPull(to: root, at: WorldCoords3D.place(.rayBoutique))
        addWellBucketSpout(to: root, at: WorldCoords3D.place(.well))
        addTownBenchFoot(to: root, at: WorldCoords3D.place(.town))
        addJumpWingFlagHolder(to: root, at: WorldCoords3D.place(.jumpCourse))
        addRaceFinishPostCap(to: root, at: WorldCoords3D.place(.raceTrack))
        addPastureHitchRope(to: root, at: WorldCoords3D.place(.pasture))
        addFrankHoeBlade(to: root, at: WorldCoords3D.place(.frankGarden))
        addRosaGrainLidRing(to: root, at: WorldCoords3D.place(.rosaHorses))
        addMaryCandyScoopRest(to: root, at: WorldCoords3D.place(.maryTreats))
        addJuanGateStop(to: root, at: WorldCoords3D.place(.juanBreeding))
        addMarkScubaGauge(to: root, at: WorldCoords3D.place(.markEquipment))
        addOliviaSpongeClip(to: root, at: WorldCoords3D.place(.washRack))
        addHouseStoopBootScraper(to: root, at: WorldCoords3D.place(.house))
        addLawnHoseBibGuard(to: root, at: WorldCoords3D.place(.lawn))
        addOrchardPropCrateLabel(to: root, at: WorldCoords3D.place(.orchard))
        addBeachTideStaffRing(to: root, at: WorldCoords3D.place(.beach))
        addPlazaCobbleCenter(to: root, at: WorldCoords3D.place(.plaza))
        addWildMeadowThistleExtra(to: root, at: WorldCoords3D.place(.wildMeadow))
        addAbbyLetterClipExtra(to: root, at: WorldCoords3D.place(.dressageArena))
        addPond(to: root, at: WorldCoords3D.place(.well) + SCNVector3(3.2, 0, -1.8))
        addWell(to: root, at: WorldCoords3D.place(.well))
        addArena(to: root, at: WorldCoords3D.place(.jumpArena), color: RanchPalette.dirt)
        addJumpCourse(to: root, at: WorldCoords3D.place(.jumpArena))
        addArena(to: root, at: WorldCoords3D.place(.dressageArena), color: RanchPalette.sand)
        addDressageLetters(to: root, at: WorldCoords3D.place(.dressageArena))
        addArena(to: root, at: WorldCoords3D.place(.barrelArena), color: RanchPalette.ochre)
        addBarrelPattern(to: root, at: WorldCoords3D.place(.barrelArena))
        addArena(to: root, at: WorldCoords3D.place(.raceTrack), color: RanchPalette.dirt, wide: true)
        addRaceGates(to: root, at: WorldCoords3D.place(.raceTrack))
        addTownShops(to: root)
        addWashRack(to: root, at: WorldCoords3D.place(.washRack))
        addGardenPlots(to: root, at: WorldCoords3D.place(.gardenPlots))
        addOrchardFruit(to: root, at: WorldCoords3D.place(.orchard))
        addLushVegetation(to: root)
        addHubMarkers(to: root)

        return root
    }

    static func refreshLawn(in root: SCNNode?, lawnHeight: Double) {
        guard let lawn = root?.childNode(withName: "lawnPatch", recursively: true) else { return }
        lawn.geometry?.firstMaterial = Materials3D.grass()
        lawn.opacity = lawnHeight > 0.45 ? 1 : 0.85
    }

    static func refreshDebris(in root: SCNNode?, weathered: Double) {
        guard let debris = root?.childNode(withName: "debrisGroup", recursively: true) else { return }
        debris.isHidden = weathered < 0.2
        debris.opacity = CGFloat(min(1, weathered))
    }

    // MARK: - Lighting (Horse Tales soft sun)

    private static func addLighting(to scene: SCNScene) {
        let sun = SCNNode()
        sun.name = "sunKey"
        sun.light = SCNLight()
        sun.light?.type = .directional
        // world-map-render afternoon — warm key, soft long shadows (HT soft sun)
        sun.light?.color = UIColor(red: 1.0, green: 0.92, blue: 0.76, alpha: 1)
        sun.light?.intensity = 620
        sun.light?.castsShadow = true
        sun.light?.shadowMode = .deferred
        sun.light?.shadowSampleCount = 32
        sun.light?.shadowMapSize = CGSize(width: 4096, height: 4096)
        sun.light?.shadowColor = UIColor(red: 0.18, green: 0.26, blue: 0.34, alpha: 0.22)
        sun.light?.shadowRadius = 22
        sun.light?.orthographicScale = 72
        sun.eulerAngles = SCNVector3(-0.68, 0.52, 0.05)
        scene.rootNode.addChildNode(sun)

        let fill = SCNNode()
        fill.light = SCNLight()
        fill.light?.type = .ambient
        fill.light?.color = UIColor(red: 0.84, green: 0.90, blue: 0.95, alpha: 1)
        fill.light?.intensity = 520
        scene.rootNode.addChildNode(fill)

        let bounce = SCNNode()
        bounce.light = SCNLight()
        bounce.light?.type = .omni
        bounce.light?.color = UIColor(red: 1.0, green: 0.90, blue: 0.72, alpha: 1)
        bounce.light?.intensity = 480
        bounce.light?.attenuationStartDistance = 8
        bounce.light?.attenuationEndDistance = 90
        bounce.position = SCNVector3(4, 16, 10)
        scene.rootNode.addChildNode(bounce)

        let hemi = SCNNode()
        hemi.light = SCNLight()
        hemi.light?.type = .directional
        hemi.light?.color = UIColor(red: 0.55, green: 0.76, blue: 0.48, alpha: 1)
        hemi.light?.intensity = 380
        hemi.eulerAngles = SCNVector3(0.48, -0.32, 0)
        scene.rootNode.addChildNode(hemi)

        let rim = SCNNode()
        rim.light = SCNLight()
        rim.light?.type = .directional
        rim.light?.color = UIColor(red: 0.80, green: 0.90, blue: 1.0, alpha: 1)
        rim.light?.intensity = 300
        rim.eulerAngles = SCNVector3(0.28, -2.35, 0)
        scene.rootNode.addChildNode(rim)
    }

    private static func addSkyDome(to root: SCNNode) {
        let dome = SCNNode(geometry: SCNSphere(radius: 160))
        let mat = SCNMaterial()
        mat.diffuse.contents = TextureFactory3D.sky
        mat.lightingModel = .constant
        mat.isDoubleSided = true
        mat.cullMode = .front
        dome.geometry?.firstMaterial = mat
        dome.position = SCNVector3(0, 0, 0)
        root.addChildNode(dome)
    }

    // MARK: - Terrain

    private static func addTerrain(to root: SCNNode, weathered: Double, lawnHeight: Double) {
        let ground = SCNNode(geometry: SCNFloor())
        // Keep grass albedo map (do not replace diffuse with flat color) + soft ochre multiply
        let groundMat = Materials3D.grass()
        groundMat.diffuse.contentsTransform = SCNMatrix4MakeScale(52, 52, 1)
        groundMat.multiply.contents = UIColor(red: 0.88, green: 0.94, blue: 0.72, alpha: 1)
        ground.geometry?.firstMaterial = groundMat
        if let floor = ground.geometry as? SCNFloor {
            floor.reflectivity = 0.01
        }
        root.addChildNode(ground)

        // Soft rolling mounds — multi-tint hills
        let hills: [(Float, Float, Float, UIColor)] = [
            (-22, 14, 7.5, RanchPalette.sage), (26, -10, 6.2, RanchPalette.meadow),
            (38, 20, 8.0, RanchPalette.sageDeep), (-34, -18, 6.8, RanchPalette.sage),
            (12, 28, 5.5, RanchPalette.ochre), (-40, 8, 7.0, RanchPalette.sageDeep),
            (48, -22, 6.0, RanchPalette.meadow), (-8, 32, 9.0, RanchPalette.sage),
            (18, -28, 7.2, RanchPalette.sageDeep)
        ]
        for (x, z, s, tint) in hills {
            let hill = SCNNode(geometry: SCNSphere(radius: CGFloat(s)))
            let hm = Materials3D.grass()
            hm.multiply.contents = tint
            hill.geometry?.firstMaterial = hm
            hill.scale = SCNVector3(1.8, 0.26, 1.5)
            hill.position = SCNVector3(x, -s * 0.18, z)
            root.addChildNode(hill)
        }

        let lawn = SCNNode(geometry: SCNPlane(width: 12, height: 10))
        lawn.name = "lawnPatch"
        lawn.geometry?.firstMaterial = Materials3D.grass()
        lawn.eulerAngles.x = -.pi / 2
        lawn.position = WorldCoords3D.place(.lawn) + SCNVector3(0, 0.03, 0)
        root.addChildNode(lawn)

        // Soft-edge dirt paths — irregular feathered stamps (HARD BAN: cuboid strip / hard circles)
        let house = WorldCoords3D.place(.house)
        let barn = WorldCoords3D.place(.barn)
        let pasture = WorldCoords3D.place(.pasture)
        let stampImg = TextureFactory3D.dirtStamp
        func addDirtTrail(from a: SCNVector3, to b: SCNVector3, count: Int) {
            for i in 0..<count {
                let t = Float(i) / Float(max(1, count - 1))
                let px = a.x + (b.x - a.x) * t
                let pz = a.z + (b.z - a.z) * t
                let yaw = atan2(b.x - a.x, b.z - a.z)
                let stampMat = SCNMaterial()
                stampMat.lightingModel = .constant
                stampMat.diffuse.contents = stampImg
                stampMat.transparent.contents = stampImg
                stampMat.transparencyMode = .aOne
                stampMat.writesToDepthBuffer = false
                stampMat.transparency = CGFloat(0.14 + Double(i % 4) * 0.05)
                let stamp = SCNNode(geometry: SCNPlane(
                    width: CGFloat(1.45 + Float(i % 4) * 0.22),
                    height: CGFloat(2.1 + Float(i % 3) * 0.28)
                ))
                stamp.geometry?.firstMaterial = stampMat
                stamp.eulerAngles.x = -.pi / 2
                stamp.eulerAngles.y = yaw + Float.random(in: -0.28...0.28)
                stamp.position = SCNVector3(px + Float.random(in: -0.32...0.32), 0.014, pz + Float.random(in: -0.28...0.28))
                root.addChildNode(stamp)
                if i % 2 == 0 {
                    let side: Float = i % 4 == 0 ? 1.05 : -1.05
                    let softMat = SCNMaterial()
                    softMat.lightingModel = .constant
                    softMat.diffuse.contents = stampImg
                    softMat.transparent.contents = stampImg
                    softMat.transparencyMode = .aOne
                    softMat.writesToDepthBuffer = false
                    softMat.transparency = 0.55
                    let soft = SCNNode(geometry: SCNPlane(width: 1.15, height: 1.45))
                    soft.geometry?.firstMaterial = softMat
                    soft.eulerAngles.x = -.pi / 2
                    soft.position = SCNVector3(px + side, 0.012, pz)
                    root.addChildNode(soft)
                }
            }
        }
        addDirtTrail(from: house, to: barn, count: 56)
        addDirtTrail(from: barn, to: pasture, count: 40)
        addDirtTrail(from: house, to: WorldCoords3D.place(.lawn), count: 24)

        let debris = SCNNode()
        debris.name = "debrisGroup"
        for i in 0..<10 {
            let board = SCNNode(geometry: SCNBox(width: 0.9, height: 0.07, length: 0.16, chamferRadius: 0.02))
            board.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            board.position = barn + SCNVector3(Float(i % 5) * 1.1 - 2.2, 0.05, Float(i / 5) * 1.3 + 4)
            board.eulerAngles.y = Float(i) * 0.35
            debris.addChildNode(board)
        }
        debris.opacity = CGFloat(min(1, weathered))
        debris.isHidden = weathered < 0.2
        root.addChildNode(debris)

        // Soft alpha grass clumps — never meadow_clump meshes / prism blades / voxel lawn
        for i in 0..<3200 {
            let ang = Float(i) * 0.239
            let rad = 0.18 + Float(i % 72) * 0.20
            addGrassTuft(
                to: root,
                at: SCNVector3(pasture.x + cos(ang) * rad, 0, pasture.z + sin(ang) * rad),
                scale: 0.55 + Float(i % 9) * 0.08
            )
        }
        for i in 0..<1400 {
            let p = WorldCoords3D.place(.lawn)
            let ox = Float((i * 7) % 41) * 0.28 - 5.6
            let oz = Float((i * 5) % 37) * 0.28 - 4.8
            addGrassTuft(to: root, at: SCNVector3(p.x + ox, 0, p.z + oz), scale: 0.5 + Float(i % 6) * 0.07)
        }
        let wild = WorldCoords3D.place(.wildMeadow)
        for i in 0..<600 {
            let ang = Float(i) * 0.41
            let rad = 0.3 + Float(i % 40) * 0.28
            addGrassTuft(
                to: root,
                at: SCNVector3(wild.x + cos(ang) * rad, 0, wild.z + sin(ang) * rad),
                scale: 0.6 + Float(i % 7) * 0.09
            )
        }
        for i in 0..<420 {
            let t = Float(i) / 419
            let px = house.x + (barn.x - house.x) * t
            let pz = house.z + (barn.z - house.z) * t
            let side: Float = i % 2 == 0 ? 1.15 : -1.15
            let jitter = Float((i * 13) % 7) * 0.08 - 0.24
            addGrassTuft(to: root, at: SCNVector3(px + side + jitter, 0, pz + jitter * 0.5), scale: 0.6 + Float(i % 5) * 0.06)
        }

        // Soft flower / clover dots — meadow mottling, not empty green void
        for i in 0..<360 {
            let p = WorldCoords3D.place(.pasture)
            let ang = Float(i) * 0.51
            let rad = 0.5 + Float(i % 40) * 0.22
            let pick = i % 3
            let col: UIColor =
                pick == 0 ? UIColor(red: 1, green: 0.96, blue: 0.8, alpha: 0.75) :
                pick == 1 ? UIColor(red: 1, green: 0.88, blue: 0.55, alpha: 0.7) :
                UIColor(red: 1, green: 0.82, blue: 0.86, alpha: 0.65)
            let mat = SCNMaterial()
            mat.lightingModel = .constant
            mat.diffuse.contents = col
            mat.writesToDepthBuffer = false
            let dot = SCNNode(geometry: SCNPlane(width: CGFloat.random(in: 0.04...0.09), height: CGFloat.random(in: 0.04...0.09)))
            dot.geometry?.firstMaterial = mat
            dot.eulerAngles.x = -.pi / 2
            dot.position = SCNVector3(p.x + cos(ang) * rad, 0.025, p.z + sin(ang) * rad)
            root.addChildNode(dot)
        }

        addCloudCards(to: root)
    }

    /// Photo turf carpet + authored meadow_clump volume (HARD BAN: flat untextured egg mounds as primary turf).
    private static func addGrassTuft(to root: SCNNode, at p: SCNVector3, scale: Float) {
        // Every ~4th tuft is an authored meadow_clump mesh for HT volume
        if Int.random(in: 0...3) == 0, clumpPrototype != nil {
            addMeadowClump(to: root, at: p, scale: scale * 0.95)
            return
        }
        let tuft = SCNNode()
        tuft.position = p
        let tints = [RanchPalette.meadow, RanchPalette.sage, RanchPalette.sageDeep, RanchPalette.ochre]
        // Photo turf stamp (Models/turf grass_color) — not paint-only
        let turfMat = Materials3D.grass()
        turfMat.multiply.contents = tints[Int.random(in: 0..<tints.count)]
        // SCNMatrix4MakeScale takes Float (not CGFloat) — CI fail on 2af6795
        let tile = Float(2.5 + Float.random(in: 0...2))
        turfMat.diffuse.contentsTransform = SCNMatrix4MakeScale(tile, tile, 1)
        let w = CGFloat((0.85 + Float.random(in: 0...0.55)) * scale)
        let h = CGFloat((0.7 + Float.random(in: 0...0.45)) * scale)
        let carpet = SCNNode(geometry: SCNPlane(width: w, height: h))
        carpet.geometry?.firstMaterial = turfMat
        carpet.eulerAngles.x = -.pi / 2
        carpet.eulerAngles.y = Float.random(in: 0...(2 * Float.pi))
        carpet.position = SCNVector3(0, 0.018, 0)
        tuft.addChildNode(carpet)
        // Soft alpha clump overlay for blade silhouette
        let clumpImg = TextureFactory3D.grassClump
        let alphaMat = SCNMaterial()
        alphaMat.lightingModel = .constant
        alphaMat.diffuse.contents = clumpImg
        alphaMat.transparent.contents = clumpImg
        alphaMat.transparencyMode = .aOne
        alphaMat.isDoubleSided = true
        alphaMat.writesToDepthBuffer = false
        alphaMat.multiply.contents = tints[Int.random(in: 0..<tints.count)]
        let overlay = SCNNode(geometry: SCNPlane(width: w * 0.95, height: h * 0.95))
        overlay.geometry?.firstMaterial = alphaMat
        overlay.eulerAngles.x = -.pi / 2
        overlay.eulerAngles.y = Float.random(in: 0...(2 * Float.pi))
        overlay.position = SCNVector3(0, 0.022, 0)
        tuft.addChildNode(overlay)
        // Vertical photo blades — HT meadow height (not flat stamps only)
        let bladeMat = Materials3D.foliage(tints[Int.random(in: 0..<tints.count)])
        bladeMat.isDoubleSided = true
        let bladeN = 3 + Int.random(in: 0...2)
        for b in 0..<bladeN {
            let blade = GeometryKit3D.taperedBlade(
                width: CGFloat((0.04 + Float(b) * 0.012) * scale),
                height: CGFloat((0.22 + Float(b % 3) * 0.08) * scale),
                material: bladeMat,
                curve: 0.1 + Float(b) * 0.03
            )
            blade.position = SCNVector3(
                Float.random(in: -0.12...0.12) * scale,
                0.02,
                Float.random(in: -0.12...0.12) * scale
            )
            blade.eulerAngles.y = Float.random(in: 0...(2 * Float.pi))
            blade.castsShadow = false
            tuft.addChildNode(blade)
        }
        root.addChildNode(tuft)
    }

    /// Soft volumetric cloud puffs (authored mesh) — not a single white slab.
    private static func addCloudCards(to root: SCNNode) {
        // Multi-cloud volumes — separated lobes, not one white smear
        let specs: [(Float, Float, Float, Float)] = [
            (8, 14, 6, 1.6), (14, 15.5, -1, 1.9), (22, 13, 10, 1.5),
            (-6, 15, 12, 1.7), (4, 17, -8, 1.8), (28, 14, 4, 1.4),
            (12, 12.5, 8, 1.3), (20, 15, 4, 1.7), (-12, 16, 2, 1.5),
            (32, 13.5, -6, 1.6), (0, 14.5, 14, 1.4), (18, 16.5, 12, 1.5),
            (-20, 15, -10, 1.6), (36, 16, 8, 1.45), (-28, 14.5, 6, 1.55)
        ]
        for (x, y, z, s) in specs {
            if let puff = BundledModel3D.node(named: "cloud_puff") {
                puff.position = SCNVector3(x, y, z)
                puff.scale = SCNVector3(s * 1.35, s * 0.48, s * 1.1)
                puff.enumerateChildNodes { n, _ in
                    guard let mat = n.geometry?.firstMaterial else { return }
                    mat.transparency = 0.34
                    mat.writesToDepthBuffer = false
                    mat.lightingModel = .constant
                    mat.diffuse.contents = UIColor(red: 0.98, green: 0.97, blue: 0.95, alpha: 0.8)
                }
                root.addChildNode(puff)
            } else {
                let cloudMat = SCNMaterial()
                cloudMat.diffuse.contents = UIColor(white: 1.0, alpha: 0.92)
                cloudMat.lightingModel = .constant
                cloudMat.transparency = 0.2
                cloudMat.writesToDepthBuffer = false
                cloudMat.isDoubleSided = true
                let card = SCNNode(geometry: SCNPlane(width: CGFloat(s * 5), height: CGFloat(s * 2)))
                card.geometry?.firstMaterial = cloudMat
                card.position = SCNVector3(x, y, z)
                root.addChildNode(card)
            }
        }
    }

    /// Leaf-card shrub — never a sphere bush.
    private static func addShrub(to root: SCNNode, at p: SCNVector3, scale: Float) {
        // Prefer authored meadow_clump (Models/) over leaf-card bushes
        if clumpPrototype != nil {
            addMeadowClump(to: root, at: p, scale: scale * 1.15)
            return
        }
        let shrub = SCNNode()
        shrub.position = p
        let wood = Materials3D.wood(RanchPalette.bark)
        for s in 0..<4 {
            let stem = SCNNode(geometry: SCNCylinder(radius: CGFloat(0.02 * scale), height: CGFloat(0.42 * scale)))
            stem.geometry?.firstMaterial = wood
            stem.position = SCNVector3(Float(s % 2) * 0.1 * scale, 0.2 * scale, Float(s / 2) * 0.1 * scale)
            shrub.addChildNode(stem)
        }
        let leaf = SCNNode(geometry: SCNSphere(radius: CGFloat(0.35 * scale)))
        leaf.geometry?.firstMaterial = Materials3D.foliage(RanchPalette.sage)
        leaf.scale = SCNVector3(1.3, 0.7, 1.2)
        leaf.position = SCNVector3(0, 0.45 * scale, 0)
        shrub.addChildNode(leaf)
        root.addChildNode(shrub)
    }


    private static func addDistantHills(to root: SCNNode) {
        // Soft ridge line toward world-map-render emerald valley
        let ridges: [(Float, Float, Float, UIColor)] = [
            (-70, 40, 22, RanchPalette.sageDeep), (80, 55, 28, RanchPalette.sage),
            (-55, -60, 20, RanchPalette.sageDeep), (90, -40, 24, RanchPalette.sage),
            (-95, 10, 26, RanchPalette.sage), (65, -70, 21, RanchPalette.sageDeep),
            (110, 20, 30, RanchPalette.sage), (-40, 85, 18, RanchPalette.meadow),
            (30, 95, 25, RanchPalette.sageDeep), (-100, -35, 23, RanchPalette.sage)
        ]
        for (x, z, s, tint) in ridges {
            let hill = SCNNode(geometry: SCNSphere(radius: CGFloat(s)))
            let mat = Materials3D.foliage(tint)
            mat.transparency = 0.08
            hill.geometry?.firstMaterial = mat
            hill.scale = SCNVector3(2.4, 0.32, 1.7)
            hill.position = SCNVector3(x, -s * 0.14, z)
            root.addChildNode(hill)
        }
    }

    /// Stone well + bucket — HT homestead prop (not empty hub disc)
    private static func addWell(to root: SCNNode, at p: SCNVector3) {
        let stone = Materials3D.matte(RanchPalette.stone, roughness: 0.92)
        let curb = SCNNode(geometry: SCNCylinder(radius: 0.85, height: 0.55))
        curb.geometry?.firstMaterial = stone
        curb.position = p + SCNVector3(0, 0.28, 0)
        curb.castsShadow = true
        root.addChildNode(curb)
        let water = SCNNode(geometry: SCNCylinder(radius: 0.62, height: 0.08))
        water.geometry?.firstMaterial = Materials3D.water()
        water.position = p + SCNVector3(0, 0.42, 0)
        root.addChildNode(water)
        for xSign: Float in [-1, 1] {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.07, height: 1.6))
            post.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            post.position = p + SCNVector3(xSign * 0.7, 1.1, 0)
            root.addChildNode(post)
        }
        let beam = SCNNode(geometry: SCNCylinder(radius: 0.06, height: 1.6))
        beam.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        beam.eulerAngles.z = Float.pi / 2
        beam.position = p + SCNVector3(0, 1.85, 0)
        root.addChildNode(beam)
        let roof = SCNNode(geometry: SCNBox(width: 1.9, height: 0.12, length: 1.4, chamferRadius: 0.02))
        roof.geometry?.firstMaterial = Materials3D.shingles()
        roof.position = p + SCNVector3(0, 2.05, 0)
        roof.eulerAngles.x = -0.12
        root.addChildNode(roof)
        let bucket = SCNNode(geometry: SCNCylinder(radius: 0.18, height: 0.28))
        bucket.geometry?.firstMaterial = Materials3D.wood(RanchPalette.ochre)
        bucket.position = p + SCNVector3(0.15, 0.95, 0.35)
        root.addChildNode(bucket)
        // Soft rope hang from well beam (HT prop detail)
        let rope = SCNNode(geometry: SCNCylinder(radius: 0.018, height: 0.7))
        rope.geometry?.firstMaterial = Materials3D.satin(RanchPalette.bark, roughness: 0.85)
        rope.position = p + SCNVector3(0.15, 1.45, 0.35)
        root.addChildNode(rope)
    }

    // MARK: - Barn with interior

    private static func addBarnWithInterior(to root: SCNNode, at p: SCNVector3, weathered: Double) {
        let barn = SCNNode()
        barn.name = "barn"
        barn.position = p

        let siding = Materials3D.barnSiding()
        let trim = Materials3D.wood(RanchPalette.cream)
        let aisleMat = Materials3D.dirt()
        let woodTint = Materials3D.wood(RanchPalette.woodLight)
        let W: Float = 11, D: Float = 16, H: Float = 4.6

        // Coherent grounded shell — walls meet pitched roof (no floating Kenney wedges)
        let wallN = SCNNode(geometry: SCNBox(width: CGFloat(W), height: CGFloat(H), length: 0.32, chamferRadius: 0.06))
        wallN.geometry?.firstMaterial = siding
        wallN.position = SCNVector3(0, H / 2, -D / 2)
        barn.addChildNode(wallN)
        let wallE = SCNNode(geometry: SCNBox(width: 0.32, height: CGFloat(H), length: CGFloat(D), chamferRadius: 0.06))
        wallE.geometry?.firstMaterial = siding
        wallE.position = SCNVector3(W / 2, H / 2, 0)
        barn.addChildNode(wallE)
        let wallW = wallE.clone()
        wallW.position.x = -W / 2
        barn.addChildNode(wallW)

        // Round corner posts (HT timber, not sharp cuboid studs)
        for (x, z) in [(-W / 2, -D / 2), (W / 2, -D / 2), (-W / 2, D / 2), (W / 2, D / 2)] as [(Float, Float)] {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.16, height: CGFloat(H + 0.2)))
            post.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            post.position = SCNVector3(x, H / 2, z)
            post.castsShadow = true
            barn.addChildNode(post)
        }

        // Plank bands ON the walls (grounded detail, not mid-air floaters)
        for row in 0..<5 {
            let y = 0.55 + Float(row) * 0.85
            let bandN = SCNNode(geometry: SCNBox(width: CGFloat(W - 0.4), height: 0.18, length: 0.12, chamferRadius: 0.03))
            bandN.geometry?.firstMaterial = woodTint
            bandN.position = SCNVector3(0, y, -D / 2 + 0.2)
            barn.addChildNode(bandN)
            for x in [-W / 2 + 0.2, W / 2 - 0.2] as [Float] {
                let band = SCNNode(geometry: SCNBox(width: 0.12, height: 0.18, length: CGFloat(D - 0.4), chamferRadius: 0.03))
                band.geometry?.firstMaterial = woodTint
                band.position = SCNVector3(x, y, 0)
                barn.addChildNode(band)
            }
        }

        // Packed-earth aisle (not polished wood slab)
        let floor = SCNNode(geometry: SCNBox(width: CGFloat(W - 0.4), height: 0.16, length: CGFloat(D - 0.4), chamferRadius: 0.04))
        floor.geometry?.firstMaterial = aisleMat
        floor.position = SCNVector3(0, 0.06, 0)
        barn.addChildNode(floor)

        // Pitched roof resting on wall tops
        let roofY = H + 0.05
        let roofL = SCNNode(geometry: SCNBox(width: 6.4, height: 0.28, length: CGFloat(D + 0.8), chamferRadius: 0.03))
        roofL.geometry?.firstMaterial = Materials3D.shingles()
        roofL.position = SCNVector3(-2.55, roofY + 0.55, 0)
        roofL.eulerAngles.z = 0.34
        barn.addChildNode(roofL)
        let roofR = roofL.clone()
        roofR.position.x = 2.55
        roofR.eulerAngles.z = -0.34
        barn.addChildNode(roofR)
        let ridge = SCNNode(geometry: SCNBox(width: 0.35, height: 0.25, length: CGFloat(D + 0.9), chamferRadius: 0.04))
        ridge.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        ridge.position = SCNVector3(0, roofY + 1.15, 0)
        barn.addChildNode(ridge)
        // Gable fills
        for z in [-D / 2, D / 2] as [Float] {
            let gable = SCNNode(geometry: SCNBox(width: CGFloat(W - 0.2), height: 1.6, length: 0.28, chamferRadius: 0.03))
            gable.geometry?.firstMaterial = siding
            gable.position = SCNVector3(0, H + 0.7, z)
            barn.addChildNode(gable)
        }

        // Cupola on ridge
        let cupola = SCNNode(geometry: SCNBox(width: 1.4, height: 1.1, length: 1.4, chamferRadius: 0.05))
        cupola.geometry?.firstMaterial = trim
        cupola.position = SCNVector3(0, roofY + 1.75, 0)
        barn.addChildNode(cupola)
        let cupRoof = SCNNode(geometry: SCNPyramid(width: 1.8, height: 0.7, length: 1.8))
        cupRoof.geometry?.firstMaterial = Materials3D.shingles()
        cupRoof.position = SCNVector3(0, roofY + 2.55, 0)
        barn.addChildNode(cupRoof)

        // Interior: hinged connected stall gates on posts (HARD BAN: floating rails)
        let gateWood = Materials3D.wood(RanchPalette.woodLight)
        let gateMetal = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.55)
        for i in 0..<5 {
            let stallZ = Float(i) * 2.4 - 4.8
            let part = SCNNode(geometry: SCNBox(width: 3.4, height: 1.55, length: 0.12, chamferRadius: 0.02))
            part.geometry?.firstMaterial = gateWood
            part.position = SCNVector3(-2.9, 0.85, stallZ)
            barn.addChildNode(part)
            let back = SCNNode(geometry: SCNBox(width: 0.12, height: 1.55, length: 2.2, chamferRadius: 0.02))
            back.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            back.position = SCNVector3(-4.55, 0.85, stallZ)
            barn.addChildNode(back)
            // Fixed aisle panel + hinge post + latch post
            let fixed = SCNNode(geometry: SCNBox(width: 0.1, height: 1.5, length: 0.85, chamferRadius: 0.02))
            fixed.geometry?.firstMaterial = gateWood
            fixed.position = SCNVector3(-1.15, 0.78, stallZ - 0.55)
            barn.addChildNode(fixed)
            let hingePost = SCNNode(geometry: SCNCylinder(radius: 0.075, height: 1.7))
            hingePost.geometry?.firstMaterial = gateWood
            hingePost.position = SCNVector3(-1.15, 0.88, stallZ - 0.05)
            barn.addChildNode(hingePost)
            let latchPost = SCNNode(geometry: SCNCylinder(radius: 0.065, height: 1.65))
            latchPost.geometry?.firstMaterial = gateWood
            latchPost.position = SCNVector3(-1.15, 0.85, stallZ + 1.55)
            barn.addChildNode(latchPost)
            // Connected Dutch stall door — planked leaf on hinge post (B11: no floating rails)
            let leaf = SCNNode()
            leaf.name = i % 2 == 0 ? "stallGateOpen" : "stallGateClosed"
            let stileH: Float = 1.58
            let leafSpan: Float = 1.52
            // Frame stiles — flush box members (connected panel, not cylinders)
            let stileNear = SCNNode(geometry: SCNBox(width: 0.1, height: CGFloat(stileH), length: 0.1, chamferRadius: 0.012))
            stileNear.geometry?.firstMaterial = gateWood
            stileNear.position = SCNVector3(0, stileH / 2, 0.05)
            leaf.addChildNode(stileNear)
            let stileFar = SCNNode(geometry: SCNBox(width: 0.1, height: CGFloat(stileH), length: 0.1, chamferRadius: 0.012))
            stileFar.geometry?.firstMaterial = gateWood
            stileFar.position = SCNVector3(0, stileH / 2, leafSpan - 0.05)
            leaf.addChildNode(stileFar)
            // Solid lower kick — full-width planked panel joining both stiles
            let kick = SCNNode(geometry: SCNBox(width: 0.09, height: 0.62, length: CGFloat(leafSpan - 0.08), chamferRadius: 0.015))
            kick.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            kick.position = SCNVector3(0, 0.34, leafSpan / 2)
            leaf.addChildNode(kick)
            // Mid and top rails as BOXES mortised into stiles (connected)
            for (ry, rh) in [(0.78, 0.1), (1.12, 0.09), (1.48, 0.1)] as [(Float, Float)] {
                let rail = SCNNode(geometry: SCNBox(width: 0.08, height: CGFloat(rh), length: CGFloat(leafSpan - 0.12), chamferRadius: 0.01))
                rail.geometry?.firstMaterial = gateWood
                rail.position = SCNVector3(0, ry, leafSpan / 2)
                leaf.addChildNode(rail)
            }
            // Vertical bars in upper half — sit inside rail/stile frame (Dutch grate)
            for b in 0..<5 {
                let bar = SCNNode(geometry: SCNBox(width: 0.045, height: 0.58, length: 0.045, chamferRadius: 0.008))
                bar.geometry?.firstMaterial = gateWood
                bar.position = SCNVector3(0, 1.15, 0.22 + Float(b) * 0.26)
                leaf.addChildNode(bar)
            }
            // Diagonal brace on lower panel — HT barn carpentry read
            let brace = SCNNode(geometry: SCNBox(width: 0.06, height: 0.08, length: 1.15, chamferRadius: 0.01))
            brace.geometry?.firstMaterial = Materials3D.wood(RanchPalette.wood)
            brace.position = SCNVector3(0.02, 0.36, leafSpan / 2)
            brace.eulerAngles.x = 0.55
            leaf.addChildNode(brace)
            // Barrel hinges on hinge stile — physically join leaf to post
            for hy: Float in [0.25, 0.72, 1.28] {
                let hinge = SCNNode(geometry: SCNCylinder(radius: 0.038, height: 0.14))
                hinge.geometry?.firstMaterial = gateMetal
                hinge.eulerAngles.z = .pi / 2
                hinge.position = SCNVector3(-0.09, hy, 0.05)
                leaf.addChildNode(hinge)
                let pin = SCNNode(geometry: SCNCylinder(radius: 0.012, height: 0.16))
                pin.geometry?.firstMaterial = Materials3D.satin(RanchPalette.hudInk, roughness: 0.45, metalness: 0.6)
                pin.eulerAngles.z = .pi / 2
                pin.position = SCNVector3(-0.09, hy, 0.05)
                leaf.addChildNode(pin)
            }
            // Slide latch + catch plate toward latch post
            let latchBar = SCNNode(geometry: SCNBox(width: 0.06, height: 0.05, length: 0.28, chamferRadius: 0.008))
            latchBar.geometry?.firstMaterial = gateMetal
            latchBar.position = SCNVector3(0.08, 0.88, leafSpan - 0.08)
            leaf.addChildNode(latchBar)
            let catch = SCNNode(geometry: SCNBox(width: 0.05, height: 0.12, length: 0.08, chamferRadius: 0.008))
            catch.geometry?.firstMaterial = gateMetal
            catch.position = SCNVector3(0.05, 0.88, leafSpan + 0.02)
            leaf.addChildNode(catch)
            // Pivot at hinge post center — alternate open into aisle / closed flush
            leaf.position = SCNVector3(-1.15, 0, stallZ - 0.05)
            leaf.eulerAngles.y = i % 2 == 0 ? -1.05 : 0
            barn.addChildNode(leaf)
            // Straw bedding — wood underfloor + dense volumetric straw (Horse Tales stall)
            let bed = SCNNode(geometry: SCNBox(width: 3.1, height: 0.06, length: 2.1, chamferRadius: 0.02))
            bed.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            bed.position = SCNVector3(-3.0, 0.1, stallZ)
            barn.addChildNode(bed)
            let hayMat = Materials3D.hay()
            for f in 0..<72 {
                let flake = GeometryKit3D.taperedBlade(
                    width: CGFloat(0.06 + Float(f % 5) * 0.02),
                    height: CGFloat(0.32 + Float(f % 4) * 0.12),
                    material: hayMat,
                    curve: 0.15 + Float(f % 4) * 0.04
                )
                flake.eulerAngles.x = -.pi / 2 + Float(f % 7) * 0.1 - 0.12
                flake.eulerAngles.y = Float(f) * 0.41
                flake.eulerAngles.z = Float(f % 5) * 0.18
                flake.position = SCNVector3(
                    -4.25 + Float(f % 8) * 0.28,
                    0.12 + Float(f % 8) * 0.035,
                    stallZ - 0.8 + Float(f / 8) * 0.22
                )
                barn.addChildNode(flake)
            }
            // Rectangular hay bales (HARD BAN: toy sphere piles)
            for h in 0..<2 {
                let bale = SCNNode(geometry: SCNBox(width: 0.85, height: 0.42, length: 0.52, chamferRadius: 0.03))
                bale.geometry?.firstMaterial = hayMat
                bale.position = SCNVector3(-4.15, 0.34 + Float(h) * 0.44, stallZ - 0.35 + Float(h) * 0.06)
                bale.eulerAngles.y = Float(h) * 0.1
                barn.addChildNode(bale)
            }
            // Vertical battens on stall partition — reads as planked wood
            for b in 0..<6 {
                let batten = SCNNode(geometry: SCNBox(width: 0.08, height: 1.45, length: 0.04, chamferRadius: 0.01))
                batten.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
                batten.position = SCNVector3(-4.4 + Float(b) * 0.55, 0.8, stallZ + 0.08)
                barn.addChildNode(batten)
            }
            // Round water trough (HT timber tub — not sharp cuboid)
            let trough = SCNNode(geometry: SCNCylinder(radius: 0.32, height: 0.32))
            trough.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            trough.position = SCNVector3(-3.7, 0.22, stallZ + 0.7)
            barn.addChildNode(trough)
            let water = SCNNode(geometry: SCNCylinder(radius: 0.26, height: 0.06))
            water.geometry?.firstMaterial = Materials3D.water()
            water.position = SCNVector3(-3.7, 0.36, stallZ + 0.7)
            barn.addChildNode(water)
            let plate = SCNNode(geometry: SCNBox(width: 0.5, height: 0.18, length: 0.04, chamferRadius: 0.02))
            plate.geometry?.firstMaterial = Materials3D.wood(RanchPalette.cream)
            plate.position = SCNVector3(-1.08, 1.45, stallZ)
            barn.addChildNode(plate)
        }
        // Tack hints on east wall
        for i in 0..<4 {
            let saddle = SCNNode(geometry: SCNTorus(ringRadius: 0.2, pipeRadius: 0.05))
            saddle.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.38, green: 0.22, blue: 0.14, alpha: 1), roughness: 0.5)
            saddle.eulerAngles.y = .pi / 2
            saddle.position = SCNVector3(4.55, 1.5 + Float(i % 2) * 0.85, Float(i) * 1.6 - 3)
            barn.addChildNode(saddle)
        }

        // East tack wall shelves
        let shelf = SCNNode(geometry: SCNBox(width: 0.4, height: 0.08, length: 8, chamferRadius: 0.02))
        shelf.geometry?.firstMaterial = Materials3D.wood()
        shelf.position = SCNVector3(4.4, 1.6, 0)
        barn.addChildNode(shelf)

        // Loft floor + hay
        let loft = SCNNode(geometry: SCNBox(width: 9.2, height: 0.15, length: 6, chamferRadius: 0.02))
        loft.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        loft.position = SCNVector3(0, 3.6, -3.5)
        barn.addChildNode(loft)
        for i in 0..<6 {
            let bale = SCNNode(geometry: SCNBox(width: 0.9, height: 0.55, length: 0.55, chamferRadius: 0.04))
            bale.geometry?.firstMaterial = Materials3D.hay()
            bale.position = SCNVector3(Float(i % 3) * 1.2 - 1.2, 4.0, -3.2 + Float(i / 3) * 1.0)
            barn.addChildNode(bale)
        }

        // Warm amber interior — Horse Tales stall glow (stronger HT shafts)
        let lamp = SCNNode()
        lamp.light = SCNLight()
        lamp.light?.type = .omni
        lamp.light?.color = UIColor(red: 1.0, green: 0.78, blue: 0.48, alpha: 1)
        lamp.light?.intensity = 640
        lamp.light?.attenuationStartDistance = 0.8
        lamp.light?.attenuationEndDistance = 18
        lamp.position = SCNVector3(0, 4.0, 1.2)
        barn.addChildNode(lamp)
        let lamp2 = SCNNode()
        lamp2.light = SCNLight()
        lamp2.light?.type = .omni
        lamp2.light?.color = UIColor(red: 1.0, green: 0.78, blue: 0.52, alpha: 1)
        lamp2.light?.intensity = 420
        lamp2.light?.attenuationStartDistance = 0.5
        lamp2.light?.attenuationEndDistance = 12
        lamp2.position = SCNVector3(-2.8, 2.6, -1.5)
        barn.addChildNode(lamp2)
        let god = SCNNode()
        god.light = SCNLight()
        god.light?.type = .spot
        god.light?.color = UIColor(red: 1.0, green: 0.90, blue: 0.68, alpha: 1)
        god.light?.intensity = 820
        god.light?.spotInnerAngle = 18
        god.light?.spotOuterAngle = 52
        god.light?.attenuationEndDistance = 22
        god.position = SCNVector3(0, 5.4, -6.2)
        god.look(at: SCNVector3(0, 0.4, 2))
        barn.addChildNode(god)

        // Open south facade trim
        let lintel = SCNNode(geometry: SCNBox(width: 10.2, height: 0.35, length: 0.4, chamferRadius: 0.04))
        lintel.geometry?.firstMaterial = trim
        lintel.position = SCNVector3(0, 4.6, 7)
        barn.addChildNode(lintel)
        for x in [-4.6, 4.6] as [Float] {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.17, height: 4.6))
            post.geometry?.firstMaterial = trim
            post.position = SCNVector3(x, 2.3, 7)
            post.castsShadow = true
            barn.addChildNode(post)
        }

        // Windows on north
        for x in [-2.5, 2.5] as [Float] {
            let win = SCNNode(geometry: SCNBox(width: 1.2, height: 1.0, length: 0.08, chamferRadius: 0.02))
            win.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.55, green: 0.75, blue: 0.9, alpha: 0.55), roughness: 0.15, metalness: 0.2)
            win.position = SCNVector3(x, 3.2, -6.8)
            barn.addChildNode(win)
        }

        // Soft weather vane on cupola (HT barn silhouette)
        let vanePole = SCNNode(geometry: SCNCylinder(radius: 0.025, height: 0.7))
        vanePole.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.55)
        vanePole.position = SCNVector3(0, roofY + 3.05, 0)
        barn.addChildNode(vanePole)
        let vaneArrow = SCNNode(geometry: SCNBox(width: 0.85, height: 0.06, length: 0.08, chamferRadius: 0.02))
        vaneArrow.geometry?.firstMaterial = Materials3D.satin(RanchPalette.terracotta, roughness: 0.45, metalness: 0.3)
        vaneArrow.position = SCNVector3(0.15, roofY + 3.35, 0)
        barn.addChildNode(vaneArrow)

        // Exterior hay stack + yard trough (HT barn apron)
        let hayMatExt = Materials3D.hay()
        for i in 0..<4 {
            let bale = SCNNode(geometry: SCNBox(width: 0.9, height: 0.48, length: 0.55, chamferRadius: 0.04))
            bale.geometry?.firstMaterial = hayMatExt
            bale.position = SCNVector3(6.2 + Float(i % 2) * 0.95, 0.28 + Float(i / 2) * 0.5, 4.5 + Float(i % 2) * 0.15)
            bale.eulerAngles.y = Float(i) * 0.12
            bale.castsShadow = true
            barn.addChildNode(bale)
        }
        let yardTrough = SCNNode(geometry: SCNCylinder(radius: 0.55, height: 0.4))
        yardTrough.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        yardTrough.position = SCNVector3(-6.0, 0.22, 6.5)
        yardTrough.castsShadow = true
        barn.addChildNode(yardTrough)
        let yardWater = SCNNode(geometry: SCNCylinder(radius: 0.45, height: 0.06))
        yardWater.geometry?.firstMaterial = Materials3D.water()
        yardWater.position = SCNVector3(-6.0, 0.4, 6.5)
        barn.addChildNode(yardWater)

        root.addChildNode(barn)
    }

    private static func addHouse(to root: SCNNode, at p: SCNVector3, farmName: String) {
        let house = SCNNode()
        house.position = p
        let body = SCNNode(geometry: SCNBox(width: 6.2, height: 3.6, length: 7.2, chamferRadius: 0.14))
        body.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.62, map: TextureFactory3D.wood)
        body.position = SCNVector3(0, 1.8, 0)
        body.castsShadow = true
        house.addChildNode(body)
        // Soft window panes (HT homestead — not blank wall)
        for (x, y) in [(-1.6, 2.2), (1.6, 2.2), (-1.6, 1.2), (1.6, 1.2)] as [(Float, Float)] {
            let win = SCNNode(geometry: SCNBox(width: 0.7, height: 0.85, length: 0.06, chamferRadius: 0.02))
            win.geometry?.firstMaterial = Materials3D.satin(
                UIColor(red: 0.55, green: 0.72, blue: 0.88, alpha: 0.55),
                roughness: 0.2, metalness: 0.15
            )
            win.position = SCNVector3(x, y, 3.62)
            house.addChildNode(win)
        }
        let roofL = SCNNode(geometry: SCNBox(width: 4.2, height: 0.28, length: 8.2, chamferRadius: 0.03))
        roofL.geometry?.firstMaterial = Materials3D.shingles()
        roofL.position = SCNVector3(-1.6, 4.1, 0)
        roofL.eulerAngles.z = 0.35
        house.addChildNode(roofL)
        let roofR = roofL.clone()
        roofR.position.x = 1.6
        roofR.eulerAngles.z = -0.35
        house.addChildNode(roofR)
        let porch = SCNNode(geometry: SCNBox(width: 4.5, height: 0.12, length: 2.2, chamferRadius: 0.03))
        porch.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        porch.position = SCNVector3(0, 0.08, 4.2)
        house.addChildNode(porch)
        for x in [-1.8, 1.8] as [Float] {
            let col = SCNNode(geometry: SCNCylinder(radius: 0.1, height: 2.4))
            col.geometry?.firstMaterial = Materials3D.wood(RanchPalette.cream)
            col.position = SCNVector3(x, 1.3, 5.0)
            house.addChildNode(col)
        }
        // Soft porch rail between columns (HT homestead)
        for y: Float in [0.55, 0.95] {
            let rail = SCNNode(geometry: SCNCylinder(radius: 0.035, height: 3.5))
            rail.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
            rail.eulerAngles.z = Float.pi / 2
            rail.position = SCNVector3(0, y, 5.0)
            house.addChildNode(rail)
        }
        let door = SCNNode(geometry: SCNBox(width: 1.0, height: 2.0, length: 0.08, chamferRadius: 0.03))
        door.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        door.position = SCNVector3(0, 1.05, 3.65)
        house.addChildNode(door)
        // Round chimney
        let chimney = SCNNode(geometry: SCNCylinder(radius: 0.22, height: 1.4))
        chimney.geometry?.firstMaterial = Materials3D.matte(RanchPalette.stone, roughness: 0.9)
        chimney.position = SCNVector3(-1.8, 4.6, -1.2)
        chimney.castsShadow = true
        house.addChildNode(chimney)
        // Porch steps down to yard
        for (i, z) in [5.45, 5.85].enumerated() {
            let step = SCNNode(geometry: SCNBox(
                width: CGFloat(1.4 - Double(i) * 0.15),
                height: 0.1,
                length: 0.38,
                chamferRadius: 0.02
            ))
            step.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            step.position = SCNVector3(0, 0.05 + Float(i) * 0.08, Float(z))
            house.addChildNode(step)
        }
        // Hitching rail beside porch (HT ranch yard)
        let hitch = SCNNode()
        hitch.position = SCNVector3(3.4, 0, 4.6)
        for x: Float in [-0.7, 0.7] {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.07, height: 1.15))
            post.geometry?.firstMaterial = Materials3D.wood()
            post.position = SCNVector3(x, 0.55, 0)
            hitch.addChildNode(post)
        }
        let cross = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 1.5))
        cross.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        cross.eulerAngles.z = Float.pi / 2
        cross.position = SCNVector3(0, 0.95, 0)
        hitch.addChildNode(cross)
        house.addChildNode(hitch)
        let text = SCNText(string: farmName, extrusionDepth: 0.05)
        text.font = UIFont(name: "Georgia-Bold", size: 0.32) ?? .systemFont(ofSize: 0.32, weight: .bold)
        text.firstMaterial = Materials3D.satin(RanchPalette.hudInk, roughness: 0.5)
        let label = SCNNode(geometry: text)
        let (minB, maxB) = label.boundingBox
        label.pivot = SCNMatrix4MakeTranslation((minB.x + maxB.x) / 2, minB.y, 0)
        label.position = SCNVector3(0, 2.7, 3.7)
        house.addChildNode(label)
        root.addChildNode(house)
    }

    private static func addFenceRing(to root: SCNNode, center: SCNVector3, radius: Float) {
        let posts = 28
        for i in 0..<posts {
            // Skip south arc for pasture gate opening
            if i == 0 || i == posts - 1 { continue }
            let a0 = Float(i) / Float(posts) * (.pi * 2)
            let a1 = Float(i + 1) / Float(posts) * (.pi * 2)
            let p0 = SCNVector3(center.x + cos(a0) * radius, 0, center.z + sin(a0) * radius)
            let p1 = SCNVector3(center.x + cos(a1) * radius, 0, center.z + sin(a1) * radius)
            let post = SCNNode(geometry: SCNCylinder(radius: 0.09, height: 1.25))
            post.geometry?.firstMaterial = Materials3D.wood()
            post.position = p0 + SCNVector3(0, 0.62, 0)
            post.castsShadow = true
            root.addChildNode(post)
            let span = hypot(p1.x - p0.x, p1.z - p0.z)
            for y: Float in [0.45, 0.85] {
                // Round rails (HT timber — not box stock)
                let rail = SCNNode(geometry: SCNCylinder(radius: 0.038, height: CGFloat(span * 1.02)))
                rail.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
                rail.position = SCNVector3((p0.x + p1.x) / 2, y, (p0.z + p1.z) / 2)
                rail.eulerAngles.x = Float.pi / 2
                rail.eulerAngles.y = atan2(p1.x - p0.x, p1.z - p0.z)
                rail.castsShadow = true
                root.addChildNode(rail)
            }
        }
    }

    /// Soft pasture gate — hinged connected panel on posts (B11 family)
    private static func addPastureGate(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let light = Materials3D.wood(RanchPalette.woodLight)
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.55)
        for x: Float in [-1.35, 1.35] {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.12, height: 1.65))
            post.geometry?.firstMaterial = wood
            post.position = p + SCNVector3(x, 0.82, 0)
            post.castsShadow = true
            root.addChildNode(post)
            let cap = SCNNode(geometry: SCNSphere(radius: 0.13))
            cap.geometry?.firstMaterial = light
            cap.position = p + SCNVector3(x, 1.68, 0)
            root.addChildNode(cap)
        }
        let leaf = SCNNode()
        leaf.name = "pastureGateLeaf"
        let span: Float = 2.45
        for z in [0.06, span - 0.06] as [Float] {
            let stile = SCNNode(geometry: SCNBox(width: 0.1, height: 1.25, length: 0.1, chamferRadius: 0.012))
            stile.geometry?.firstMaterial = light
            stile.position = SCNVector3(0, 0.72, z)
            leaf.addChildNode(stile)
        }
        // Full-width horizontal box rails joining stiles
        for (y, h) in [(0.28, 0.14), (0.62, 0.1), (0.95, 0.1), (1.22, 0.12)] as [(Float, Float)] {
            let rail = SCNNode(geometry: SCNBox(width: 0.08, height: CGFloat(h), length: CGFloat(span - 0.1), chamferRadius: 0.012))
            rail.geometry?.firstMaterial = light
            rail.position = SCNVector3(0, y, span / 2)
            leaf.addChildNode(rail)
        }
        // Diagonal brace — connected carpentry
        let brace = SCNNode(geometry: SCNBox(width: 0.07, height: 0.08, length: 1.7, chamferRadius: 0.01))
        brace.geometry?.firstMaterial = wood
        brace.position = SCNVector3(0.02, 0.7, span / 2)
        brace.eulerAngles.x = 0.62
        leaf.addChildNode(brace)
        for hy: Float in [0.3, 0.72, 1.15] {
            let hinge = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 0.15))
            hinge.geometry?.firstMaterial = metal
            hinge.eulerAngles.z = .pi / 2
            hinge.position = SCNVector3(-0.1, hy, 0.06)
            leaf.addChildNode(hinge)
        }
        let latch = SCNNode(geometry: SCNBox(width: 0.07, height: 0.06, length: 0.32, chamferRadius: 0.01))
        latch.geometry?.firstMaterial = metal
        latch.position = SCNVector3(0.08, 0.72, span - 0.05)
        leaf.addChildNode(latch)
        leaf.position = p + SCNVector3(-1.35, 0, 0)
        leaf.eulerAngles.y = -0.72
        leaf.castsShadow = true
        root.addChildNode(leaf)
    }

    /// Soft trail signposts toward hubs (HT wayfinding wood, not neon)
    private static func addTrailSignposts(to root: SCNNode) {
        let spots: [(WorldPlace, String)] = [
            (.barn, "Barn"), (.pasture, "Pasture"), (.townPlaza, "Town"), (.forest, "Forest")
        ]
        for (place, title) in spots {
            let base = WorldCoords3D.place(place)
            let post = SCNNode(geometry: SCNCylinder(radius: 0.07, height: 1.7))
            post.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            post.position = base + SCNVector3(2.4, 0.85, 2.1)
            post.castsShadow = true
            root.addChildNode(post)
            let board = SCNNode(geometry: SCNBox(width: 1.1, height: 0.35, length: 0.06, chamferRadius: 0.02))
            board.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
            board.position = base + SCNVector3(2.4, 1.45, 2.1)
            root.addChildNode(board)
            let text = SCNText(string: title, extrusionDepth: 0.02)
            text.font = UIFont(name: "Georgia-Bold", size: 0.18) ?? .systemFont(ofSize: 0.18, weight: .bold)
            text.firstMaterial = Materials3D.satin(RanchPalette.hudInk, roughness: 0.5)
            let label = SCNNode(geometry: text)
            let (bmin, bmax) = label.boundingBox
            label.pivot = SCNMatrix4MakeTranslation((bmin.x + bmax.x) / 2, bmin.y, 0)
            label.position = base + SCNVector3(2.4, 1.32, 2.14)
            root.addChildNode(label)
        }
    }

    /// Soft orchard ladder leaned on trunk (HT prop)
    private static func addOrchardLadder(to root: SCNNode, at p: SCNVector3) {
        let railMat = Materials3D.wood(RanchPalette.woodLight)
        for x: Float in [-0.28, 0.28] {
            let rail = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 2.8))
            rail.geometry?.firstMaterial = railMat
            rail.position = p + SCNVector3(x + 1.6, 1.2, 0.8)
            rail.eulerAngles.x = -0.45
            rail.castsShadow = true
            root.addChildNode(rail)
        }
        for i in 0..<6 {
            let rung = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 0.6))
            rung.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            rung.eulerAngles.z = Float.pi / 2
            let t = Float(i) / 5
            rung.position = p + SCNVector3(1.6, 0.35 + t * 2.1, 0.8 - t * 0.9)
            root.addChildNode(rung)
        }
    }

    /// Soft beach driftwood + shell scatter (HT shore life)
    private static func addBeachDriftwood(to root: SCNNode, at p: SCNVector3) {
        for i in 0..<3 {
            let log = SCNNode(geometry: SCNCylinder(radius: CGFloat(0.12 + Float(i) * 0.04), height: CGFloat(1.6 + Float(i) * 0.4)))
            log.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            log.eulerAngles.z = Float.pi / 2
            log.eulerAngles.y = Float(i) * 0.7
            log.position = p + SCNVector3(Float(i) * 1.2 - 1.2, 0.12, 1.5 + Float(i) * 0.4)
            log.castsShadow = true
            root.addChildNode(log)
        }
        let shellMat = Materials3D.satin(RanchPalette.cream, roughness: 0.35)
        for i in 0..<12 {
            let shell = SCNNode(geometry: SCNSphere(radius: CGFloat(0.06 + Float(i % 3) * 0.02)))
            shell.geometry?.firstMaterial = shellMat
            shell.scale = SCNVector3(1.4, 0.35, 1.1)
            let a = Float(i) * 0.7
            shell.position = p + SCNVector3(cos(a) * 3.2, 0.04, sin(a) * 2.4 + 2.0)
            root.addChildNode(shell)
        }
    }

    /// Soft pasture salt lick block (HT paddock prop)
    private static func addPastureSaltLick(to root: SCNNode, at p: SCNVector3) {
        let block = SCNNode(geometry: SCNBox(width: 0.55, height: 0.45, length: 0.4, chamferRadius: 0.04))
        block.geometry?.firstMaterial = Materials3D.matte(RanchPalette.cream, roughness: 0.85)
        block.position = p + SCNVector3(3.2, 0.22, -2.4)
        block.castsShadow = true
        root.addChildNode(block)
        let stand = SCNNode(geometry: SCNCylinder(radius: 0.08, height: 0.55))
        stand.geometry?.firstMaterial = Materials3D.wood()
        stand.position = p + SCNVector3(3.2, 0.28, -2.4)
        root.addChildNode(stand)
    }

    /// Soft meadow picnic cloth + basket (HT wild meadow life)
    private static func addMeadowPicnic(to root: SCNNode, at p: SCNVector3) {
        let cloth = SCNNode(geometry: SCNBox(width: 1.8, height: 0.03, length: 1.4, chamferRadius: 0.02))
        cloth.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.75)
        cloth.position = p + SCNVector3(1.5, 0.03, 1.2)
        cloth.eulerAngles.y = 0.35
        root.addChildNode(cloth)
        let basket = SCNNode(geometry: SCNCylinder(radius: 0.28, height: 0.35))
        basket.geometry?.firstMaterial = Materials3D.wood(RanchPalette.ochre)
        basket.position = p + SCNVector3(1.9, 0.2, 1.0)
        basket.castsShadow = true
        root.addChildNode(basket)
    }

    /// Soft lawn birdbath (HT homestead yard)
    private static func addLawnBirdbath(to root: SCNNode, at p: SCNVector3) {
        let pedestal = SCNNode(geometry: SCNCylinder(radius: 0.14, height: 0.85))
        pedestal.geometry?.firstMaterial = Materials3D.matte(RanchPalette.stone, roughness: 0.9)
        pedestal.position = p + SCNVector3(2.2, 0.42, -1.4)
        pedestal.castsShadow = true
        root.addChildNode(pedestal)
        let bowl = SCNNode(geometry: SCNCylinder(radius: 0.42, height: 0.12))
        bowl.geometry?.firstMaterial = Materials3D.matte(RanchPalette.stone, roughness: 0.88)
        bowl.position = p + SCNVector3(2.2, 0.9, -1.4)
        root.addChildNode(bowl)
        let water = SCNNode(geometry: SCNCylinder(radius: 0.34, height: 0.04))
        water.geometry?.firstMaterial = Materials3D.water()
        water.position = p + SCNVector3(2.2, 0.96, -1.4)
        root.addChildNode(water)
    }

    /// Soft plaza bench (HT town rest)
    private static func addPlazaBench(to root: SCNNode, at p: SCNVector3) {
        let seat = SCNNode(geometry: SCNBox(width: 1.8, height: 0.12, length: 0.55, chamferRadius: 0.03))
        seat.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        seat.position = p + SCNVector3(0, 0.45, 3.8)
        seat.castsShadow = true
        root.addChildNode(seat)
        let back = SCNNode(geometry: SCNBox(width: 1.8, height: 0.55, length: 0.08, chamferRadius: 0.02))
        back.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        back.position = p + SCNVector3(0, 0.78, 4.05)
        root.addChildNode(back)
        for x: Float in [-0.7, 0.7] {
            let leg = SCNNode(geometry: SCNCylinder(radius: 0.05, height: 0.42))
            leg.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            leg.position = p + SCNVector3(x, 0.21, 3.8)
            root.addChildNode(leg)
        }
    }

    /// Soft forest stump + moss (HT undergrowth prop)
    private static func addForestStump(to root: SCNNode, at p: SCNVector3) {
        let stump = SCNNode(geometry: SCNCylinder(radius: 0.45, height: 0.55))
        stump.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        stump.position = p + SCNVector3(-2.5, 0.28, 1.8)
        stump.castsShadow = true
        root.addChildNode(stump)
        let moss = SCNNode(geometry: SCNCylinder(radius: 0.42, height: 0.06))
        moss.geometry?.firstMaterial = Materials3D.foliage(RanchPalette.sage)
        moss.position = p + SCNVector3(-2.5, 0.58, 1.8)
        root.addChildNode(moss)
    }

    /// Soft garden wheelbarrow (HT plot prop)
    private static func addGardenWheelbarrow(to root: SCNNode, at p: SCNVector3) {
        let tub = SCNNode(geometry: SCNBox(width: 1.1, height: 0.35, length: 0.65, chamferRadius: 0.04))
        tub.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        tub.position = p + SCNVector3(3.2, 0.45, 0.2)
        tub.eulerAngles.z = -0.12
        tub.castsShadow = true
        root.addChildNode(tub)
        let wheel = SCNNode(geometry: SCNTorus(ringRadius: 0.28, pipeRadius: 0.04))
        wheel.geometry?.firstMaterial = Materials3D.satin(RanchPalette.bark, roughness: 0.6)
        wheel.eulerAngles.y = Float.pi / 2
        wheel.position = p + SCNVector3(3.85, 0.28, 0.2)
        root.addChildNode(wheel)
        let handles = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 0.9))
        handles.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        handles.eulerAngles.z = Float.pi / 2
        handles.position = p + SCNVector3(2.55, 0.55, 0.2)
        root.addChildNode(handles)
    }

    /// Soft garden scarecrow (HT plot character prop)
    private static func addGardenScarecrow(to root: SCNNode, at p: SCNVector3) {
        let pole = SCNNode(geometry: SCNCylinder(radius: 0.06, height: 2.0))
        pole.geometry?.firstMaterial = Materials3D.wood()
        pole.position = p + SCNVector3(-3.0, 1.0, -2.6)
        pole.castsShadow = true
        root.addChildNode(pole)
        let arms = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 1.4))
        arms.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        arms.eulerAngles.z = Float.pi / 2
        arms.position = p + SCNVector3(-3.0, 1.55, -2.6)
        root.addChildNode(arms)
        let torso = SCNNode(geometry: SCNBox(width: 0.55, height: 0.7, length: 0.25, chamferRadius: 0.04))
        torso.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.8)
        torso.position = p + SCNVector3(-3.0, 1.35, -2.6)
        root.addChildNode(torso)
        let head = SCNNode(geometry: SCNSphere(radius: 0.22))
        head.geometry?.firstMaterial = Materials3D.matte(RanchPalette.sand, roughness: 0.9)
        head.position = p + SCNVector3(-3.0, 1.95, -2.6)
        root.addChildNode(head)
        let hat = SCNNode(geometry: SCNCylinder(radius: 0.32, height: 0.08))
        hat.geometry?.firstMaterial = Materials3D.satin(RanchPalette.bark, roughness: 0.75)
        hat.position = p + SCNVector3(-3.0, 2.15, -2.6)
        root.addChildNode(hat)
    }

    /// Soft outdoor tack rail at Gary’s (HT town shop apron)
    private static func addTackRail(to root: SCNNode, at p: SCNVector3) {
        for x: Float in [-0.9, 0.9] {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.07, height: 1.3))
            post.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            post.position = p + SCNVector3(x, 0.65, 2.6)
            post.castsShadow = true
            root.addChildNode(post)
        }
        let rail = SCNNode(geometry: SCNCylinder(radius: 0.045, height: 1.9))
        rail.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        rail.eulerAngles.z = Float.pi / 2
        rail.position = p + SCNVector3(0, 1.05, 2.6)
        root.addChildNode(rail)
        // Soft saddle blanket draped on rail
        let blanket = SCNNode(geometry: SCNBox(width: 0.55, height: 0.08, length: 0.7, chamferRadius: 0.02))
        blanket.geometry?.firstMaterial = Materials3D.satin(RanchPalette.terracotta, roughness: 0.7)
        blanket.position = p + SCNVector3(0.2, 1.12, 2.6)
        root.addChildNode(blanket)
    }

    /// Soft treats display cart at Mary’s (HT town apron)
    private static func addTreatsCart(to root: SCNNode, at p: SCNVector3) {
        let cart = SCNNode(geometry: SCNBox(width: 1.2, height: 0.55, length: 0.7, chamferRadius: 0.04))
        cart.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        cart.position = p + SCNVector3(0, 0.55, 2.5)
        cart.castsShadow = true
        root.addChildNode(cart)
        for x: Float in [-0.4, 0.4] {
            let wheel = SCNNode(geometry: SCNTorus(ringRadius: 0.22, pipeRadius: 0.035))
            wheel.geometry?.firstMaterial = Materials3D.satin(RanchPalette.bark, roughness: 0.65)
            wheel.eulerAngles.y = Float.pi / 2
            wheel.position = p + SCNVector3(x, 0.22, 2.5)
            root.addChildNode(wheel)
        }
        let canopy = SCNNode(geometry: SCNBox(width: 1.3, height: 0.06, length: 0.8, chamferRadius: 0.02))
        canopy.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.7)
        canopy.position = p + SCNVector3(0, 1.15, 2.5)
        root.addChildNode(canopy)
        // Soft treat jars
        for i in 0..<3 {
            let jar = SCNNode(geometry: SCNCylinder(radius: 0.1, height: 0.22))
            jar.geometry?.firstMaterial = Materials3D.satin(
                [RanchPalette.ochre, RanchPalette.terracotta, RanchPalette.meadow][i],
                roughness: 0.4
            )
            jar.position = p + SCNVector3(Float(i) * 0.3 - 0.3, 0.95, 2.5)
            root.addChildNode(jar)
        }
    }

    /// Soft hitching circle at Rosa’s (HT horse shop yard)
    private static func addRosaHitch(to root: SCNNode, at p: SCNVector3) {
        for i in 0..<3 {
            let a = Float(i) / 3 * (.pi * 2)
            let post = SCNNode(geometry: SCNCylinder(radius: 0.08, height: 1.2))
            post.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            post.position = p + SCNVector3(cos(a) * 2.2, 0.6, sin(a) * 2.2 + 2.4)
            post.castsShadow = true
            root.addChildNode(post)
        }
        let ring = SCNNode(geometry: SCNTorus(ringRadius: 2.2, pipeRadius: 0.04))
        ring.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        ring.position = p + SCNVector3(0, 0.95, 2.4)
        root.addChildNode(ring)
    }

    /// Soft laundry line behind house (HT homestead life)
    private static func addHouseLaundry(to root: SCNNode, at p: SCNVector3) {
        for x: Float in [-2.2, 2.2] {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.06, height: 2.0))
            post.geometry?.firstMaterial = Materials3D.wood()
            post.position = p + SCNVector3(x, 1.0, -4.5)
            post.castsShadow = true
            root.addChildNode(post)
        }
        let line = SCNNode(geometry: SCNCylinder(radius: 0.015, height: 4.4))
        line.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.5)
        line.eulerAngles.z = Float.pi / 2
        line.position = p + SCNVector3(0, 1.85, -4.5)
        root.addChildNode(line)
        for i in 0..<4 {
            let sheet = SCNNode(geometry: SCNBox(
                width: CGFloat(0.55 + Float(i % 2) * 0.15),
                height: CGFloat(0.7 + Float(i % 3) * 0.1),
                length: 0.04,
                chamferRadius: 0.01
            ))
            sheet.geometry?.firstMaterial = Materials3D.satin(
                i % 2 == 0 ? RanchPalette.cream : RanchPalette.sage,
                roughness: 0.85
            )
            sheet.position = p + SCNVector3(Float(i) * 0.95 - 1.4, 1.45, -4.5)
            root.addChildNode(sheet)
        }
    }

    /// Soft equipment crates + shovel at Mark’s (HT shop apron)
    private static func addMarkEquipment(to root: SCNNode, at p: SCNVector3) {
        for i in 0..<3 {
            let crate = SCNNode(geometry: SCNBox(
                width: CGFloat(0.7 + Float(i % 2) * 0.15),
                height: CGFloat(0.45 + Float(i) * 0.08),
                length: 0.55,
                chamferRadius: 0.03
            ))
            crate.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            crate.position = p + SCNVector3(Float(i) * 0.85 - 0.85, 0.28, 2.5)
            crate.castsShadow = true
            root.addChildNode(crate)
        }
        let shovelHandle = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 1.4))
        shovelHandle.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        shovelHandle.position = p + SCNVector3(1.4, 0.7, 2.3)
        shovelHandle.eulerAngles.x = -0.35
        root.addChildNode(shovelHandle)
        let blade = SCNNode(geometry: SCNBox(width: 0.28, height: 0.06, length: 0.35, chamferRadius: 0.02))
        blade.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.5)
        blade.position = p + SCNVector3(1.4, 0.12, 2.55)
        root.addChildNode(blade)
    }

    /// Soft flower planters at Frank’s (HT garden shop)
    private static func addFrankPlanters(to root: SCNNode, at p: SCNVector3) {
        for i in 0..<4 {
            let pot = SCNNode(geometry: SCNCylinder(radius: CGFloat(0.22 + Float(i % 2) * 0.05), height: 0.35))
            pot.geometry?.firstMaterial = Materials3D.matte(RanchPalette.terracotta, roughness: 0.88)
            pot.position = p + SCNVector3(Float(i) * 0.7 - 1.05, 0.18, 2.4)
            pot.castsShadow = true
            root.addChildNode(pot)
            let plantMat = Materials3D.foliage(
                [RanchPalette.meadow, RanchPalette.sage, RanchPalette.ochre, RanchPalette.sageDeep][i]
            )
            for b in 0..<5 {
                let blade = GeometryKit3D.taperedBlade(
                    width: 0.06, height: CGFloat(0.35 + Float(b % 3) * 0.08),
                    material: plantMat, curve: 0.12
                )
                blade.position = p + SCNVector3(
                    Float(i) * 0.7 - 1.05 + Float(b % 3) * 0.04 - 0.04,
                    0.35,
                    2.4 + Float(b / 3) * 0.05
                )
                blade.eulerAngles.y = Float(b) * 0.7
                root.addChildNode(blade)
            }
        }
    }

    /// Soft breeding yard sign at Juan’s (HT shop marker)
    private static func addJuanBreedingSign(to root: SCNNode, at p: SCNVector3) {
        let post = SCNNode(geometry: SCNCylinder(radius: 0.07, height: 1.8))
        post.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        post.position = p + SCNVector3(0, 0.9, 2.7)
        post.castsShadow = true
        root.addChildNode(post)
        let board = SCNNode(geometry: SCNBox(width: 1.4, height: 0.55, length: 0.08, chamferRadius: 0.03))
        board.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        board.position = p + SCNVector3(0, 1.55, 2.7)
        root.addChildNode(board)
        let text = SCNText(string: "Breeding", extrusionDepth: 0.02)
        text.font = UIFont(name: "Georgia-Bold", size: 0.2) ?? .systemFont(ofSize: 0.2, weight: .bold)
        text.firstMaterial = Materials3D.satin(RanchPalette.hudInk, roughness: 0.5)
        let label = SCNNode(geometry: text)
        let (bmin, bmax) = label.boundingBox
        label.pivot = SCNMatrix4MakeTranslation((bmin.x + bmax.x) / 2, bmin.y, 0)
        label.position = p + SCNVector3(0, 1.4, 2.75)
        root.addChildNode(label)
    }

    /// Soft boutique dress form at Ray’s (HT shop apron)
    private static func addRayBoutiqueDisplay(to root: SCNNode, at p: SCNVector3) {
        let stand = SCNNode(geometry: SCNCylinder(radius: 0.12, height: 0.35))
        stand.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        stand.position = p + SCNVector3(0, 0.18, 2.5)
        root.addChildNode(stand)
        let torso = SCNNode(geometry: SCNBox(width: 0.45, height: 0.7, length: 0.25, chamferRadius: 0.06))
        torso.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.7)
        torso.position = p + SCNVector3(0, 0.75, 2.5)
        torso.castsShadow = true
        root.addChildNode(torso)
        let skirt = SCNNode(geometry: SCNCone(topRadius: 0.12, bottomRadius: 0.4, height: 0.55))
        skirt.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.65)
        skirt.position = p + SCNVector3(0, 0.35, 2.5)
        root.addChildNode(skirt)
        let hat = SCNNode(geometry: SCNCylinder(radius: 0.28, height: 0.08))
        hat.geometry?.firstMaterial = Materials3D.satin(RanchPalette.terracotta, roughness: 0.6)
        hat.position = p + SCNVector3(0, 1.25, 2.5)
        root.addChildNode(hat)
    }

    /// Soft race-track bleacher planks (HT spectator side)
    private static func addRaceBleachers(to root: SCNNode, at p: SCNVector3) {
        for row in 0..<3 {
            let plank = SCNNode(geometry: SCNBox(
                width: 6.5,
                height: 0.1,
                length: 0.55,
                chamferRadius: 0.02
            ))
            plank.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
            plank.position = p + SCNVector3(0, 0.35 + Float(row) * 0.4, 5.2 + Float(row) * 0.45)
            plank.castsShadow = true
            root.addChildNode(plank)
        }
        for x: Float in [-3.0, 3.0] {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.08, height: 1.5))
            post.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            post.position = p + SCNVector3(x, 0.75, 5.6)
            root.addChildNode(post)
        }
    }

    /// Soft dressage corner flower pots (HT arena edge)
    private static func addDressageCornerFlowers(to root: SCNNode, at p: SCNVector3) {
        let plantMat = Materials3D.foliage(RanchPalette.meadow)
        for (x, z) in [(-5.2, 4.0), (5.2, 4.0), (-5.2, -4.0), (5.2, -4.0)] as [(Float, Float)] {
            let pot = SCNNode(geometry: SCNCylinder(radius: 0.25, height: 0.35))
            pot.geometry?.firstMaterial = Materials3D.matte(RanchPalette.terracotta, roughness: 0.9)
            pot.position = p + SCNVector3(x, 0.18, z)
            pot.castsShadow = true
            root.addChildNode(pot)
            for b in 0..<4 {
                let blade = GeometryKit3D.taperedBlade(
                    width: 0.07, height: CGFloat(0.4 + Float(b) * 0.06),
                    material: plantMat, curve: 0.1
                )
                blade.position = p + SCNVector3(x + Float(b % 2) * 0.05 - 0.02, 0.35, z)
                blade.eulerAngles.y = Float(b) * 0.8
                root.addChildNode(blade)
            }
        }
    }

    /// Soft barrel-arena entry chute rails (HT arena apron)
    private static func addBarrelChute(to root: SCNNode, at p: SCNVector3) {
        for x: Float in [-2.0, 2.0] {
            for z: Float in [4.5, 5.5, 6.5] {
                let post = SCNNode(geometry: SCNCylinder(radius: 0.07, height: 1.2))
                post.geometry?.firstMaterial = Materials3D.wood(RanchPalette.cream)
                post.position = p + SCNVector3(x, 0.6, z)
                post.castsShadow = true
                root.addChildNode(post)
            }
            for y: Float in [0.4, 0.85] {
                let rail = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 2.2))
                rail.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
                rail.eulerAngles.x = Float.pi / 2
                rail.position = p + SCNVector3(x, y, 5.5)
                root.addChildNode(rail)
            }
        }
    }

    /// Soft jump wing cups on standards (HT jump detail)
    private static func addJumpWingCups(to root: SCNNode, at p: SCNVector3) {
        for (ox, oz) in [(-2.5, -1.5), (0.5, 0.8), (2.8, -0.6)] as [(Float, Float)] {
            for xSign: Float in [-1, 1] {
                let cup = SCNNode(geometry: SCNBox(width: 0.12, height: 0.08, length: 0.18, chamferRadius: 0.02))
                cup.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.35)
                cup.position = p + SCNVector3(ox + xSign * 1.35, 0.75, oz)
                root.addChildNode(cup)
            }
        }
    }

    /// Soft roadside mailbox (HT homestead)
    private static func addHouseMailbox(to root: SCNNode, at p: SCNVector3) {
        let post = SCNNode(geometry: SCNCylinder(radius: 0.05, height: 1.2))
        post.geometry?.firstMaterial = Materials3D.wood()
        post.position = p + SCNVector3(3.8, 0.6, 5.5)
        post.castsShadow = true
        root.addChildNode(post)
        let box = SCNNode(geometry: SCNBox(width: 0.35, height: 0.28, length: 0.5, chamferRadius: 0.04))
        box.geometry?.firstMaterial = Materials3D.satin(RanchPalette.terracotta, roughness: 0.55)
        box.position = p + SCNVector3(3.8, 1.25, 5.5)
        root.addChildNode(box)
        let flag = SCNNode(geometry: SCNBox(width: 0.08, height: 0.18, length: 0.03, chamferRadius: 0.01))
        flag.geometry?.firstMaterial = Materials3D.satin(RanchPalette.accent, roughness: 0.5)
        flag.position = p + SCNVector3(4.0, 1.35, 5.5)
        root.addChildNode(flag)
    }

    /// Soft pasture water trough (HT paddock)
    private static func addPastureTrough(to root: SCNNode, at p: SCNVector3) {
        let trough = SCNNode(geometry: SCNBox(width: 2.2, height: 0.45, length: 0.7, chamferRadius: 0.06))
        trough.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        trough.position = p + SCNVector3(-4.5, 0.28, 2.0)
        trough.castsShadow = true
        root.addChildNode(trough)
        let water = SCNNode(geometry: SCNBox(width: 1.9, height: 0.08, length: 0.5, chamferRadius: 0.02))
        water.geometry?.firstMaterial = Materials3D.water()
        water.position = p + SCNVector3(-4.5, 0.48, 2.0)
        root.addChildNode(water)
        for x: Float in [-1.0, 1.0] {
            let leg = SCNNode(geometry: SCNCylinder(radius: 0.06, height: 0.35))
            leg.geometry?.firstMaterial = Materials3D.wood()
            leg.position = p + SCNVector3(-4.5 + x, 0.12, 2.0)
            root.addChildNode(leg)
        }
    }

    /// Soft forest log pile (HT undergrowth)
    private static func addForestLogPile(to root: SCNNode, at p: SCNVector3) {
        for i in 0..<5 {
            let log = SCNNode(geometry: SCNCylinder(
                radius: CGFloat(0.14 + Float(i % 3) * 0.03),
                height: CGFloat(1.4 + Float(i % 2) * 0.4)
            ))
            log.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            log.eulerAngles.z = Float.pi / 2
            log.eulerAngles.y = Float(i) * 0.25
            log.position = p + SCNVector3(3.5 + Float(i % 2) * 0.2, 0.15 + Float(i / 2) * 0.22, -2.0 + Float(i) * 0.15)
            log.castsShadow = true
            root.addChildNode(log)
        }
    }

    /// Soft orchard harvest baskets (HT orchard floor)
    private static func addOrchardBaskets(to root: SCNNode, at p: SCNVector3) {
        for i in 0..<3 {
            let basket = SCNNode(geometry: SCNCylinder(radius: CGFloat(0.28 + Float(i) * 0.04), height: 0.32))
            basket.geometry?.firstMaterial = Materials3D.wood(RanchPalette.ochre)
            basket.position = p + SCNVector3(Float(i) * 0.9 - 0.9, 0.16, 2.2)
            basket.castsShadow = true
            root.addChildNode(basket)
            let fruitMat = Materials3D.satin(
                UIColor(red: 0.78, green: 0.22, blue: 0.18, alpha: 1),
                roughness: 0.55
            )
            for f in 0..<4 {
                let fruit = SCNNode(geometry: SCNSphere(radius: 0.06))
                fruit.geometry?.firstMaterial = fruitMat
                fruit.position = p + SCNVector3(
                    Float(i) * 0.9 - 0.9 + Float(f % 2) * 0.08 - 0.04,
                    0.28 + Float(f / 2) * 0.06,
                    2.2 + Float(f % 2) * 0.06 - 0.03
                )
                root.addChildNode(fruit)
            }
        }
    }

    /// Soft wash-rack brush shelf (HT barn-yard detail)
    private static func addWashBrushShelf(to root: SCNNode, at p: SCNVector3) {
        let shelf = SCNNode(geometry: SCNBox(width: 1.2, height: 0.08, length: 0.35, chamferRadius: 0.02))
        shelf.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        shelf.position = p + SCNVector3(-1.4, 1.35, 0.2)
        shelf.castsShadow = true
        root.addChildNode(shelf)
        for i in 0..<4 {
            let brush = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 0.35))
            brush.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            brush.position = p + SCNVector3(-1.75 + Float(i) * 0.25, 1.55, 0.2)
            root.addChildNode(brush)
            let bristles = SCNNode(geometry: SCNCylinder(radius: 0.07, height: 0.12))
            bristles.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.8)
            bristles.position = p + SCNVector3(-1.75 + Float(i) * 0.25, 1.72, 0.2)
            root.addChildNode(bristles)
        }
    }

    /// Soft lawn stepping stones (HT homestead path)
    private static func addLawnSteppingStones(to root: SCNNode, at p: SCNVector3) {
        for i in 0..<6 {
            let stone = SCNNode(geometry: SCNCylinder(radius: CGFloat(0.28 + Float(i % 3) * 0.05), height: 0.06))
            stone.geometry?.firstMaterial = Materials3D.matte(RanchPalette.stone, roughness: 0.92)
            stone.position = p + SCNVector3(Float(i) * 0.7 - 1.5, 0.03, Float(i % 2) * 0.25 - 2.0)
            stone.eulerAngles.y = Float(i) * 0.4
            root.addChildNode(stone)
        }
    }

    /// Soft beach dock planks (HT shore)
    private static func addBeachDock(to root: SCNNode, at p: SCNVector3) {
        let dock = SCNNode(geometry: SCNBox(width: 1.4, height: 0.12, length: 4.5, chamferRadius: 0.03))
        dock.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        dock.position = p + SCNVector3(0, 0.18, 5.5)
        dock.castsShadow = true
        root.addChildNode(dock)
        for z: Float in [4.0, 5.5, 7.0] {
            for x: Float in [-0.55, 0.55] {
                let pil = SCNNode(geometry: SCNCylinder(radius: 0.08, height: 0.7))
                pil.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
                pil.position = p + SCNVector3(x, 0.05, z)
                root.addChildNode(pil)
            }
        }
    }

    /// Soft plaza fountain (HT town center)
    private static func addPlazaFountain(to root: SCNNode, at p: SCNVector3) {
        let base = SCNNode(geometry: SCNCylinder(radius: 1.4, height: 0.35))
        base.geometry?.firstMaterial = Materials3D.matte(RanchPalette.stone, roughness: 0.9)
        base.position = p + SCNVector3(0, 0.18, 0)
        base.castsShadow = true
        root.addChildNode(base)
        let pool = SCNNode(geometry: SCNCylinder(radius: 1.15, height: 0.12))
        pool.geometry?.firstMaterial = Materials3D.water()
        pool.position = p + SCNVector3(0, 0.38, 0)
        root.addChildNode(pool)
        let stem = SCNNode(geometry: SCNCylinder(radius: 0.18, height: 1.0))
        stem.geometry?.firstMaterial = Materials3D.matte(RanchPalette.stone, roughness: 0.88)
        stem.position = p + SCNVector3(0, 0.85, 0)
        root.addChildNode(stem)
        let bowl = SCNNode(geometry: SCNCylinder(radius: 0.55, height: 0.15))
        bowl.geometry?.firstMaterial = Materials3D.matte(RanchPalette.stone, roughness: 0.88)
        bowl.position = p + SCNVector3(0, 1.4, 0)
        root.addChildNode(bowl)
        let topWater = SCNNode(geometry: SCNCylinder(radius: 0.42, height: 0.05))
        topWater.geometry?.firstMaterial = Materials3D.water()
        topWater.position = p + SCNVector3(0, 1.48, 0)
        root.addChildNode(topWater)
    }

    /// Soft meadow path lanterns (HT wild meadow)
    private static func addMeadowLanterns(to root: SCNNode, at p: SCNVector3) {
        for i in 0..<3 {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.05, height: 1.5))
            post.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            post.position = p + SCNVector3(Float(i) * 2.2 - 2.2, 0.75, -1.5)
            post.castsShadow = true
            root.addChildNode(post)
            let lamp = SCNNode(geometry: SCNBox(width: 0.22, height: 0.28, length: 0.22, chamferRadius: 0.03))
            lamp.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.45)
            lamp.position = p + SCNVector3(Float(i) * 2.2 - 2.2, 1.6, -1.5)
            root.addChildNode(lamp)
        }
    }

    /// Soft race finish banner cloth (HT track)
    private static func addRaceBanner(to root: SCNNode, at p: SCNVector3) {
        let cloth = SCNNode(geometry: SCNBox(width: 7.5, height: 0.55, length: 0.06, chamferRadius: 0.01))
        cloth.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.7)
        cloth.position = p + SCNVector3(0, 2.55, -3.5)
        root.addChildNode(cloth)
        let text = SCNText(string: "FINISH", extrusionDepth: 0.02)
        text.font = UIFont(name: "Georgia-Bold", size: 0.28) ?? .systemFont(ofSize: 0.28, weight: .bold)
        text.firstMaterial = Materials3D.satin(RanchPalette.terracotta, roughness: 0.5)
        let label = SCNNode(geometry: text)
        let (bmin, bmax) = label.boundingBox
        label.pivot = SCNMatrix4MakeTranslation((bmin.x + bmax.x) / 2, bmin.y, 0)
        label.position = p + SCNVector3(0, 2.4, -3.46)
        root.addChildNode(label)
    }

    /// Soft garden compost heap (HT plot edge)
    private static func addGardenCompost(to root: SCNNode, at p: SCNVector3) {
        let bin = SCNNode(geometry: SCNBox(width: 1.4, height: 0.7, length: 1.0, chamferRadius: 0.05))
        bin.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        bin.position = p + SCNVector3(3.8, 0.35, -2.8)
        bin.castsShadow = true
        root.addChildNode(bin)
        let heap = SCNNode(geometry: SCNSphere(radius: 0.55))
        heap.geometry?.firstMaterial = Materials3D.matte(RanchPalette.dirt, roughness: 0.95)
        heap.scale = SCNVector3(1.2, 0.55, 1.0)
        heap.position = p + SCNVector3(3.8, 0.75, -2.8)
        root.addChildNode(heap)
    }

    /// Soft window flower boxes on house (HT homestead)
    private static func addHouseWindowBoxes(to root: SCNNode, at p: SCNVector3) {
        let plantMat = Materials3D.foliage(RanchPalette.meadow)
        for x: Float in [-1.6, 1.6] {
            let box = SCNNode(geometry: SCNBox(width: 0.9, height: 0.22, length: 0.28, chamferRadius: 0.03))
            box.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
            box.position = p + SCNVector3(x, 1.55, 3.85)
            box.castsShadow = true
            root.addChildNode(box)
            for i in 0..<4 {
                let blade = GeometryKit3D.taperedBlade(
                    width: 0.05, height: CGFloat(0.25 + Float(i % 3) * 0.06),
                    material: plantMat, curve: 0.1
                )
                blade.position = p + SCNVector3(x + Float(i) * 0.18 - 0.27, 1.7, 3.85)
                blade.eulerAngles.y = Float(i) * 0.5
                root.addChildNode(blade)
            }
        }
    }

    /// Soft jump course brush boxes (HT arena fill)
    private static func addJumpBrushBoxes(to root: SCNNode, at p: SCNVector3) {
        let plantMat = Materials3D.foliage(RanchPalette.sage)
        for (ox, oz) in [(-2.5, -1.5), (0.5, 0.8), (2.8, -0.6)] as [(Float, Float)] {
            let box = SCNNode(geometry: SCNBox(width: 1.0, height: 0.35, length: 0.45, chamferRadius: 0.04))
            box.geometry?.firstMaterial = Materials3D.wood(RanchPalette.cream)
            box.position = p + SCNVector3(ox, 0.2, oz + 0.85)
            box.castsShadow = true
            root.addChildNode(box)
            for i in 0..<5 {
                let blade = GeometryKit3D.taperedBlade(
                    width: 0.06, height: CGFloat(0.4 + Float(i % 3) * 0.08),
                    material: plantMat, curve: 0.12
                )
                blade.position = p + SCNVector3(ox + Float(i) * 0.15 - 0.3, 0.4, oz + 0.85)
                blade.eulerAngles.y = Float(i) * 0.6
                root.addChildNode(blade)
            }
        }
    }

    /// Soft forest mushrooms (HT undergrowth)
    private static func addForestMushrooms(to root: SCNNode, at p: SCNVector3) {
        let capMat = Materials3D.satin(RanchPalette.ochre, roughness: 0.7)
        let stemMat = Materials3D.satin(RanchPalette.cream, roughness: 0.8)
        for i in 0..<8 {
            let a = Float(i) * 0.85
            let stem = SCNNode(geometry: SCNCylinder(radius: CGFloat(0.04 + Float(i % 3) * 0.015), height: CGFloat(0.18 + Float(i % 4) * 0.06)))
            stem.geometry?.firstMaterial = stemMat
            stem.position = p + SCNVector3(cos(a) * 2.2, 0.12, sin(a) * 1.8 - 1.5)
            root.addChildNode(stem)
            let cap = SCNNode(geometry: SCNSphere(radius: CGFloat(0.1 + Float(i % 3) * 0.04)))
            cap.geometry?.firstMaterial = capMat
            cap.scale = SCNVector3(1.3, 0.45, 1.3)
            cap.position = p + SCNVector3(cos(a) * 2.2, 0.22 + Float(i % 4) * 0.04, sin(a) * 1.8 - 1.5)
            root.addChildNode(cap)
        }
    }

    /// Soft barn exterior loft ladder (HT apron)
    private static func addBarnExteriorLadder(to root: SCNNode, at p: SCNVector3) {
        for x: Float in [-0.25, 0.25] {
            let rail = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 3.2))
            rail.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
            rail.position = p + SCNVector3(x + 5.8, 1.6, 6.8)
            rail.eulerAngles.x = -0.25
            rail.castsShadow = true
            root.addChildNode(rail)
        }
        for i in 0..<7 {
            let rung = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 0.55))
            rung.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            rung.eulerAngles.z = Float.pi / 2
            let t = Float(i) / 6
            rung.position = p + SCNVector3(5.8, 0.35 + t * 2.6, 6.8 - t * 0.7)
            root.addChildNode(rung)
        }
    }

    /// Soft meadow stone sitting ring (HT picnic circle)
    private static func addMeadowStoneRing(to root: SCNNode, at p: SCNVector3) {
        for i in 0..<7 {
            let a = Float(i) / 7 * (.pi * 2)
            let stone = SCNNode(geometry: SCNSphere(radius: CGFloat(0.28 + Float(i % 3) * 0.06)))
            stone.geometry?.firstMaterial = Materials3D.matte(RanchPalette.stone, roughness: 0.92)
            stone.scale = SCNVector3(1.2, 0.55, 1.0)
            stone.position = p + SCNVector3(cos(a) * 1.8, 0.12, sin(a) * 1.8 - 0.5)
            stone.castsShadow = true
            root.addChildNode(stone)
        }
    }

    /// Soft flower boxes under town shop windows (HT street life)
    private static func addTownFlowerBoxes(to root: SCNNode) {
        let shops: [WorldPlace] = [.maryTreats, .garyTack, .rayBoutique, .markEquipment]
        let plantMat = Materials3D.foliage(RanchPalette.meadow)
        for place in shops {
            let p = WorldCoords3D.place(place)
            let box = SCNNode(geometry: SCNBox(width: 1.1, height: 0.2, length: 0.3, chamferRadius: 0.03))
            box.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
            box.position = p + SCNVector3(0.9, 1.35, 2.05)
            box.castsShadow = true
            root.addChildNode(box)
            for i in 0..<4 {
                let blade = GeometryKit3D.taperedBlade(
                    width: 0.05, height: CGFloat(0.22 + Float(i % 3) * 0.05),
                    material: plantMat, curve: 0.1
                )
                blade.position = p + SCNVector3(0.55 + Float(i) * 0.2, 1.5, 2.05)
                blade.eulerAngles.y = Float(i) * 0.5
                root.addChildNode(blade)
            }
        }
    }

    /// Soft pasture manure fork leaned on fence (HT paddock tool)
    private static func addPastureManureFork(to root: SCNNode, at p: SCNVector3) {
        let handle = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 1.5))
        handle.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        handle.position = p + SCNVector3(5.5, 0.75, 0.5)
        handle.eulerAngles.x = -0.4
        handle.castsShadow = true
        root.addChildNode(handle)
        let head = SCNNode(geometry: SCNBox(width: 0.35, height: 0.06, length: 0.2, chamferRadius: 0.02))
        head.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.45)
        head.position = p + SCNVector3(5.5, 0.2, 0.9)
        root.addChildNode(head)
        for i in 0..<4 {
            let tine = SCNNode(geometry: SCNCylinder(radius: 0.012, height: 0.25))
            tine.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.45)
            tine.position = p + SCNVector3(5.35 + Float(i) * 0.1, 0.08, 1.0)
            root.addChildNode(tine)
        }
    }

    /// Soft flower ring around well curb (HT homestead)
    private static func addWellFlowerRing(to root: SCNNode, at p: SCNVector3) {
        let plantMat = Materials3D.foliage(RanchPalette.meadow)
        for i in 0..<10 {
            let a = Float(i) / 10 * (.pi * 2)
            let blade = GeometryKit3D.taperedBlade(
                width: 0.06, height: CGFloat(0.28 + Float(i % 4) * 0.06),
                material: plantMat, curve: 0.12
            )
            blade.position = p + SCNVector3(cos(a) * 1.15, 0.05, sin(a) * 1.15)
            blade.eulerAngles.y = a
            root.addChildNode(blade)
        }
    }

    /// Soft dressage center X (HT arena mark)
    private static func addDressageCenterX(to root: SCNNode, at p: SCNVector3) {
        for ang: Float in [0.25 * .pi, -0.25 * .pi] {
            let bar = SCNNode(geometry: SCNBox(width: 1.6, height: 0.04, length: 0.18, chamferRadius: 0.02))
            bar.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.7)
            bar.position = p + SCNVector3(0, 0.04, 0)
            bar.eulerAngles.y = ang
            root.addChildNode(bar)
        }
    }

    /// Soft barrel-entry cones (HT arena chute mouth)
    private static func addBarrelEntryCones(to root: SCNNode, at p: SCNVector3) {
        for x: Float in [-2.4, 2.4] {
            let cone = SCNNode(geometry: SCNCone(topRadius: 0.05, bottomRadius: 0.22, height: 0.55))
            cone.geometry?.firstMaterial = Materials3D.satin(RanchPalette.terracotta, roughness: 0.65)
            cone.position = p + SCNVector3(x, 0.28, 7.2)
            cone.castsShadow = true
            root.addChildNode(cone)
        }
    }

    /// Soft orchard watering can (HT harvest prop)
    private static func addOrchardWateringCan(to root: SCNNode, at p: SCNVector3) {
        let body = SCNNode(geometry: SCNCylinder(radius: 0.22, height: 0.35))
        body.geometry?.firstMaterial = Materials3D.satin(RanchPalette.accent, roughness: 0.45, metalness: 0.25)
        body.position = p + SCNVector3(-2.2, 0.22, 2.0)
        body.castsShadow = true
        root.addChildNode(body)
        let spout = SCNNode(geometry: SCNCylinder(radius: 0.035, height: 0.4))
        spout.geometry?.firstMaterial = Materials3D.satin(RanchPalette.accent, roughness: 0.45, metalness: 0.25)
        spout.eulerAngles.z = -0.7
        spout.position = p + SCNVector3(-1.95, 0.35, 2.0)
        root.addChildNode(spout)
        let handle = SCNNode(geometry: SCNTorus(ringRadius: 0.16, pipeRadius: 0.025))
        handle.geometry?.firstMaterial = Materials3D.satin(RanchPalette.bark, roughness: 0.6)
        handle.eulerAngles.x = Float.pi / 2
        handle.position = p + SCNVector3(-2.2, 0.42, 2.0)
        root.addChildNode(handle)
    }

    /// Soft beach rope posts (HT shore)
    private static func addBeachRopePosts(to root: SCNNode, at p: SCNVector3) {
        for i in 0..<4 {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.07, height: 1.1))
            post.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            post.position = p + SCNVector3(Float(i) * 1.4 - 2.1, 0.55, 3.2)
            post.castsShadow = true
            root.addChildNode(post)
        }
        for i in 0..<3 {
            let rope = SCNNode(geometry: SCNCylinder(radius: 0.025, height: 1.35))
            rope.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.8)
            rope.eulerAngles.z = Float.pi / 2
            rope.position = p + SCNVector3(Float(i) * 1.4 - 1.4, 0.95, 3.2)
            root.addChildNode(rope)
        }
    }

    /// Soft race starting stall boxes (HT track)
    private static func addRaceStartBoxes(to root: SCNNode, at p: SCNVector3) {
        for i in 0..<4 {
            let stall = SCNNode(geometry: SCNBox(width: 1.6, height: 1.1, length: 0.12, chamferRadius: 0.02))
            stall.geometry?.firstMaterial = Materials3D.wood(RanchPalette.cream)
            stall.position = p + SCNVector3(Float(i) * 2.0 - 3.0, 0.55, -5.2)
            stall.castsShadow = true
            root.addChildNode(stall)
            let side = SCNNode(geometry: SCNBox(width: 0.1, height: 1.1, length: 2.2, chamferRadius: 0.02))
            side.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
            side.position = p + SCNVector3(Float(i) * 2.0 - 3.8, 0.55, -4.2)
            root.addChildNode(side)
        }
    }

    /// Soft lawn bird feeder (HT homestead)
    private static func addLawnBirdFeeder(to root: SCNNode, at p: SCNVector3) {
        let pole = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 1.6))
        pole.geometry?.firstMaterial = Materials3D.wood()
        pole.position = p + SCNVector3(-2.0, 0.8, 1.5)
        pole.castsShadow = true
        root.addChildNode(pole)
        let tray = SCNNode(geometry: SCNCylinder(radius: 0.28, height: 0.08))
        tray.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        tray.position = p + SCNVector3(-2.0, 1.55, 1.5)
        root.addChildNode(tray)
        let roof = SCNNode(geometry: SCNCone(topRadius: 0.02, bottomRadius: 0.35, height: 0.25))
        roof.geometry?.firstMaterial = Materials3D.shingles()
        roof.position = p + SCNVector3(-2.0, 1.85, 1.5)
        root.addChildNode(roof)
    }

    /// Soft forest campfire ring (HT clearing)
    private static func addForestCampfire(to root: SCNNode, at p: SCNVector3) {
        for i in 0..<6 {
            let a = Float(i) / 6 * (.pi * 2)
            let stone = SCNNode(geometry: SCNSphere(radius: CGFloat(0.18 + Float(i % 2) * 0.05)))
            stone.geometry?.firstMaterial = Materials3D.matte(RanchPalette.stone, roughness: 0.92)
            stone.scale = SCNVector3(1.2, 0.55, 1.0)
            stone.position = p + SCNVector3(cos(a) * 0.85 + 4.5, 0.1, sin(a) * 0.85 + 3.0)
            stone.castsShadow = true
            root.addChildNode(stone)
        }
        for i in 0..<4 {
            let log = SCNNode(geometry: SCNCylinder(radius: 0.08, height: 0.7))
            log.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            log.eulerAngles.z = Float.pi / 2
            log.eulerAngles.y = Float(i) * 0.8
            log.position = p + SCNVector3(4.5, 0.12, 3.0)
            root.addChildNode(log)
        }
    }

    /// Soft wash soap / sponge shelf (HT wash rack)
    private static func addWashSoapShelf(to root: SCNNode, at p: SCNVector3) {
        let shelf = SCNNode(geometry: SCNBox(width: 0.9, height: 0.08, length: 0.3, chamferRadius: 0.02))
        shelf.geometry?.firstMaterial = Materials3D.wood(RanchPalette.cream)
        shelf.position = p + SCNVector3(1.5, 1.2, 0.3)
        shelf.castsShadow = true
        root.addChildNode(shelf)
        for i in 0..<3 {
            let soap = SCNNode(geometry: SCNBox(width: 0.14, height: 0.1, length: 0.1, chamferRadius: 0.02))
            soap.geometry?.firstMaterial = Materials3D.satin(
                [RanchPalette.cream, RanchPalette.ochre, RanchPalette.sage][i],
                roughness: 0.6
            )
            soap.position = p + SCNVector3(1.25 + Float(i) * 0.22, 1.32, 0.3)
            root.addChildNode(soap)
        }
        let sponge = SCNNode(geometry: SCNSphere(radius: 0.1))
        sponge.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.85)
        sponge.scale = SCNVector3(1.2, 0.7, 1.0)
        sponge.position = p + SCNVector3(1.85, 1.35, 0.3)
        root.addChildNode(sponge)
    }

    /// Soft plaza lamp posts (HT town night-ready)
    private static func addPlazaLamps(to root: SCNNode, at p: SCNVector3) {
        for i in 0..<4 {
            let a = Float(i) / 4 * (.pi * 2) + 0.4
            let post = SCNNode(geometry: SCNCylinder(radius: 0.06, height: 2.6))
            post.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.5, metalness: 0.3)
            post.position = p + SCNVector3(cos(a) * 5.8, 1.3, sin(a) * 5.8)
            post.castsShadow = true
            root.addChildNode(post)
            let lamp = SCNNode(geometry: SCNSphere(radius: 0.18))
            lamp.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.3)
            lamp.position = p + SCNVector3(cos(a) * 5.8, 2.7, sin(a) * 5.8)
            root.addChildNode(lamp)
        }
    }

    /// Soft pasture shade awning (HT paddock shelter)
    private static func addPastureShadeAwning(to root: SCNNode, at p: SCNVector3) {
        for x: Float in [-1.8, 1.8] {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.1, height: 2.2))
            post.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            post.position = p + SCNVector3(x - 6.0, 1.1, -3.5)
            post.castsShadow = true
            root.addChildNode(post)
        }
        let roof = SCNNode(geometry: SCNBox(width: 4.2, height: 0.1, length: 2.8, chamferRadius: 0.03))
        roof.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.75)
        roof.position = p + SCNVector3(-6.0, 2.25, -3.5)
        roof.eulerAngles.x = -0.12
        root.addChildNode(roof)
    }

    /// Soft jump number plaques (HT course markers)
    private static func addJumpNumberPlaques(to root: SCNNode, at p: SCNVector3) {
        let nums = ["1", "2", "3"]
        let spots: [(Float, Float)] = [(-2.5, -1.5), (0.5, 0.8), (2.8, -0.6)]
        for (i, spot) in spots.enumerated() {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.05, height: 0.9))
            post.geometry?.firstMaterial = Materials3D.wood(RanchPalette.cream)
            post.position = p + SCNVector3(spot.0 - 1.6, 0.45, spot.1)
            root.addChildNode(post)
            let text = SCNText(string: nums[i], extrusionDepth: 0.02)
            text.font = UIFont(name: "Georgia-Bold", size: 0.28) ?? .systemFont(ofSize: 0.28, weight: .bold)
            text.firstMaterial = Materials3D.satin(RanchPalette.hudInk, roughness: 0.5)
            let label = SCNNode(geometry: text)
            let (bmin, bmax) = label.boundingBox
            label.pivot = SCNMatrix4MakeTranslation((bmin.x + bmax.x) / 2, bmin.y, 0)
            label.position = p + SCNVector3(spot.0 - 1.6, 0.85, spot.1)
            root.addChildNode(label)
        }
    }

    /// Soft meadow butterfly bush (HT wild meadow color)
    private static func addMeadowButterflyBush(to root: SCNNode, at p: SCNVector3) {
        let plantMat = Materials3D.foliage(RanchPalette.sage)
        let flowerMat = Materials3D.satin(
            UIColor(red: 0.55, green: 0.35, blue: 0.72, alpha: 1),
            roughness: 0.55
        )
        for i in 0..<12 {
            let a = Float(i) * 0.55
            let blade = GeometryKit3D.taperedBlade(
                width: 0.08, height: CGFloat(0.55 + Float(i % 4) * 0.1),
                material: plantMat, curve: 0.14
            )
            blade.position = p + SCNVector3(cos(a) * 0.6 - 3.0, 0.05, sin(a) * 0.6 + 2.5)
            blade.eulerAngles.y = a
            root.addChildNode(blade)
            let bloom = SCNNode(geometry: SCNSphere(radius: 0.06))
            bloom.geometry?.firstMaterial = flowerMat
            bloom.position = p + SCNVector3(cos(a) * 0.55 - 3.0, 0.5 + Float(i % 3) * 0.1, sin(a) * 0.55 + 2.5)
            root.addChildNode(bloom)
        }
    }

    /// Soft barn straw cart (HT apron)
    private static func addBarnStrawCart(to root: SCNNode, at p: SCNVector3) {
        let bed = SCNNode(geometry: SCNBox(width: 1.6, height: 0.35, length: 0.9, chamferRadius: 0.04))
        bed.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        bed.position = p + SCNVector3(-6.5, 0.55, 3.5)
        bed.castsShadow = true
        root.addChildNode(bed)
        for x: Float in [-0.5, 0.5] {
            let wheel = SCNNode(geometry: SCNTorus(ringRadius: 0.28, pipeRadius: 0.04))
            wheel.geometry?.firstMaterial = Materials3D.satin(RanchPalette.bark, roughness: 0.65)
            wheel.eulerAngles.y = Float.pi / 2
            wheel.position = p + SCNVector3(-6.5 + x, 0.28, 3.5)
            root.addChildNode(wheel)
        }
        let hay = SCNNode(geometry: SCNBox(width: 1.3, height: 0.4, length: 0.7, chamferRadius: 0.05))
        hay.geometry?.firstMaterial = Materials3D.hay()
        hay.position = p + SCNVector3(-6.5, 0.9, 3.5)
        root.addChildNode(hay)
    }

    /// Soft porch rocking chair (HT homestead)
    private static func addHousePorchChair(to root: SCNNode, at p: SCNVector3) {
        let seat = SCNNode(geometry: SCNBox(width: 0.7, height: 0.1, length: 0.65, chamferRadius: 0.03))
        seat.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        seat.position = p + SCNVector3(-1.4, 0.55, 4.6)
        seat.castsShadow = true
        root.addChildNode(seat)
        let back = SCNNode(geometry: SCNBox(width: 0.7, height: 0.7, length: 0.08, chamferRadius: 0.02))
        back.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        back.position = p + SCNVector3(-1.4, 0.95, 4.9)
        back.eulerAngles.x = -0.15
        root.addChildNode(back)
        for x: Float in [-0.28, 0.28] {
            let leg = SCNNode(geometry: SCNCylinder(radius: 0.035, height: 0.5))
            leg.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            leg.position = p + SCNVector3(-1.4 + x, 0.25, 4.55)
            root.addChildNode(leg)
        }
    }

    /// Soft rain barrel by house (HT homestead)
    private static func addHouseRainBarrel(to root: SCNNode, at p: SCNVector3) {
        let barrel = SCNNode(geometry: SCNCylinder(radius: 0.4, height: 0.95))
        barrel.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        barrel.position = p + SCNVector3(3.2, 0.48, -2.5)
        barrel.castsShadow = true
        root.addChildNode(barrel)
        let rim = SCNNode(geometry: SCNTorus(ringRadius: 0.4, pipeRadius: 0.03))
        rim.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.35)
        rim.position = p + SCNVector3(3.2, 0.9, -2.5)
        root.addChildNode(rim)
        let water = SCNNode(geometry: SCNCylinder(radius: 0.32, height: 0.06))
        water.geometry?.firstMaterial = Materials3D.water()
        water.position = p + SCNVector3(3.2, 0.88, -2.5)
        root.addChildNode(water)
    }

    /// Soft dressage long-side mirrors (HT arena)
    private static func addDressageMirrors(to root: SCNNode, at p: SCNVector3) {
        for z: Float in [-3.5, 0, 3.5] {
            let frame = SCNNode(geometry: SCNBox(width: 0.12, height: 1.6, length: 1.8, chamferRadius: 0.03))
            frame.geometry?.firstMaterial = Materials3D.wood(RanchPalette.cream)
            frame.position = p + SCNVector3(-5.6, 0.9, z)
            frame.castsShadow = true
            root.addChildNode(frame)
            let glass = SCNNode(geometry: SCNBox(width: 0.04, height: 1.4, length: 1.55, chamferRadius: 0.01))
            glass.geometry?.firstMaterial = Materials3D.satin(
                UIColor(red: 0.7, green: 0.82, blue: 0.92, alpha: 0.55),
                roughness: 0.15, metalness: 0.2
            )
            glass.position = p + SCNVector3(-5.52, 0.9, z)
            root.addChildNode(glass)
        }
    }

    /// Soft beach umbrella (HT shore)
    private static func addBeachUmbrella(to root: SCNNode, at p: SCNVector3) {
        let pole = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 2.2))
        pole.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        pole.position = p + SCNVector3(-2.5, 1.1, 2.0)
        pole.castsShadow = true
        root.addChildNode(pole)
        let canopy = SCNNode(geometry: SCNCone(topRadius: 0.05, bottomRadius: 1.1, height: 0.45))
        canopy.geometry?.firstMaterial = Materials3D.satin(RanchPalette.terracotta, roughness: 0.65)
        canopy.position = p + SCNVector3(-2.5, 2.25, 2.0)
        root.addChildNode(canopy)
    }

    /// Soft orchard crate stack (HT harvest)
    private static func addOrchardCrateStack(to root: SCNNode, at p: SCNVector3) {
        for i in 0..<4 {
            let crate = SCNNode(geometry: SCNBox(
                width: CGFloat(0.7 - Float(i / 2) * 0.05),
                height: 0.35,
                length: 0.55,
                chamferRadius: 0.03
            ))
            crate.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
            crate.position = p + SCNVector3(2.4 + Float(i % 2) * 0.75, 0.2 + Float(i / 2) * 0.38, 1.5)
            crate.castsShadow = true
            root.addChildNode(crate)
        }
    }

    /// Soft jump judge booth (HT arena apron)
    private static func addJumpJudgeBooth(to root: SCNNode, at p: SCNVector3) {
        let desk = SCNNode(geometry: SCNBox(width: 1.4, height: 0.9, length: 0.7, chamferRadius: 0.04))
        desk.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        desk.position = p + SCNVector3(-5.5, 0.45, 4.5)
        desk.castsShadow = true
        root.addChildNode(desk)
        let canopy = SCNNode(geometry: SCNBox(width: 1.6, height: 0.08, length: 1.0, chamferRadius: 0.02))
        canopy.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.7)
        canopy.position = p + SCNVector3(-5.5, 1.5, 4.5)
        root.addChildNode(canopy)
        for x: Float in [-0.65, 0.65] {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.05, height: 1.5))
            post.geometry?.firstMaterial = Materials3D.wood()
            post.position = p + SCNVector3(-5.5 + x, 0.75, 4.5)
            root.addChildNode(post)
        }
    }

    /// Soft wash buckets (HT wash rack)
    private static func addWashBuckets(to root: SCNNode, at p: SCNVector3) {
        for i in 0..<3 {
            let bucket = SCNNode(geometry: SCNCylinder(radius: CGFloat(0.22 + Float(i % 2) * 0.04), height: 0.35))
            bucket.geometry?.firstMaterial = Materials3D.satin(
                [RanchPalette.terracotta, RanchPalette.accent, RanchPalette.ochre][i],
                roughness: 0.55
            )
            bucket.position = p + SCNVector3(Float(i) * 0.6 - 0.6, 0.2, -1.4)
            bucket.castsShadow = true
            root.addChildNode(bucket)
        }
    }

    /// Soft forest path lanterns (HT trail)
    private static func addForestPathLanterns(to root: SCNNode, at p: SCNVector3) {
        for i in 0..<4 {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.05, height: 1.4))
            post.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            post.position = p + SCNVector3(Float(i) * 2.5 - 3.5, 0.7, -5.0)
            post.castsShadow = true
            root.addChildNode(post)
            let lamp = SCNNode(geometry: SCNBox(width: 0.2, height: 0.25, length: 0.2, chamferRadius: 0.03))
            lamp.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.45)
            lamp.position = p + SCNVector3(Float(i) * 2.5 - 3.5, 1.5, -5.0)
            root.addChildNode(lamp)
        }
    }

    /// Soft race furlong markers (HT track)
    private static func addRaceDistanceMarkers(to root: SCNNode, at p: SCNVector3) {
        let labels = ["1/4", "1/2", "3/4"]
        for (i, title) in labels.enumerated() {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.06, height: 1.3))
            post.geometry?.firstMaterial = Materials3D.wood(RanchPalette.cream)
            post.position = p + SCNVector3(5.5, 0.65, Float(i) * 2.5 - 2.0)
            post.castsShadow = true
            root.addChildNode(post)
            let text = SCNText(string: title, extrusionDepth: 0.02)
            text.font = UIFont(name: "Georgia-Bold", size: 0.18) ?? .systemFont(ofSize: 0.18, weight: .bold)
            text.firstMaterial = Materials3D.satin(RanchPalette.hudInk, roughness: 0.5)
            let label = SCNNode(geometry: text)
            let (bmin, bmax) = label.boundingBox
            label.pivot = SCNMatrix4MakeTranslation((bmin.x + bmax.x) / 2, bmin.y, 0)
            label.position = p + SCNVector3(5.5, 1.2, Float(i) * 2.5 - 2.0)
            root.addChildNode(label)
        }
    }

    /// Soft pasture hanging hay net (HT paddock)
    private static func addPastureHayNet(to root: SCNNode, at p: SCNVector3) {
        let post = SCNNode(geometry: SCNCylinder(radius: 0.09, height: 2.0))
        post.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        post.position = p + SCNVector3(6.5, 1.0, 1.5)
        post.castsShadow = true
        root.addChildNode(post)
        let net = SCNNode(geometry: SCNSphere(radius: 0.45))
        net.geometry?.firstMaterial = Materials3D.hay()
        net.scale = SCNVector3(0.85, 1.1, 0.85)
        net.position = p + SCNVector3(6.5, 1.4, 1.5)
        root.addChildNode(net)
        let rope = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 0.5))
        rope.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.8)
        rope.position = p + SCNVector3(6.5, 1.85, 1.5)
        root.addChildNode(rope)
    }

    /// Soft plaza corner planters (HT town)
    private static func addPlazaPlanters(to root: SCNNode, at p: SCNVector3) {
        let plantMat = Materials3D.foliage(RanchPalette.meadow)
        for i in 0..<4 {
            let a = Float(i) / 4 * (.pi * 2) + 0.8
            let pot = SCNNode(geometry: SCNCylinder(radius: 0.35, height: 0.5))
            pot.geometry?.firstMaterial = Materials3D.matte(RanchPalette.terracotta, roughness: 0.9)
            pot.position = p + SCNVector3(cos(a) * 6.5, 0.25, sin(a) * 6.5)
            pot.castsShadow = true
            root.addChildNode(pot)
            for b in 0..<5 {
                let blade = GeometryKit3D.taperedBlade(
                    width: 0.07, height: CGFloat(0.45 + Float(b) * 0.06),
                    material: plantMat, curve: 0.12
                )
                blade.position = p + SCNVector3(cos(a) * 6.5, 0.5, sin(a) * 6.5)
                blade.eulerAngles.y = Float(b) * 0.7
                root.addChildNode(blade)
            }
        }
    }

    /// Soft dressage corner flags (HT arena)
    private static func addDressageCornerFlags(to root: SCNNode, at p: SCNVector3) {
        let offsets: [(Float, Float)] = [(-5.2, -5.2), (5.2, -5.2), (-5.2, 5.2), (5.2, 5.2)]
        for (i, o) in offsets.enumerated() {
            let pole = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 1.8))
            pole.geometry?.firstMaterial = Materials3D.wood(RanchPalette.cream)
            pole.position = p + SCNVector3(o.0, 0.9, o.1)
            pole.castsShadow = true
            root.addChildNode(pole)
            let flag = SCNNode(geometry: SCNBox(width: 0.55, height: 0.35, length: 0.03, chamferRadius: 0.01))
            flag.geometry?.firstMaterial = Materials3D.satin(
                [RanchPalette.accent, RanchPalette.terracotta, RanchPalette.ochre, RanchPalette.meadow][i],
                roughness: 0.55
            )
            flag.position = p + SCNVector3(o.0 + 0.28, 1.55, o.1)
            root.addChildNode(flag)
        }
    }

    /// Soft garden bean trellis (HT plots)
    private static func addGardenTrellis(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for x in [-1.2, 1.2] as [Float] {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.06, height: 1.6))
            post.geometry?.firstMaterial = wood
            post.position = p + SCNVector3(x, 0.8, -2.8)
            post.castsShadow = true
            root.addChildNode(post)
        }
        for row in 0..<4 {
            let rail = SCNNode(geometry: SCNBox(width: 2.6, height: 0.04, length: 0.04, chamferRadius: 0))
            rail.geometry?.firstMaterial = wood
            rail.position = p + SCNVector3(0, 0.35 + Float(row) * 0.35, -2.8)
            root.addChildNode(rail)
        }
        let vineMat = Materials3D.foliage(RanchPalette.sage)
        for i in 0..<8 {
            let blade = GeometryKit3D.taperedBlade(
                width: 0.08, height: CGFloat(0.5 + Float(i % 3) * 0.12),
                material: vineMat, curve: 0.18
            )
            blade.position = p + SCNVector3(Float(i) * 0.32 - 1.1, 0.6 + Float(i % 4) * 0.15, -2.75)
            blade.eulerAngles.y = Float(i) * 0.4
            root.addChildNode(blade)
        }
    }

    /// Soft barn grit / mineral box (HT aisle apron)
    private static func addBarnGritBox(to root: SCNNode, at p: SCNVector3) {
        let box = SCNNode(geometry: SCNBox(width: 0.7, height: 0.35, length: 0.5, chamferRadius: 0.02))
        box.geometry?.firstMaterial = Materials3D.wood(RanchPalette.wood)
        box.position = p + SCNVector3(4.2, 0.18, 3.5)
        box.castsShadow = true
        root.addChildNode(box)
        let grit = SCNNode(geometry: SCNBox(width: 0.55, height: 0.08, length: 0.35, chamferRadius: 0.01))
        grit.geometry?.firstMaterial = Materials3D.matte(RanchPalette.sand, roughness: 0.95)
        grit.position = p + SCNVector3(4.2, 0.38, 3.5)
        root.addChildNode(grit)
        let scoop = SCNNode(geometry: SCNCylinder(radius: 0.08, height: 0.35))
        scoop.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.35)
        scoop.eulerAngles.z = .pi / 2
        scoop.position = p + SCNVector3(4.55, 0.45, 3.5)
        root.addChildNode(scoop)
    }

    /// Soft barrel timing stand (HT arena apron)
    private static func addBarrelTimingStand(to root: SCNNode, at p: SCNVector3) {
        let desk = SCNNode(geometry: SCNBox(width: 1.2, height: 0.08, length: 0.55, chamferRadius: 0.01))
        desk.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        desk.position = p + SCNVector3(-6.0, 1.0, 0)
        desk.castsShadow = true
        root.addChildNode(desk)
        for x in [-0.5, 0.5] as [Float] {
            let leg = SCNNode(geometry: SCNCylinder(radius: 0.05, height: 1.0))
            leg.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            leg.position = p + SCNVector3(-6.0 + x, 0.5, 0)
            root.addChildNode(leg)
        }
        let clock = SCNNode(geometry: SCNCylinder(radius: 0.22, height: 0.06))
        clock.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.45)
        clock.eulerAngles.x = .pi / 2
        clock.position = p + SCNVector3(-6.0, 1.2, 0)
        root.addChildNode(clock)
        let face = SCNNode(geometry: SCNCylinder(radius: 0.18, height: 0.02))
        face.geometry?.firstMaterial = Materials3D.matte(RanchPalette.hudInk, roughness: 0.7)
        face.eulerAngles.x = .pi / 2
        face.position = p + SCNVector3(-6.0, 1.2, 0.04)
        root.addChildNode(face)
    }

    /// Soft orchard birdhouse (HT grove)
    private static func addOrchardBirdhouse(to root: SCNNode, at p: SCNVector3) {
        let post = SCNNode(geometry: SCNCylinder(radius: 0.07, height: 2.2))
        post.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        post.position = p + SCNVector3(3.5, 1.1, -2.0)
        post.castsShadow = true
        root.addChildNode(post)
        let house = SCNNode(geometry: SCNBox(width: 0.4, height: 0.35, length: 0.35, chamferRadius: 0.02))
        house.geometry?.firstMaterial = Materials3D.wood(RanchPalette.ochre)
        house.position = p + SCNVector3(3.5, 2.2, -2.0)
        root.addChildNode(house)
        let roof = SCNNode(geometry: SCNBox(width: 0.5, height: 0.08, length: 0.45, chamferRadius: 0.01))
        roof.geometry?.firstMaterial = Materials3D.satin(RanchPalette.terracotta, roughness: 0.7)
        roof.eulerAngles.x = 0.25
        roof.position = p + SCNVector3(3.5, 2.45, -2.0)
        root.addChildNode(roof)
        let hole = SCNNode(geometry: SCNSphere(radius: 0.06))
        hole.geometry?.firstMaterial = Materials3D.matte(RanchPalette.hudInk, roughness: 0.9)
        hole.position = p + SCNVector3(3.5, 2.2, -1.82)
        root.addChildNode(hole)
    }

    /// Soft beach oar rack (HT shore)
    private static func addBeachOarRack(to root: SCNNode, at p: SCNVector3) {
        let rail = SCNNode(geometry: SCNBox(width: 1.6, height: 0.08, length: 0.12, chamferRadius: 0.02))
        rail.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        rail.position = p + SCNVector3(-3.5, 0.9, 1.5)
        rail.castsShadow = true
        root.addChildNode(rail)
        for x in [-0.6, 0.6] as [Float] {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.06, height: 1.0))
            post.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            post.position = p + SCNVector3(-3.5 + x, 0.5, 1.5)
            root.addChildNode(post)
        }
        for i in 0..<3 {
            let oar = SCNNode(geometry: SCNCylinder(radius: 0.035, height: 1.8))
            oar.geometry?.firstMaterial = Materials3D.wood(RanchPalette.cream)
            oar.eulerAngles.z = 0.35
            oar.position = p + SCNVector3(-3.5 + Float(i) * 0.35 - 0.35, 1.1, 1.5)
            root.addChildNode(oar)
            let blade = SCNNode(geometry: SCNBox(width: 0.18, height: 0.35, length: 0.04, chamferRadius: 0.01))
            blade.geometry?.firstMaterial = Materials3D.wood(RanchPalette.ochre)
            blade.eulerAngles.z = 0.35
            blade.position = p + SCNVector3(-3.5 + Float(i) * 0.35 - 0.35 + 0.55, 1.75, 1.5)
            root.addChildNode(blade)
        }
    }

    /// Soft wash sponge tray (HT wash rack)
    private static func addWashSpongeTray(to root: SCNNode, at p: SCNVector3) {
        let tray = SCNNode(geometry: SCNBox(width: 0.7, height: 0.08, length: 0.4, chamferRadius: 0.02))
        tray.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        tray.position = p + SCNVector3(1.8, 0.85, -1.2)
        tray.castsShadow = true
        root.addChildNode(tray)
        for i in 0..<3 {
            let sponge = SCNNode(geometry: SCNBox(width: 0.16, height: 0.1, length: 0.12, chamferRadius: 0.03))
            sponge.geometry?.firstMaterial = Materials3D.matte(
                [RanchPalette.ochre, RanchPalette.cream, RanchPalette.meadow][i],
                roughness: 0.95
            )
            sponge.position = p + SCNVector3(1.55 + Float(i) * 0.2, 0.95, -1.2)
            root.addChildNode(sponge)
        }
    }

    /// Soft pasture hitching rail (HT paddock)
    private static func addPastureHitchRail(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for x in [-1.4, 1.4] as [Float] {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.09, height: 1.3))
            post.geometry?.firstMaterial = wood
            post.position = p + SCNVector3(x - 7.5, 0.65, 3.0)
            post.castsShadow = true
            root.addChildNode(post)
        }
        let rail = SCNNode(geometry: SCNCylinder(radius: 0.07, height: 3.0))
        rail.geometry?.firstMaterial = wood
        rail.eulerAngles.z = .pi / 2
        rail.position = p + SCNVector3(-7.5, 1.05, 3.0)
        root.addChildNode(rail)
        let ring = SCNNode(geometry: SCNTorus(ringRadius: 0.12, pipeRadius: 0.02))
        ring.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.5)
        ring.position = p + SCNVector3(-7.5, 1.05, 3.15)
        root.addChildNode(ring)
    }

    /// Soft town plaza notice board (HT village)
    private static func addTownNoticeBoard(to root: SCNNode, at p: SCNVector3) {
        let board = SCNNode(geometry: SCNBox(width: 1.4, height: 1.0, length: 0.08, chamferRadius: 0.02))
        board.geometry?.firstMaterial = Materials3D.wood(RanchPalette.wood)
        board.position = p + SCNVector3(4.5, 1.3, -5.5)
        board.castsShadow = true
        root.addChildNode(board)
        for x in [-0.55, 0.55] as [Float] {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.07, height: 1.8))
            post.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            post.position = p + SCNVector3(4.5 + x, 0.9, -5.5)
            root.addChildNode(post)
        }
        for i in 0..<3 {
            let paper = SCNNode(geometry: SCNBox(width: 0.32, height: 0.28, length: 0.02, chamferRadius: 0.005))
            paper.geometry?.firstMaterial = Materials3D.matte(RanchPalette.cream, roughness: 0.9)
            paper.position = p + SCNVector3(4.15 + Float(i) * 0.35, 1.35, -5.44)
            root.addChildNode(paper)
        }
    }

    /// Soft race winner's circle (HT track apron)
    private static func addRaceWinnerCircle(to root: SCNNode, at p: SCNVector3) {
        let ring = SCNNode(geometry: SCNTorus(ringRadius: 1.6, pipeRadius: 0.08))
        ring.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.55)
        ring.position = p + SCNVector3(-4.5, 0.08, 4.0)
        root.addChildNode(ring)
        let plantMat = Materials3D.foliage(RanchPalette.meadow)
        for i in 0..<8 {
            let a = Float(i) / 8 * (.pi * 2)
            let pot = SCNNode(geometry: SCNCylinder(radius: 0.18, height: 0.28))
            pot.geometry?.firstMaterial = Materials3D.matte(RanchPalette.terracotta, roughness: 0.9)
            pot.position = p + SCNVector3(-4.5 + cos(a) * 1.6, 0.14, 4.0 + sin(a) * 1.6)
            pot.castsShadow = true
            root.addChildNode(pot)
            let bloom = SCNNode(geometry: SCNSphere(radius: 0.12))
            bloom.geometry?.firstMaterial = plantMat
            bloom.position = p + SCNVector3(-4.5 + cos(a) * 1.6, 0.38, 4.0 + sin(a) * 1.6)
            root.addChildNode(bloom)
        }
    }

    /// Soft meadow flower crates (HT wild meadow)
    private static func addMeadowFlowerCrates(to root: SCNNode, at p: SCNVector3) {
        for i in 0..<3 {
            let crate = SCNNode(geometry: SCNBox(width: 0.55, height: 0.35, length: 0.4, chamferRadius: 0.02))
            crate.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
            crate.position = p + SCNVector3(Float(i) * 0.7 - 0.7, 0.18, 3.2)
            crate.castsShadow = true
            root.addChildNode(crate)
            let tint = [RanchPalette.ochre, RanchPalette.terracotta, RanchPalette.accent][i]
            for b in 0..<4 {
                let bloom = SCNNode(geometry: SCNSphere(radius: 0.08))
                bloom.geometry?.firstMaterial = Materials3D.satin(tint, roughness: 0.7)
                bloom.position = p + SCNVector3(
                    Float(i) * 0.7 - 0.7 + Float(b % 2) * 0.15 - 0.08,
                    0.42,
                    3.2 + Float(b / 2) * 0.12 - 0.06
                )
                root.addChildNode(bloom)
            }
        }
    }

    /// Soft house porch doormat (HT homestead)
    private static func addHouseDoormat(to root: SCNNode, at p: SCNVector3) {
        let mat = SCNNode(geometry: SCNBox(width: 0.9, height: 0.03, length: 0.5, chamferRadius: 0.01))
        mat.geometry?.firstMaterial = Materials3D.matte(RanchPalette.ochre, roughness: 0.95)
        mat.position = p + SCNVector3(0, 0.02, 2.4)
        root.addChildNode(mat)
        let trim = SCNNode(geometry: SCNBox(width: 0.95, height: 0.015, length: 0.55, chamferRadius: 0.005))
        trim.geometry?.firstMaterial = Materials3D.satin(RanchPalette.bark, roughness: 0.8)
        trim.position = p + SCNVector3(0, 0.01, 2.4)
        root.addChildNode(trim)
    }

    /// Soft dressage mounting block (HT arena apron)
    private static func addDressageMountingBlock(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.wood)
        let step1 = SCNNode(geometry: SCNBox(width: 0.9, height: 0.28, length: 0.55, chamferRadius: 0.02))
        step1.geometry?.firstMaterial = wood
        step1.position = p + SCNVector3(6.2, 0.14, 0)
        step1.castsShadow = true
        root.addChildNode(step1)
        let step2 = SCNNode(geometry: SCNBox(width: 0.7, height: 0.28, length: 0.45, chamferRadius: 0.02))
        step2.geometry?.firstMaterial = wood
        step2.position = p + SCNVector3(6.2, 0.42, 0)
        root.addChildNode(step2)
        let rail = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 0.7))
        rail.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        rail.position = p + SCNVector3(5.85, 0.7, 0.2)
        root.addChildNode(rail)
    }

    /// Soft garden tomato cages (HT plots)
    private static func addGardenTomatoCages(to root: SCNNode, at p: SCNVector3) {
        let wire = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.45)
        let plantMat = Materials3D.foliage(RanchPalette.meadow)
        for i in 0..<3 {
            let ox = Float(i) * 1.1 - 1.1
            let cage = SCNNode(geometry: SCNCylinder(radius: 0.28, height: 1.1))
            cage.geometry?.firstMaterial = wire
            cage.geometry?.firstMaterial?.fillMode = .lines
            cage.position = p + SCNVector3(ox, 0.55, 2.2)
            cage.castsShadow = true
            root.addChildNode(cage)
            for b in 0..<4 {
                let leaf = GeometryKit3D.taperedBlade(
                    width: 0.06, height: CGFloat(0.35 + Float(b) * 0.08),
                    material: plantMat, curve: 0.15
                )
                leaf.position = p + SCNVector3(ox, 0.3 + Float(b) * 0.12, 2.2)
                leaf.eulerAngles.y = Float(b) * 0.9
                root.addChildNode(leaf)
            }
        }
    }

    /// Soft forest camp stools (HT trail camp)
    private static func addForestCampStools(to root: SCNNode, at p: SCNVector3) {
        for i in 0..<3 {
            let a = Float(i) / 3 * (.pi * 2) + 0.4
            let seat = SCNNode(geometry: SCNCylinder(radius: 0.22, height: 0.08))
            seat.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
            seat.position = p + SCNVector3(cos(a) * 1.4 + 2.5, 0.45, sin(a) * 1.4 - 1.5)
            seat.castsShadow = true
            root.addChildNode(seat)
            let leg = SCNNode(geometry: SCNCylinder(radius: 0.05, height: 0.45))
            leg.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            leg.position = p + SCNVector3(cos(a) * 1.4 + 2.5, 0.22, sin(a) * 1.4 - 1.5)
            root.addChildNode(leg)
        }
    }

    /// Soft beach picnic cooler (HT shore)
    private static func addBeachCooler(to root: SCNNode, at p: SCNVector3) {
        let body = SCNNode(geometry: SCNBox(width: 0.7, height: 0.45, length: 0.45, chamferRadius: 0.04))
        body.geometry?.firstMaterial = Materials3D.satin(RanchPalette.accent, roughness: 0.5)
        body.position = p + SCNVector3(2.8, 0.22, 2.0)
        body.castsShadow = true
        root.addChildNode(body)
        let lid = SCNNode(geometry: SCNBox(width: 0.72, height: 0.06, length: 0.47, chamferRadius: 0.02))
        lid.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.55)
        lid.position = p + SCNVector3(2.8, 0.48, 2.0)
        root.addChildNode(lid)
        let handle = SCNNode(geometry: SCNTorus(ringRadius: 0.12, pipeRadius: 0.02))
        handle.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.4)
        handle.eulerAngles.x = .pi / 2
        handle.position = p + SCNVector3(2.8, 0.48, 2.28)
        root.addChildNode(handle)
    }

    /// Soft barn pitchfork rack (HT aisle)
    private static func addBarnPitchforkRack(to root: SCNNode, at p: SCNVector3) {
        let rail = SCNNode(geometry: SCNBox(width: 1.2, height: 0.08, length: 0.1, chamferRadius: 0.01))
        rail.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        rail.position = p + SCNVector3(-3.8, 1.4, 3.2)
        rail.castsShadow = true
        root.addChildNode(rail)
        for i in 0..<3 {
            let handle = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 1.5))
            handle.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
            handle.position = p + SCNVector3(-3.8 + Float(i) * 0.35 - 0.35, 0.85, 3.2)
            root.addChildNode(handle)
            let head = SCNNode(geometry: SCNBox(width: 0.22, height: 0.08, length: 0.04, chamferRadius: 0.01))
            head.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.5)
            head.position = p + SCNVector3(-3.8 + Float(i) * 0.35 - 0.35, 0.15, 3.2)
            root.addChildNode(head)
        }
    }

    /// Soft lawn hose reel (HT yard)
    private static func addLawnHoseReel(to root: SCNNode, at p: SCNVector3) {
        let stand = SCNNode(geometry: SCNBox(width: 0.55, height: 0.08, length: 0.4, chamferRadius: 0.02))
        stand.geometry?.firstMaterial = Materials3D.wood(RanchPalette.wood)
        stand.position = p + SCNVector3(2.5, 0.04, -1.8)
        stand.castsShadow = true
        root.addChildNode(stand)
        let reel = SCNNode(geometry: SCNCylinder(radius: 0.28, height: 0.35))
        reel.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.45, metalness: 0.3)
        reel.eulerAngles.z = .pi / 2
        reel.position = p + SCNVector3(2.5, 0.4, -1.8)
        root.addChildNode(reel)
        let hose = SCNNode(geometry: SCNTorus(ringRadius: 0.22, pipeRadius: 0.035))
        hose.geometry?.firstMaterial = Materials3D.satin(RanchPalette.meadow, roughness: 0.7)
        hose.eulerAngles.z = .pi / 2
        hose.position = p + SCNVector3(2.5, 0.4, -1.8)
        root.addChildNode(hose)
    }

    /// Soft jump wing flower pots (HT arena — outside standards, not brush boxes)
    private static func addJumpWingFlowers(to root: SCNNode, at p: SCNVector3) {
        let leafMat = Materials3D.foliage(RanchPalette.sage)
        let blooms: [UIColor] = [RanchPalette.ochre, RanchPalette.terracotta, RanchPalette.accent, RanchPalette.cream]
        // Irregular wing-side offsets (HT — avoid perfect grid)
        let spots: [(Float, Float)] = [
            (-5.4, -2.1), (-5.15, 1.8), (5.25, -1.6), (5.45, 2.0)
        ]
        for (i, spot) in spots.enumerated() {
            let pot = SCNNode(geometry: SCNCylinder(radius: CGFloat(0.24 + Float(i % 2) * 0.03), height: 0.38))
            pot.geometry?.firstMaterial = Materials3D.matte(RanchPalette.terracotta, roughness: 0.92)
            pot.position = p + SCNVector3(spot.0, 0.19, spot.1)
            pot.castsShadow = true
            root.addChildNode(pot)
            let rim = SCNNode(geometry: SCNTorus(ringRadius: CGFloat(0.25 + Float(i % 2) * 0.03), pipeRadius: 0.025))
            rim.geometry?.firstMaterial = Materials3D.matte(RanchPalette.ochre, roughness: 0.88)
            rim.position = p + SCNVector3(spot.0, 0.38, spot.1)
            root.addChildNode(rim)
            for b in 0..<4 {
                let blade = GeometryKit3D.taperedBlade(
                    width: 0.055, height: CGFloat(0.32 + Float(b) * 0.07),
                    material: leafMat, curve: 0.16
                )
                blade.position = p + SCNVector3(spot.0, 0.38, spot.1)
                blade.eulerAngles.y = Float(b) * 0.85 + Float(i) * 0.2
                root.addChildNode(blade)
            }
            let bloom = SCNNode(geometry: SCNSphere(radius: CGFloat(0.07 + Float(i % 2) * 0.02)))
            bloom.geometry?.firstMaterial = Materials3D.satin(blooms[i], roughness: 0.65)
            bloom.position = p + SCNVector3(spot.0, 0.62, spot.1)
            root.addChildNode(bloom)
        }
    }

    /// Soft race water buckets on a low plank (HT track apron)
    private static func addRaceWaterBuckets(to root: SCNNode, at p: SCNVector3) {
        let plank = SCNNode(geometry: SCNBox(width: 1.5, height: 0.06, length: 0.55, chamferRadius: 0.01))
        plank.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        plank.position = p + SCNVector3(-5.6, 0.03, 3.4)
        plank.castsShadow = true
        root.addChildNode(plank)
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.38, metalness: 0.42)
        for i in 0..<3 {
            let ox = Float(i) * 0.48 - 0.48
            let jitter: Float = Float(i % 2) * 0.06 - 0.03
            let bucket = SCNNode(geometry: SCNCylinder(radius: CGFloat(0.18 + Float(i % 2) * 0.02), height: 0.36))
            bucket.geometry?.firstMaterial = metal
            bucket.position = p + SCNVector3(-5.6 + ox, 0.24, 3.4 + jitter)
            bucket.castsShadow = true
            root.addChildNode(bucket)
            let water = SCNNode(geometry: SCNCylinder(radius: CGFloat(0.15 + Float(i % 2) * 0.015), height: 0.04))
            water.geometry?.firstMaterial = Materials3D.water()
            water.position = p + SCNVector3(-5.6 + ox, 0.38, 3.4 + jitter)
            root.addChildNode(water)
            let handle = SCNNode(geometry: SCNTorus(ringRadius: 0.12, pipeRadius: 0.015))
            handle.geometry?.firstMaterial = metal
            handle.eulerAngles.x = .pi / 2
            handle.position = p + SCNVector3(-5.6 + ox, 0.42, 3.4 + jitter)
            root.addChildNode(handle)
        }
    }

    /// Soft wash boot scraper with upright brush (HT wash apron entry)
    private static func addWashBootScraper(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let base = SCNNode(geometry: SCNBox(width: 0.7, height: 0.07, length: 0.4, chamferRadius: 0.02))
        base.geometry?.firstMaterial = wood
        base.position = p + SCNVector3(2.2, 0.035, 1.8)
        base.castsShadow = true
        root.addChildNode(base)
        // Side rails
        for x in [-0.32, 0.32] as [Float] {
            let rail = SCNNode(geometry: SCNBox(width: 0.05, height: 0.12, length: 0.4, chamferRadius: 0.01))
            rail.geometry?.firstMaterial = wood
            rail.position = p + SCNVector3(2.2 + x, 0.1, 1.8)
            root.addChildNode(rail)
        }
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.32, metalness: 0.55)
        for i in 0..<6 {
            let bar = SCNNode(geometry: SCNCylinder(radius: 0.018, height: 0.58))
            bar.geometry?.firstMaterial = metal
            bar.eulerAngles.z = .pi / 2
            bar.position = p + SCNVector3(2.2, 0.11, 1.62 + Float(i) * 0.065)
            root.addChildNode(bar)
        }
        // Upright mud brush
        let post = SCNNode(geometry: SCNCylinder(radius: 0.035, height: 0.55))
        post.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        post.position = p + SCNVector3(2.55, 0.35, 1.95)
        root.addChildNode(post)
        let bristles = SCNNode(geometry: SCNBox(width: 0.22, height: 0.14, length: 0.08, chamferRadius: 0.02))
        bristles.geometry?.firstMaterial = Materials3D.matte(RanchPalette.ochre, roughness: 0.95)
        bristles.position = p + SCNVector3(2.55, 0.62, 1.95)
        root.addChildNode(bristles)
    }

    /// Soft barn grain sacks (HT aisle corner)
    private static func addBarnGrainSacks(to root: SCNNode, at p: SCNVector3) {
        let cloth = [RanchPalette.cream, RanchPalette.ochre, RanchPalette.woodLight]
        for i in 0..<3 {
            let sack = SCNNode(geometry: SCNSphere(radius: 0.32))
            sack.geometry?.firstMaterial = Materials3D.matte(cloth[i], roughness: 0.95)
            sack.scale = SCNVector3(0.85, 1.15, 0.7)
            let ox = Float(i) * 0.45 - 0.4
            let oz: Float = Float(i % 2) * 0.15
            sack.position = p + SCNVector3(-4.5 + ox, 0.35, -2.8 + oz)
            sack.castsShadow = true
            root.addChildNode(sack)
            let tie = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 0.12))
            tie.geometry?.firstMaterial = Materials3D.satin(RanchPalette.bark, roughness: 0.8)
            tie.position = p + SCNVector3(-4.5 + ox, 0.68, -2.8 + oz)
            root.addChildNode(tie)
        }
        let scoop = SCNNode(geometry: SCNBox(width: 0.28, height: 0.06, length: 0.18, chamferRadius: 0.02))
        scoop.geometry?.firstMaterial = Materials3D.wood(RanchPalette.wood)
        scoop.position = p + SCNVector3(-4.1, 0.55, -2.55)
        scoop.eulerAngles.z = 0.35
        root.addChildNode(scoop)
    }

    /// Soft plaza market table (HT town square)
    private static func addPlazaMarketTable(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        let top = SCNNode(geometry: SCNBox(width: 1.6, height: 0.08, length: 0.7, chamferRadius: 0.02))
        top.geometry?.firstMaterial = wood
        top.position = p + SCNVector3(-5.2, 0.85, 3.8)
        top.castsShadow = true
        root.addChildNode(top)
        for x in [-0.65, 0.65] as [Float] {
            for z in [-0.25, 0.25] as [Float] {
                let leg = SCNNode(geometry: SCNCylinder(radius: 0.045, height: 0.82))
                leg.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
                leg.position = p + SCNVector3(-5.2 + x, 0.41, 3.8 + z)
                root.addChildNode(leg)
            }
        }
        // Cloth runner + produce mounds
        let cloth = SCNNode(geometry: SCNBox(width: 1.4, height: 0.02, length: 0.45, chamferRadius: 0.005))
        cloth.geometry?.firstMaterial = Materials3D.satin(RanchPalette.accent, roughness: 0.7)
        cloth.position = p + SCNVector3(-5.2, 0.9, 3.8)
        root.addChildNode(cloth)
        let produce: [UIColor] = [RanchPalette.meadow, RanchPalette.ochre, RanchPalette.terracotta]
        for i in 0..<3 {
            let mound = SCNNode(geometry: SCNSphere(radius: 0.14))
            mound.geometry?.firstMaterial = Materials3D.matte(produce[i], roughness: 0.9)
            mound.scale = SCNVector3(1.2, 0.7, 1.0)
            mound.position = p + SCNVector3(-5.55 + Float(i) * 0.35, 1.0, 3.8)
            root.addChildNode(mound)
        }
    }

    /// Soft pasture water hydrant (HT paddock corner)
    private static func addPastureWaterHydrant(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.5)
        let post = SCNNode(geometry: SCNCylinder(radius: 0.07, height: 1.1))
        post.geometry?.firstMaterial = metal
        post.position = p + SCNVector3(8.2, 0.55, -3.5)
        post.castsShadow = true
        root.addChildNode(post)
        let spout = SCNNode(geometry: SCNCylinder(radius: 0.035, height: 0.35))
        spout.geometry?.firstMaterial = metal
        spout.eulerAngles.z = .pi / 2
        spout.position = p + SCNVector3(8.35, 0.95, -3.5)
        root.addChildNode(spout)
        let wheel = SCNNode(geometry: SCNTorus(ringRadius: 0.12, pipeRadius: 0.02))
        wheel.geometry?.firstMaterial = Materials3D.satin(RanchPalette.terracotta, roughness: 0.45, metalness: 0.3)
        wheel.position = p + SCNVector3(8.2, 1.15, -3.5)
        root.addChildNode(wheel)
        let puddle = SCNNode(geometry: SCNCylinder(radius: 0.45, height: 0.03))
        puddle.geometry?.firstMaterial = Materials3D.water()
        puddle.position = p + SCNVector3(8.55, 0.02, -3.5)
        root.addChildNode(puddle)
        let stone = SCNNode(geometry: SCNBox(width: 0.5, height: 0.12, length: 0.5, chamferRadius: 0.04))
        stone.geometry?.firstMaterial = Materials3D.matte(RanchPalette.stone, roughness: 0.9)
        stone.position = p + SCNVector3(8.2, 0.06, -3.5)
        root.addChildNode(stone)
    }

    /// Soft house porch lantern (HT homestead entry)
    private static func addHousePorchLantern(to root: SCNNode, at p: SCNVector3) {
        let bracket = SCNNode(geometry: SCNBox(width: 0.08, height: 0.06, length: 0.35, chamferRadius: 0.01))
        bracket.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.45)
        bracket.position = p + SCNVector3(1.6, 2.2, 2.05)
        root.addChildNode(bracket)
        let body = SCNNode(geometry: SCNBox(width: 0.22, height: 0.32, length: 0.22, chamferRadius: 0.02))
        body.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.5)
        body.position = p + SCNVector3(1.6, 2.0, 2.25)
        body.castsShadow = true
        root.addChildNode(body)
        let glass = SCNNode(geometry: SCNBox(width: 0.16, height: 0.2, length: 0.16, chamferRadius: 0.01))
        glass.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.35)
        glass.position = p + SCNVector3(1.6, 2.0, 2.25)
        root.addChildNode(glass)
        let cap = SCNNode(geometry: SCNBox(width: 0.28, height: 0.05, length: 0.28, chamferRadius: 0.01))
        cap.geometry?.firstMaterial = Materials3D.satin(RanchPalette.bark, roughness: 0.55)
        cap.position = p + SCNVector3(1.6, 2.2, 2.25)
        root.addChildNode(cap)
    }

    /// Soft orchard bee skep (HT grove edge)
    private static func addOrchardBeeSkep(to root: SCNNode, at p: SCNVector3) {
        let stand = SCNNode(geometry: SCNBox(width: 0.7, height: 0.12, length: 0.55, chamferRadius: 0.02))
        stand.geometry?.firstMaterial = Materials3D.wood(RanchPalette.wood)
        stand.position = p + SCNVector3(-3.2, 0.06, 2.4)
        stand.castsShadow = true
        root.addChildNode(stand)
        let skep = SCNNode(geometry: SCNSphere(radius: 0.35))
        skep.geometry?.firstMaterial = Materials3D.matte(RanchPalette.ochre, roughness: 0.95)
        skep.scale = SCNVector3(0.9, 1.15, 0.9)
        skep.position = p + SCNVector3(-3.2, 0.45, 2.4)
        root.addChildNode(skep)
        // Woven band rings
        for i in 0..<3 {
            let band = SCNNode(geometry: SCNTorus(ringRadius: CGFloat(0.28 - Float(i) * 0.02), pipeRadius: 0.02))
            band.geometry?.firstMaterial = Materials3D.satin(RanchPalette.bark, roughness: 0.85)
            band.position = p + SCNVector3(-3.2, 0.28 + Float(i) * 0.14, 2.4)
            root.addChildNode(band)
        }
        let entrance = SCNNode(geometry: SCNBox(width: 0.08, height: 0.05, length: 0.06, chamferRadius: 0.01))
        entrance.geometry?.firstMaterial = Materials3D.matte(RanchPalette.hudInk, roughness: 0.9)
        entrance.position = p + SCNVector3(-3.2, 0.22, 2.72)
        root.addChildNode(entrance)
    }

    /// Soft garden cold frame (HT plots)
    private static func addGardenColdFrame(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        let box = SCNNode(geometry: SCNBox(width: 1.4, height: 0.35, length: 0.9, chamferRadius: 0.02))
        box.geometry?.firstMaterial = wood
        box.position = p + SCNVector3(2.5, 0.18, -1.5)
        box.castsShadow = true
        root.addChildNode(box)
        // Angled glass lid
        let lid = SCNNode(geometry: SCNBox(width: 1.35, height: 0.04, length: 0.95, chamferRadius: 0.01))
        lid.geometry?.firstMaterial = Materials3D.satin(RanchPalette.skyHorizon, roughness: 0.25)
        lid.eulerAngles.x = -0.28
        lid.position = p + SCNVector3(2.5, 0.48, -1.5)
        root.addChildNode(lid)
        let hinge = SCNNode(geometry: SCNCylinder(radius: 0.025, height: 1.35))
        hinge.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.5)
        hinge.eulerAngles.z = .pi / 2
        hinge.position = p + SCNVector3(2.5, 0.38, -1.95)
        root.addChildNode(hinge)
        let plantMat = Materials3D.foliage(RanchPalette.meadow)
        for i in 0..<4 {
            let blade = GeometryKit3D.taperedBlade(
                width: 0.05, height: CGFloat(0.2 + Float(i % 3) * 0.05),
                material: plantMat, curve: 0.1
            )
            blade.position = p + SCNVector3(2.2 + Float(i) * 0.2, 0.35, -1.5)
            blade.eulerAngles.y = Float(i) * 0.5
            root.addChildNode(blade)
        }
    }

    /// Soft forest trail cairn (HT path marker)
    private static func addForestTrailCairn(to root: SCNNode, at p: SCNVector3) {
        let stoneMat = Materials3D.matte(RanchPalette.stone, roughness: 0.92)
        let sizes: [(CGFloat, Float)] = [(0.28, 0.12), (0.22, 0.28), (0.18, 0.42), (0.12, 0.55)]
        for (i, s) in sizes.enumerated() {
            let rock = SCNNode(geometry: SCNSphere(radius: s.0))
            rock.geometry?.firstMaterial = stoneMat
            rock.scale = SCNVector3(1.2 + Float(i % 2) * 0.15, 0.55, 1.0)
            let jitter: Float = Float(i % 2) * 0.04 - 0.02
            rock.position = p + SCNVector3(-2.8 + jitter, s.1, 3.5)
            rock.castsShadow = true
            root.addChildNode(rock)
        }
        // Small trail blaze stick
        let stick = SCNNode(geometry: SCNCylinder(radius: 0.025, height: 0.7))
        stick.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        stick.position = p + SCNVector3(-2.55, 0.35, 3.7)
        stick.eulerAngles.z = 0.2
        root.addChildNode(stick)
    }

    /// Soft beach picnic blanket (HT shore)
    private static func addBeachPicnicBlanket(to root: SCNNode, at p: SCNVector3) {
        let blanket = SCNNode(geometry: SCNBox(width: 1.4, height: 0.02, length: 1.1, chamferRadius: 0.01))
        blanket.geometry?.firstMaterial = Materials3D.satin(RanchPalette.accent, roughness: 0.75)
        blanket.position = p + SCNVector3(1.2, 0.02, -2.2)
        root.addChildNode(blanket)
        let stripe = SCNNode(geometry: SCNBox(width: 1.4, height: 0.015, length: 0.18, chamferRadius: 0.005))
        stripe.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.8)
        stripe.position = p + SCNVector3(1.2, 0.03, -2.2)
        root.addChildNode(stripe)
        let basket = SCNNode(geometry: SCNBox(width: 0.4, height: 0.28, length: 0.3, chamferRadius: 0.03))
        basket.geometry?.firstMaterial = Materials3D.wood(RanchPalette.ochre)
        basket.position = p + SCNVector3(0.7, 0.16, -2.5)
        basket.castsShadow = true
        root.addChildNode(basket)
        let lid = SCNNode(geometry: SCNBox(width: 0.42, height: 0.04, length: 0.32, chamferRadius: 0.01))
        lid.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        lid.position = p + SCNVector3(0.7, 0.32, -2.5)
        root.addChildNode(lid)
    }

    /// Soft barrel arena hay bales (HT apron)
    private static func addBarrelHayBales(to root: SCNNode, at p: SCNVector3) {
        let hay = Materials3D.hay()
        for i in 0..<3 {
            let bale = SCNNode(geometry: SCNBox(width: 0.7, height: 0.45, length: 0.45, chamferRadius: 0.04))
            bale.geometry?.firstMaterial = hay
            let ox = Float(i) * 0.55 - 0.55
            let oz: Float = Float(i % 2) * 0.2
            bale.position = p + SCNVector3(5.8 + ox, 0.22, -4.2 + oz)
            bale.eulerAngles.y = Float(i) * 0.15 - 0.15
            bale.castsShadow = true
            root.addChildNode(bale)
        }
        // Twine wraps
        for i in 0..<3 {
            let twine = SCNNode(geometry: SCNTorus(ringRadius: 0.28, pipeRadius: 0.015))
            twine.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.85)
            twine.eulerAngles.z = .pi / 2
            twine.position = p + SCNVector3(5.8 + Float(i) * 0.55 - 0.55, 0.22, -4.2 + Float(i % 2) * 0.2)
            root.addChildNode(twine)
        }
    }

    /// Soft dressage letter stand (HT arena apron — spare marker)
    private static func addDressageLetterStand(to root: SCNNode, at p: SCNVector3) {
        let post = SCNNode(geometry: SCNCylinder(radius: 0.06, height: 1.1))
        post.geometry?.firstMaterial = Materials3D.wood(RanchPalette.cream)
        post.position = p + SCNVector3(-6.5, 0.55, 0)
        post.castsShadow = true
        root.addChildNode(post)
        let board = SCNNode(geometry: SCNBox(width: 0.45, height: 0.45, length: 0.06, chamferRadius: 0.02))
        board.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        board.position = p + SCNVector3(-6.5, 1.2, 0)
        root.addChildNode(board)
        let text = SCNText(string: "C", extrusionDepth: 0.02)
        text.font = UIFont(name: "Georgia-Bold", size: 0.32) ?? .systemFont(ofSize: 0.32, weight: .bold)
        text.firstMaterial = Materials3D.satin(RanchPalette.hudInk, roughness: 0.5)
        let label = SCNNode(geometry: text)
        let (bmin, bmax) = label.boundingBox
        label.pivot = SCNMatrix4MakeTranslation((bmin.x + bmax.x) / 2, bmin.y, 0)
        label.position = p + SCNVector3(-6.5, 1.05, 0.04)
        root.addChildNode(label)
        let base = SCNNode(geometry: SCNCylinder(radius: 0.22, height: 0.08))
        base.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        base.position = p + SCNVector3(-6.5, 0.04, 0)
        root.addChildNode(base)
    }

    /// Soft town plaza clock (HT village)
    private static func addTownClock(to root: SCNNode, at p: SCNVector3) {
        let post = SCNNode(geometry: SCNCylinder(radius: 0.12, height: 2.4))
        post.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        post.position = p + SCNVector3(0.5, 1.2, -6.2)
        post.castsShadow = true
        root.addChildNode(post)
        let face = SCNNode(geometry: SCNCylinder(radius: 0.35, height: 0.08))
        face.geometry?.firstMaterial = Materials3D.matte(RanchPalette.cream, roughness: 0.7)
        face.eulerAngles.x = .pi / 2
        face.position = p + SCNVector3(0.5, 2.35, -6.2)
        root.addChildNode(face)
        let rim = SCNNode(geometry: SCNTorus(ringRadius: 0.36, pipeRadius: 0.03))
        rim.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.45, metalness: 0.25)
        rim.eulerAngles.x = .pi / 2
        rim.position = p + SCNVector3(0.5, 2.35, -6.2)
        root.addChildNode(rim)
        let hand = SCNNode(geometry: SCNBox(width: 0.04, height: 0.28, length: 0.02, chamferRadius: 0.005))
        hand.geometry?.firstMaterial = Materials3D.satin(RanchPalette.hudInk, roughness: 0.5)
        hand.position = p + SCNVector3(0.5, 2.42, -6.15)
        hand.eulerAngles.z = 0.4
        root.addChildNode(hand)
    }

    /// Soft pasture fence stile (HT paddock crossing)
    private static func addPastureFenceStile(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for x in [-0.55, 0.55] as [Float] {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.08, height: 1.4))
            post.geometry?.firstMaterial = wood
            post.position = p + SCNVector3(x + 0.5, 0.7, 9.3)
            post.castsShadow = true
            root.addChildNode(post)
        }
        for i in 0..<3 {
            let step = SCNNode(geometry: SCNBox(width: 1.0, height: 0.06, length: 0.28, chamferRadius: 0.01))
            step.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
            step.position = p + SCNVector3(0.5, 0.25 + Float(i) * 0.32, 9.15 - Float(i) * 0.12)
            root.addChildNode(step)
        }
        let rail = SCNNode(geometry: SCNBox(width: 1.2, height: 0.06, length: 0.08, chamferRadius: 0.01))
        rail.geometry?.firstMaterial = wood
        rail.position = p + SCNVector3(0.5, 1.15, 9.3)
        root.addChildNode(rail)
    }

    /// Soft barn end Dutch doors — hinged pair on south gable (B11 / HT barn face)
    private static func addBarnExteriorDutchDoors(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        let bark = Materials3D.wood(RanchPalette.bark)
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.42, metalness: 0.5)
        // Frame posts flanking the aisle opening
        for x in [-1.55, 1.55] as [Float] {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.11, height: 2.4))
            post.geometry?.firstMaterial = bark
            post.position = p + SCNVector3(x, 1.2, 8.15)
            post.castsShadow = true
            root.addChildNode(post)
        }
        let lintel = SCNNode(geometry: SCNBox(width: 3.3, height: 0.16, length: 0.22, chamferRadius: 0.02))
        lintel.geometry?.firstMaterial = bark
        lintel.position = p + SCNVector3(0, 2.35, 8.15)
        root.addChildNode(lintel)
        for side: Float in [-1, 1] {
            let leaf = SCNNode()
            leaf.name = side < 0 ? "barnDutchLeft" : "barnDutchRight"
            // Lower solid panel
            let lower = SCNNode(geometry: SCNBox(width: 1.35, height: 1.05, length: 0.1, chamferRadius: 0.02))
            lower.geometry?.firstMaterial = bark
            lower.position = SCNVector3(0, 0.55, 0)
            leaf.addChildNode(lower)
            // Upper grate frame
            let upper = SCNNode(geometry: SCNBox(width: 1.35, height: 0.95, length: 0.08, chamferRadius: 0.015))
            upper.geometry?.firstMaterial = wood
            upper.position = SCNVector3(0, 1.55, 0)
            leaf.addChildNode(upper)
            for b in 0..<4 {
                let bar = SCNNode(geometry: SCNBox(width: 0.05, height: 0.78, length: 0.04, chamferRadius: 0.008))
                bar.geometry?.firstMaterial = wood
                bar.position = SCNVector3(-0.45 + Float(b) * 0.3, 1.55, 0.02)
                leaf.addChildNode(bar)
            }
            for hy: Float in [0.35, 0.95, 1.75] {
                let hinge = SCNNode(geometry: SCNCylinder(radius: 0.035, height: 0.12))
                hinge.geometry?.firstMaterial = metal
                hinge.eulerAngles.z = .pi / 2
                hinge.position = SCNVector3(side * -0.62, hy, 0)
                leaf.addChildNode(hinge)
            }
            leaf.position = p + SCNVector3(side * 0.72, 0, 8.15)
            // Slightly ajar into yard — reads as operable hinged doors
            leaf.eulerAngles.y = side * 0.45
            leaf.castsShadow = true
            root.addChildNode(leaf)
        }
    }

    /// Soft house→barn lane edging — dry dirt stamps + timber posts (B13 path continuity, B15 dry ground)
    private static func addHouseBarnLaneEdging(to root: SCNNode) {
        let house = WorldCoords3D.place(.house)
        let barn = WorldCoords3D.place(.barn)
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.97
        // Feathered dry-dirt pads along the corridor (HARD BAN: cuboid strip / wet green)
        for i in 0..<9 {
            let t = Float(i) / 8
            let x = house.x + (barn.x - house.x) * t
            let z = house.z + (barn.z - house.z) * t
            let pad = SCNNode(geometry: SCNCylinder(radius: CGFloat(0.85 + Float(i % 3) * 0.12), height: 0.05))
            pad.geometry?.firstMaterial = dirt
            pad.position = SCNVector3(x + Float(i % 2) * 0.35 - 0.15, 0.02, z + Float((i * 3) % 5) * 0.08 - 0.16)
            pad.scale = SCNVector3(1.35, 1, 0.85 + Float(i % 2) * 0.15)
            root.addChildNode(pad)
        }
        // Timber guide posts irregular along one side
        let wood = Materials3D.wood(RanchPalette.bark)
        for i in 0..<5 {
            let t = Float(i) / 4
            let x = house.x + (barn.x - house.x) * t + 1.6
            let z = house.z + (barn.z - house.z) * t - 0.4
            let post = SCNNode(geometry: SCNCylinder(radius: 0.07, height: CGFloat(0.95 + Float(i % 2) * 0.15)))
            post.geometry?.firstMaterial = wood
            post.position = SCNVector3(x, 0.5, z)
            post.castsShadow = true
            root.addChildNode(post)
        }
    }

    /// Soft wash→barn dry dirt apron (B15 — matte packed earth, not pond green)
    private static func addWashBarnDirtApron(to root: SCNNode, at p: SCNVector3) {
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.98
        dirt.metalness.contents = 0.0
        for i in 0..<7 {
            let a = Float(i) / 7 * (.pi * 1.4) - 0.4
            let rad: Float = 1.8 + Float(i % 3) * 0.35
            let pad = SCNNode(geometry: SCNCylinder(radius: CGFloat(0.55 + Float(i % 3) * 0.1), height: 0.04))
            pad.geometry?.firstMaterial = dirt
            pad.position = p + SCNVector3(cos(a) * rad + 0.6, 0.02, sin(a) * rad - 1.2)
            pad.scale = SCNVector3(1.2 + Float(i % 2) * 0.25, 1, 0.9)
            root.addChildNode(pad)
        }
        // Timber splash board at wash edge
        let board = SCNNode(geometry: SCNBox(width: 2.2, height: 0.12, length: 0.08, chamferRadius: 0.015))
        board.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        board.position = p + SCNVector3(0.4, 0.08, -2.1)
        root.addChildNode(board)
    }

    /// Soft town-path guide posts with HT wood caps (B13 wayfinding continuity)
    private static func addTownPathGuidePosts(to root: SCNNode) {
        let plaza = WorldCoords3D.place(.townPlaza)
        let barn = WorldCoords3D.place(.barn)
        let wood = Materials3D.wood(RanchPalette.bark)
        let cream = Materials3D.wood(RanchPalette.cream)
        for i in 0..<6 {
            let t = Float(i) / 5
            let x = barn.x + (plaza.x - barn.x) * t + 2.1
            let z = barn.z + (plaza.z - barn.z) * t + Float(i % 2) * 0.35 - 0.2
            let post = SCNNode(geometry: SCNCylinder(radius: 0.065, height: CGFloat(1.15 + Float(i % 3) * 0.08)))
            post.geometry?.firstMaterial = wood
            post.position = SCNVector3(x, 0.6, z)
            post.castsShadow = true
            root.addChildNode(post)
            let cap = SCNNode(geometry: SCNBox(width: 0.16, height: 0.06, length: 0.16, chamferRadius: 0.01))
            cap.geometry?.firstMaterial = cream
            cap.position = SCNVector3(x, 1.2 + Float(i % 3) * 0.04, z)
            root.addChildNode(cap)
        }
    }

    /// Soft dressage board fence — low white rails (HT arena edge, not cuboid wall)
    private static func addDressageBoardFence(to root: SCNNode, at p: SCNVector3) {
        let cream = Materials3D.wood(RanchPalette.cream)
        let bark = Materials3D.wood(RanchPalette.bark)
        // Irregular post spacing along long sides (HARD BAN: perfect grid)
        let zs: [Float] = [-4.6, -2.3, 0.1, 2.4, 4.7]
        for z in zs {
            for xSign: Float in [-1, 1] {
                let post = SCNNode(geometry: SCNCylinder(radius: 0.06, height: 0.95))
                post.geometry?.firstMaterial = cream
                post.position = p + SCNVector3(xSign * 5.6, 0.48, z + (z.truncatingRemainder(dividingBy: 0.7)) * 0.05)
                post.castsShadow = true
                root.addChildNode(post)
            }
        }
        for xSign: Float in [-1, 1] {
            for y: Float in [0.35, 0.7] {
                let rail = SCNNode(geometry: SCNBox(width: 0.08, height: 0.09, length: 9.6, chamferRadius: 0.015))
                rail.geometry?.firstMaterial = cream
                rail.position = p + SCNVector3(xSign * 5.6, y, 0)
                root.addChildNode(rail)
            }
        }
        // Soft corner flower tubs — HT arena decoration
        for (x, z) in [(-5.9, -5.0), (5.9, -5.0), (-5.9, 5.0), (5.9, 5.0)] as [(Float, Float)] {
            let tub = SCNNode(geometry: SCNCylinder(radius: 0.28, height: 0.32))
            tub.geometry?.firstMaterial = Materials3D.matte(RanchPalette.terracotta, roughness: 0.92)
            tub.position = p + SCNVector3(x, 0.16, z)
            root.addChildNode(tub)
            let leaf = Materials3D.foliage(RanchPalette.sage)
            for b in 0..<3 {
                let blade = GeometryKit3D.taperedBlade(width: 0.05, height: 0.35, material: leaf, curve: 0.14)
                blade.position = p + SCNVector3(x, 0.32, z)
                blade.eulerAngles.y = Float(b) * 2.1
                root.addChildNode(blade)
            }
        }
        // Judge letter board base (small)
        let stand = SCNNode(geometry: SCNBox(width: 0.4, height: 0.08, length: 0.3, chamferRadius: 0.01))
        stand.geometry?.firstMaterial = bark
        stand.position = p + SCNVector3(0, 0.04, -5.4)
        root.addChildNode(stand)
    }

    /// Soft jump warm-up wing — standards + one rail (HT schooling corner)
    private static func addJumpWarmupWing(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        let accent = Materials3D.satin(RanchPalette.terracotta, roughness: 0.55)
        for x in [-7.2, -5.9] as [Float] {
            let std = SCNNode(geometry: SCNBox(width: 0.12, height: 1.35, length: 0.12, chamferRadius: 0.02))
            std.geometry?.firstMaterial = wood
            std.position = p + SCNVector3(x, 0.68, 4.6)
            std.castsShadow = true
            root.addChildNode(std)
            let cup = SCNNode(geometry: SCNBox(width: 0.18, height: 0.06, length: 0.08, chamferRadius: 0.01))
            cup.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.35)
            cup.position = p + SCNVector3(x, 0.85, 4.6)
            root.addChildNode(cup)
        }
        let rail = SCNNode(geometry: SCNCylinder(radius: 0.055, height: 1.35))
        rail.geometry?.firstMaterial = accent
        rail.eulerAngles.z = .pi / 2
        rail.position = p + SCNVector3(-6.55, 0.9, 4.6)
        root.addChildNode(rail)
        // Soft ground line poles
        for i in 0..<3 {
            let pole = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 1.1))
            pole.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.65)
            pole.eulerAngles.z = .pi / 2
            pole.position = p + SCNVector3(-6.55, 0.05, 3.4 - Float(i) * 0.85)
            root.addChildNode(pole)
        }
    }

    /// Soft forest undergrowth — photo-turf pads + foliage (B13 trail density, B14 no voxel lawn)
    private static func addForestUndergrowthClumps(to root: SCNNode, at p: SCNVector3) {
        let turf = Materials3D.grass()
        turf.roughness.contents = 0.98
        let spots: [(Float, Float, Float)] = [
            (-3.2, 2.1, 0.7), (2.8, -1.4, 0.85), (-1.1, -3.6, 0.6),
            (4.2, 3.0, 0.75), (-4.5, -0.5, 0.9), (1.6, 4.4, 0.65),
            (-2.4, 5.1, 0.8), (3.5, -4.2, 0.7)
        ]
        let leafMats = [Materials3D.foliage(RanchPalette.sageDeep), Materials3D.foliage(RanchPalette.sage), Materials3D.foliage(RanchPalette.meadow)]
        for (i, spot) in spots.enumerated() {
            let pad = SCNNode(geometry: SCNCylinder(radius: CGFloat(spot.2), height: 0.04))
            pad.geometry?.firstMaterial = turf
            pad.position = p + SCNVector3(spot.0, 0.02, spot.1)
            pad.scale = SCNVector3(1.2 + Float(i % 3) * 0.15, 1, 0.9)
            root.addChildNode(pad)
            let mat = leafMats[i % leafMats.count]
            for b in 0..<(4 + i % 3) {
                let blade = GeometryKit3D.taperedBlade(
                    width: 0.06, height: CGFloat(0.35 + Float(b) * 0.08),
                    material: mat, curve: 0.16
                )
                blade.position = p + SCNVector3(
                    spot.0 + Float(b % 3) * 0.12 - 0.12,
                    0.04,
                    spot.1 + Float(b / 3) * 0.1 - 0.1
                )
                blade.eulerAngles.y = Float(b) * 0.7 + Float(i) * 0.2
                root.addChildNode(blade)
            }
        }
    }

    /// Soft barn aisle feed cart — HT care props (design-42 feed/water loop)
    private static func addBarnAisleFeedCart(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        let cart = SCNNode(geometry: SCNBox(width: 1.15, height: 0.45, length: 0.7, chamferRadius: 0.04))
        cart.geometry?.firstMaterial = wood
        cart.position = p + SCNVector3(1.6, 0.45, -1.2)
        cart.castsShadow = true
        root.addChildNode(cart)
        for x in [-0.4, 0.4] as [Float] {
            let wheel = SCNNode(geometry: SCNTorus(ringRadius: 0.2, pipeRadius: 0.035))
            wheel.geometry?.firstMaterial = Materials3D.satin(RanchPalette.bark, roughness: 0.7)
            wheel.eulerAngles.y = .pi / 2
            wheel.position = p + SCNVector3(1.6 + x, 0.22, -1.2)
            root.addChildNode(wheel)
        }
        // Grain scoop + hay flake
        let scoop = SCNNode(geometry: SCNCylinder(radius: 0.12, height: 0.18))
        scoop.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.45, metalness: 0.3)
        scoop.position = p + SCNVector3(1.45, 0.78, -1.05)
        root.addChildNode(scoop)
        let hay = SCNNode(geometry: SCNBox(width: 0.4, height: 0.18, length: 0.3, chamferRadius: 0.02))
        hay.geometry?.firstMaterial = Materials3D.hay()
        hay.position = p + SCNVector3(1.85, 0.78, -1.25)
        root.addChildNode(hay)
        let handle = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 0.7))
        handle.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        handle.eulerAngles.z = 0.4
        handle.position = p + SCNVector3(1.1, 0.85, -1.2)
        root.addChildNode(handle)
    }

    /// Soft Mark scuba rack — tanks + fins (B108 / design-42 equipment)
    private static func addMarkScubaRack(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.55)
        let frame = SCNNode(geometry: SCNBox(width: 1.4, height: 0.08, length: 0.45, chamferRadius: 0.02))
        frame.geometry?.firstMaterial = wood
        frame.position = p + SCNVector3(-1.8, 0.9, 2.35)
        frame.castsShadow = true
        root.addChildNode(frame)
        for x in [-0.45, 0.45] as [Float] {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.05, height: 1.5))
            post.geometry?.firstMaterial = wood
            post.position = p + SCNVector3(-1.8 + x, 0.75, 2.35)
            root.addChildNode(post)
        }
        // Twin tanks
        for i in 0..<2 {
            let ox = Float(i) * 0.55 - 0.28
            let tank = SCNNode(geometry: SCNCylinder(radius: 0.14, height: 0.85))
            tank.geometry?.firstMaterial = Materials3D.satin(RanchPalette.accent, roughness: 0.4, metalness: 0.35)
            tank.position = p + SCNVector3(-1.8 + ox, 1.15, 2.35)
            tank.castsShadow = true
            root.addChildNode(tank)
            let valve = SCNNode(geometry: SCNSphere(radius: 0.06))
            valve.geometry?.firstMaterial = metal
            valve.position = p + SCNVector3(-1.8 + ox, 1.62, 2.35)
            root.addChildNode(valve)
        }
        // Soft fins hung on rail
        for i in 0..<2 {
            let fin = SCNNode(geometry: SCNBox(width: 0.18, height: 0.55, length: 0.04, chamferRadius: 0.015))
            fin.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.65)
            fin.position = p + SCNVector3(-1.8 + Float(i) * 0.7 - 0.35, 0.55, 2.5)
            fin.eulerAngles.x = 0.25
            root.addChildNode(fin)
        }
        let mask = SCNNode(geometry: SCNTorus(ringRadius: 0.1, pipeRadius: 0.025))
        mask.geometry?.firstMaterial = Materials3D.satin(RanchPalette.hudInk, roughness: 0.4, metalness: 0.3)
        mask.eulerAngles.x = .pi / 2
        mask.position = p + SCNVector3(-1.8, 1.35, 2.55)
        root.addChildNode(mask)
    }

    /// Soft show trailer at Mark’s apron (design-42 trailer to shows)
    private static func addMarkShowTrailer(to root: SCNNode, at p: SCNVector3) {
        let bodyMat = Materials3D.satin(RanchPalette.cream, roughness: 0.7)
        let trim = Materials3D.wood(RanchPalette.bark)
        let body = SCNNode(geometry: SCNBox(width: 3.2, height: 1.7, length: 1.5, chamferRadius: 0.06))
        body.geometry?.firstMaterial = bodyMat
        body.position = p + SCNVector3(3.6, 1.05, 1.2)
        body.castsShadow = true
        root.addChildNode(body)
        let roof = SCNNode(geometry: SCNBox(width: 3.35, height: 0.12, length: 1.6, chamferRadius: 0.03))
        roof.geometry?.firstMaterial = Materials3D.matte(RanchPalette.stone, roughness: 0.85)
        roof.position = p + SCNVector3(3.6, 1.95, 1.2)
        root.addChildNode(roof)
        // Hitch tongue
        let tongue = SCNNode(geometry: SCNBox(width: 1.1, height: 0.1, length: 0.18, chamferRadius: 0.02))
        tongue.geometry?.firstMaterial = trim
        tongue.position = p + SCNVector3(1.55, 0.45, 1.2)
        root.addChildNode(tongue)
        for z in [-0.55, 0.55] as [Float] {
            for x in [2.6, 4.4] as [Float] {
                let wheel = SCNNode(geometry: SCNTorus(ringRadius: 0.28, pipeRadius: 0.06))
                wheel.geometry?.firstMaterial = Materials3D.satin(RanchPalette.hudInk, roughness: 0.55)
                wheel.eulerAngles.y = .pi / 2
                wheel.position = p + SCNVector3(x, 0.32, 1.2 + z)
                root.addChildNode(wheel)
            }
        }
        // Soft vent window
        let vent = SCNNode(geometry: SCNBox(width: 0.55, height: 0.35, length: 0.06, chamferRadius: 0.015))
        vent.geometry?.firstMaterial = Materials3D.satin(RanchPalette.skyHorizon, roughness: 0.3, metalness: 0.2)
        vent.position = p + SCNVector3(3.6, 1.35, 1.95)
        root.addChildNode(vent)
        let stripe = SCNNode(geometry: SCNBox(width: 3.15, height: 0.12, length: 0.04, chamferRadius: 0.01))
        stripe.geometry?.firstMaterial = Materials3D.satin(RanchPalette.terracotta, roughness: 0.6)
        stripe.position = p + SCNVector3(3.6, 0.85, 1.96)
        root.addChildNode(stripe)
    }

    /// Soft forest cave mouth — rock arch toward NW underwater path (B111 visual)
    private static func addForestCaveMouth(to root: SCNNode, at p: SCNVector3) {
        let stone = Materials3D.matte(RanchPalette.stone, roughness: 0.94)
        let dark = Materials3D.matte(RanchPalette.hudInk, roughness: 0.98)
        // Irregular boulder ring (HARD BAN: perfect sphere cave)
        let offsets: [(Float, Float, Float)] = [
            (-1.4, 0.55, 0.2), (1.35, 0.6, -0.15), (-0.9, 1.4, 0.35),
            (0.95, 1.45, 0.25), (-0.2, 2.0, 0.1), (0.3, 1.85, -0.2),
            (-1.6, 1.1, -0.4), (1.55, 1.05, -0.35)
        ]
        for (i, o) in offsets.enumerated() {
            let rock = SCNNode(geometry: SCNSphere(radius: CGFloat(0.45 + Float(i % 3) * 0.12)))
            rock.geometry?.firstMaterial = stone
            rock.position = p + SCNVector3(5.2 + o.0, o.1, -4.8 + o.2)
            rock.scale = SCNVector3(1.2 + Float(i % 2) * 0.3, 0.7 + Float(i % 3) * 0.15, 1.0)
            rock.castsShadow = true
            root.addChildNode(rock)
        }
        let mouth = SCNNode(geometry: SCNCylinder(radius: 0.85, height: 0.2))
        mouth.geometry?.firstMaterial = dark
        mouth.eulerAngles.x = .pi / 2
        mouth.position = p + SCNVector3(5.2, 0.95, -4.55)
        root.addChildNode(mouth)
        // Soft moss on lip
        let moss = Materials3D.foliage(RanchPalette.sageDeep)
        for i in 0..<6 {
            let blade = GeometryKit3D.taperedBlade(width: 0.05, height: 0.28, material: moss, curve: 0.12)
            blade.position = p + SCNVector3(5.2 + Float(i % 3) * 0.25 - 0.25, 1.55, -4.7)
            blade.eulerAngles.y = Float(i) * 0.8
            root.addChildNode(blade)
        }
    }

    /// Soft race inner rail posts — denser oval read (B107 / HT track)
    private static func addRaceInnerRail(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.cream)
        let accent = Materials3D.satin(RanchPalette.terracotta, roughness: 0.55)
        for i in 0..<14 {
            let a = Float(i) / 14 * (.pi * 2)
            let rx: Float = 5.2
            let rz: Float = 3.4
            let post = SCNNode(geometry: SCNCylinder(radius: 0.055, height: 1.05))
            post.geometry?.firstMaterial = wood
            post.position = p + SCNVector3(cos(a) * rx, 0.52, sin(a) * rz)
            post.castsShadow = true
            root.addChildNode(post)
            if i % 2 == 0 {
                let cap = SCNNode(geometry: SCNSphere(radius: 0.07))
                cap.geometry?.firstMaterial = accent
                cap.position = p + SCNVector3(cos(a) * rx, 1.08, sin(a) * rz)
                root.addChildNode(cap)
            }
        }
        // Soft continuous top rail segments
        for i in 0..<14 {
            let a0 = Float(i) / 14 * (.pi * 2)
            let a1 = Float(i + 1) / 14 * (.pi * 2)
            let rx: Float = 5.2
            let rz: Float = 3.4
            let x0 = cos(a0) * rx
            let z0 = sin(a0) * rz
            let x1 = cos(a1) * rx
            let z1 = sin(a1) * rz
            let dx = x1 - x0
            let dz = z1 - z0
            let len = sqrt(dx * dx + dz * dz)
            let rail = SCNNode(geometry: SCNCylinder(radius: 0.035, height: CGFloat(len)))
            rail.geometry?.firstMaterial = wood
            rail.position = p + SCNVector3((x0 + x1) / 2, 0.95, (z0 + z1) / 2)
            rail.eulerAngles.x = .pi / 2
            rail.eulerAngles.y = atan2(dx, dz)
            root.addChildNode(rail)
        }
    }

    /// Soft Rosa sale-barn stall fronts — hinged connected panels (B11 family)
    private static func addRosaStallFronts(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        let bark = Materials3D.wood(RanchPalette.bark)
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.5)
        for i in 0..<3 {
            let ox = Float(i) * 2.2 - 2.2
            let hingePost = SCNNode(geometry: SCNCylinder(radius: 0.07, height: 1.5))
            hingePost.geometry?.firstMaterial = bark
            hingePost.position = p + SCNVector3(ox - 0.7, 0.75, 3.1)
            hingePost.castsShadow = true
            root.addChildNode(hingePost)
            let latchPost = SCNNode(geometry: SCNCylinder(radius: 0.065, height: 1.45))
            latchPost.geometry?.firstMaterial = bark
            latchPost.position = p + SCNVector3(ox + 0.7, 0.72, 3.1)
            root.addChildNode(latchPost)
            let leaf = SCNNode()
            let kick = SCNNode(geometry: SCNBox(width: 1.35, height: 0.55, length: 0.08, chamferRadius: 0.015))
            kick.geometry?.firstMaterial = bark
            kick.position = SCNVector3(0.65, 0.3, 0)
            leaf.addChildNode(kick)
            for (y, h) in [(0.75, 0.09), (1.15, 0.09)] as [(Float, Float)] {
                let rail = SCNNode(geometry: SCNBox(width: 1.3, height: CGFloat(h), length: 0.07, chamferRadius: 0.01))
                rail.geometry?.firstMaterial = wood
                rail.position = SCNVector3(0.65, y, 0)
                leaf.addChildNode(rail)
            }
            for b in 0..<4 {
                let bar = SCNNode(geometry: SCNBox(width: 0.05, height: 0.5, length: 0.05, chamferRadius: 0.008))
                bar.geometry?.firstMaterial = wood
                bar.position = SCNVector3(0.25 + Float(b) * 0.28, 0.95, 0)
                leaf.addChildNode(bar)
            }
            for hy: Float in [0.25, 0.7, 1.15] {
                let hinge = SCNNode(geometry: SCNCylinder(radius: 0.032, height: 0.12))
                hinge.geometry?.firstMaterial = metal
                hinge.eulerAngles.z = .pi / 2
                hinge.position = SCNVector3(0.02, hy, 0)
                leaf.addChildNode(hinge)
            }
            leaf.position = p + SCNVector3(ox - 0.7, 0, 3.1)
            leaf.eulerAngles.y = i == 1 ? -0.85 : 0.08
            root.addChildNode(leaf)
        }
    }

    /// Soft Mary treat barrels + scoop (design-42 treat shop densify)
    private static func addMaryTreatBarrels(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.ochre)
        for i in 0..<3 {
            let ox = Float(i) * 0.7 - 0.7
            let barrel = SCNNode(geometry: SCNCylinder(radius: CGFloat(0.28 + Float(i % 2) * 0.04), height: 0.7))
            barrel.geometry?.firstMaterial = wood
            barrel.position = p + SCNVector3(ox, 0.35, 2.35)
            barrel.castsShadow = true
            root.addChildNode(barrel)
            let lid = SCNNode(geometry: SCNCylinder(radius: CGFloat(0.29 + Float(i % 2) * 0.04), height: 0.05))
            lid.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            lid.position = p + SCNVector3(ox, 0.72, 2.35)
            root.addChildNode(lid)
            let hoop = SCNNode(geometry: SCNTorus(ringRadius: CGFloat(0.29 + Float(i % 2) * 0.04), pipeRadius: 0.02))
            hoop.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.45, metalness: 0.4)
            hoop.position = p + SCNVector3(ox, 0.45, 2.35)
            root.addChildNode(hoop)
        }
        let scoop = SCNNode(geometry: SCNCylinder(radius: 0.08, height: 0.16))
        scoop.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.35)
        scoop.position = p + SCNVector3(0.9, 0.82, 2.2)
        root.addChildNode(scoop)
    }

    /// Soft Juan breeding pens — hinged half-doors (B11 + breeding yard)
    private static func addJuanBreedingPens(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        let bark = Materials3D.wood(RanchPalette.bark)
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.5)
        for i in 0..<2 {
            let oz = Float(i) * 2.8 - 1.4
            for x in [-1.1, 1.1] as [Float] {
                let post = SCNNode(geometry: SCNCylinder(radius: 0.08, height: 1.4))
                post.geometry?.firstMaterial = bark
                post.position = p + SCNVector3(x, 0.7, 3.0 + oz)
                post.castsShadow = true
                root.addChildNode(post)
            }
            let leaf = SCNNode()
            let panel = SCNNode(geometry: SCNBox(width: 2.0, height: 0.7, length: 0.08, chamferRadius: 0.015))
            panel.geometry?.firstMaterial = bark
            panel.position = SCNVector3(1.0, 0.38, 0)
            leaf.addChildNode(panel)
            for y: Float in [0.85, 1.15] {
                let rail = SCNNode(geometry: SCNBox(width: 1.95, height: 0.08, length: 0.07, chamferRadius: 0.01))
                rail.geometry?.firstMaterial = wood
                rail.position = SCNVector3(1.0, y, 0)
                leaf.addChildNode(rail)
            }
            for hy: Float in [0.3, 0.75, 1.15] {
                let hinge = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 0.11))
                hinge.geometry?.firstMaterial = metal
                hinge.eulerAngles.z = .pi / 2
                hinge.position = SCNVector3(0.05, hy, 0)
                leaf.addChildNode(hinge)
            }
            leaf.position = p + SCNVector3(-1.1, 0, 3.0 + oz)
            leaf.eulerAngles.y = i == 0 ? -0.7 : 0.12
            root.addChildNode(leaf)
            // Soft straw pad inside pen
            let straw = SCNNode(geometry: SCNCylinder(radius: 0.9, height: 0.05))
            straw.geometry?.firstMaterial = Materials3D.hay()
            straw.position = p + SCNVector3(0, 0.03, 2.2 + oz)
            straw.scale = SCNVector3(1.3, 1, 0.9)
            root.addChildNode(straw)
        }
    }

    /// Soft orchard ladder lean + harvest crates (design-42 farm gather)
    private static func addOrchardLadderRail(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        // Ladder already exists elsewhere — add rail + crate densify beside trees
        let rail = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 2.4))
        rail.geometry?.firstMaterial = wood
        rail.eulerAngles.z = .pi / 2
        rail.position = p + SCNVector3(1.2, 0.85, -2.0)
        root.addChildNode(rail)
        for x in [0.2, 2.2] as [Float] {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.06, height: 1.3))
            post.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            post.position = p + SCNVector3(x, 0.65, -2.0)
            post.castsShadow = true
            root.addChildNode(post)
        }
        for i in 0..<3 {
            let crate = SCNNode(geometry: SCNBox(width: 0.55, height: 0.4, length: 0.45, chamferRadius: 0.025))
            crate.geometry?.firstMaterial = wood
            crate.position = p + SCNVector3(-1.5 + Float(i) * 0.65, 0.22, -1.5)
            crate.eulerAngles.y = Float(i) * 0.12
            crate.castsShadow = true
            root.addChildNode(crate)
            // Soft fruit mound
            let fruit = SCNNode(geometry: SCNSphere(radius: 0.08))
            fruit.geometry?.firstMaterial = Materials3D.satin(
                [RanchPalette.terracotta, RanchPalette.ochre, RanchPalette.accent][i],
                roughness: 0.55
            )
            fruit.position = p + SCNVector3(-1.5 + Float(i) * 0.65, 0.48, -1.5)
            root.addChildNode(fruit)
        }
    }

    /// Soft pasture turnout double gate — hinged pair (B11 / design-42 turnout)
    private static func addPastureTurnoutGatePair(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        let bark = Materials3D.wood(RanchPalette.bark)
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.5)
        // Opposite side from existing pasture gate / stile
        for x in [-2.0, 2.0] as [Float] {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.11, height: 1.55))
            post.geometry?.firstMaterial = bark
            post.position = p + SCNVector3(x, 0.78, -9.0)
            post.castsShadow = true
            root.addChildNode(post)
        }
        for side: Float in [-1, 1] {
            let leaf = SCNNode()
            let kick = SCNNode(geometry: SCNBox(width: 1.7, height: 0.5, length: 0.09, chamferRadius: 0.015))
            kick.geometry?.firstMaterial = bark
            kick.position = SCNVector3(side * 0.85, 0.28, 0)
            leaf.addChildNode(kick)
            for y: Float in [0.7, 1.05] {
                let rail = SCNNode(geometry: SCNBox(width: 1.65, height: 0.09, length: 0.07, chamferRadius: 0.01))
                rail.geometry?.firstMaterial = wood
                rail.position = SCNVector3(side * 0.85, y, 0)
                leaf.addChildNode(rail)
            }
            for hy: Float in [0.25, 0.7, 1.15] {
                let hinge = SCNNode(geometry: SCNCylinder(radius: 0.035, height: 0.12))
                hinge.geometry?.firstMaterial = metal
                hinge.eulerAngles.z = .pi / 2
                hinge.position = SCNVector3(0, hy, 0)
                leaf.addChildNode(hinge)
            }
            leaf.position = p + SCNVector3(side * 2.0, 0, -9.0)
            leaf.eulerAngles.y = side * 0.55
            root.addChildNode(leaf)
        }
    }

    /// Soft house kitchen-garden edge — dry dirt + herb pots (B13/B15 home densify)
    private static func addHouseKitchenGardenEdge(to root: SCNNode, at p: SCNVector3) {
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.97
        for i in 0..<5 {
            let bed = SCNNode(geometry: SCNCylinder(radius: CGFloat(0.55 + Float(i % 2) * 0.1), height: 0.08))
            bed.geometry?.firstMaterial = dirt
            bed.position = p + SCNVector3(-3.2 + Float(i) * 0.85, 0.04, 3.4 + Float(i % 2) * 0.25)
            bed.scale = SCNVector3(1.3, 1, 0.75)
            root.addChildNode(bed)
            let pot = SCNNode(geometry: SCNCylinder(radius: 0.16, height: 0.22))
            pot.geometry?.firstMaterial = Materials3D.matte(RanchPalette.terracotta, roughness: 0.92)
            pot.position = p + SCNVector3(-3.2 + Float(i) * 0.85, 0.2, 3.4)
            root.addChildNode(pot)
            let herb = Materials3D.foliage([RanchPalette.sage, RanchPalette.meadow, RanchPalette.sageDeep][i % 3])
            for b in 0..<3 {
                let blade = GeometryKit3D.taperedBlade(width: 0.04, height: 0.28, material: herb, curve: 0.14)
                blade.position = p + SCNVector3(-3.2 + Float(i) * 0.85, 0.3, 3.4)
                blade.eulerAngles.y = Float(b) * 2.0
                root.addChildNode(blade)
            }
        }
    }

    /// Soft Gary saddle rack — stacked trees + blankets (design-42 tack shop)
    private static func addGarySaddleRack(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let light = Materials3D.wood(RanchPalette.woodLight)
        for x in [-0.55, 0.55] as [Float] {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.07, height: 1.6))
            post.geometry?.firstMaterial = wood
            post.position = p + SCNVector3(1.8 + x, 0.8, 2.4)
            post.castsShadow = true
            root.addChildNode(post)
        }
        for y: Float in [0.7, 1.15] {
            let rail = SCNNode(geometry: SCNCylinder(radius: 0.045, height: 1.3))
            rail.geometry?.firstMaterial = light
            rail.eulerAngles.z = .pi / 2
            rail.position = p + SCNVector3(1.8, y, 2.4)
            root.addChildNode(rail)
        }
        // Soft saddle trees
        for i in 0..<2 {
            let tree = SCNNode(geometry: SCNTorus(ringRadius: 0.22, pipeRadius: 0.06))
            tree.geometry?.firstMaterial = Materials3D.satin(
                UIColor(red: 0.32, green: 0.2, blue: 0.12, alpha: 1), roughness: 0.7
            )
            tree.eulerAngles.y = .pi / 2
            tree.position = p + SCNVector3(1.55 + Float(i) * 0.5, 1.25, 2.4)
            root.addChildNode(tree)
            let blanket = SCNNode(geometry: SCNBox(width: 0.4, height: 0.06, length: 0.5, chamferRadius: 0.015))
            blanket.geometry?.firstMaterial = Materials3D.satin(
                [RanchPalette.terracotta, RanchPalette.accent][i], roughness: 0.72
            )
            blanket.position = p + SCNVector3(1.55 + Float(i) * 0.5, 1.15, 2.4)
            root.addChildNode(blanket)
        }
    }

    /// Soft beach tide wrack — drift boards + dry sand pads (B13/B15 shoreline)
    private static func addBeachTideWrack(to root: SCNNode, at p: SCNVector3) {
        let sand = Materials3D.matte(RanchPalette.sand, roughness: 0.96)
        for i in 0..<6 {
            let a = Float(i) / 6 * (.pi * 1.2) - 0.3
            let pad = SCNNode(geometry: SCNCylinder(radius: CGFloat(0.7 + Float(i % 3) * 0.15), height: 0.04))
            pad.geometry?.firstMaterial = sand
            pad.position = p + SCNVector3(cos(a) * 3.5, 0.02, sin(a) * 2.2 - 1.5)
            pad.scale = SCNVector3(1.4, 1, 0.8)
            root.addChildNode(pad)
        }
        let wood = Materials3D.wood(RanchPalette.bark)
        for i in 0..<4 {
            let board = SCNNode(geometry: SCNBox(
                width: CGFloat(0.9 + Float(i % 2) * 0.4),
                height: 0.08,
                length: CGFloat(0.18 + Float(i % 3) * 0.05),
                chamferRadius: 0.02
            ))
            board.geometry?.firstMaterial = wood
            board.position = p + SCNVector3(Float(i) * 0.9 - 1.5, 0.06, -2.8 + Float(i % 2) * 0.4)
            board.eulerAngles.y = Float(i) * 0.35 - 0.4
            board.castsShadow = true
            root.addChildNode(board)
        }
        // Soft kelp strand (visual only — mer treat path)
        let kelp = Materials3D.foliage(RanchPalette.sageDeep)
        for i in 0..<5 {
            let blade = GeometryKit3D.taperedBlade(width: 0.05, height: CGFloat(0.4 + Float(i) * 0.08), material: kelp, curve: 0.2)
            blade.position = p + SCNVector3(-2.2 + Float(i) * 0.15, 0.05, -3.2)
            blade.eulerAngles.y = Float(i) * 0.5
            root.addChildNode(blade)
        }
    }

    /// Soft barrel practice drum + cones (Olivia arena densify)
    private static func addBarrelPracticeDrum(to root: SCNNode, at p: SCNVector3) {
        let drum = SCNNode(geometry: SCNCylinder(radius: 0.45, height: 0.95))
        drum.geometry?.firstMaterial = Materials3D.satin(RanchPalette.terracotta, roughness: 0.55)
        drum.position = p + SCNVector3(4.5, 0.48, 3.2)
        drum.castsShadow = true
        root.addChildNode(drum)
        let rim = SCNNode(geometry: SCNTorus(ringRadius: 0.46, pipeRadius: 0.03))
        rim.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.5)
        rim.position = p + SCNVector3(4.5, 0.9, 3.2)
        root.addChildNode(rim)
        for i in 0..<4 {
            let a = Float(i) / 4 * (.pi * 2)
            let cone = SCNNode(geometry: SCNCone(topRadius: 0.02, bottomRadius: 0.14, height: 0.35))
            cone.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.6)
            cone.position = p + SCNVector3(4.5 + cos(a) * 1.3, 0.18, 3.2 + sin(a) * 1.3)
            root.addChildNode(cone)
        }
    }

    /// Soft well winch + hanging bucket (design-42 free well water)
    private static func addWellWinchBucket(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.55)
        let winch = SCNNode(geometry: SCNCylinder(radius: 0.12, height: 0.45))
        winch.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        winch.eulerAngles.z = .pi / 2
        winch.position = p + SCNVector3(0, 1.85, 0)
        root.addChildNode(winch)
        let crank = SCNNode(geometry: SCNBox(width: 0.06, height: 0.35, length: 0.06, chamferRadius: 0.01))
        crank.geometry?.firstMaterial = metal
        crank.position = p + SCNVector3(0.35, 1.85, 0)
        root.addChildNode(crank)
        let rope = SCNNode(geometry: SCNCylinder(radius: 0.015, height: 1.1))
        rope.geometry?.firstMaterial = Materials3D.satin(RanchPalette.bark, roughness: 0.85)
        rope.position = p + SCNVector3(-0.2, 1.2, 0.25)
        root.addChildNode(rope)
        let bucket = SCNNode(geometry: SCNCylinder(radius: 0.16, height: 0.28))
        bucket.geometry?.firstMaterial = Materials3D.wood(RanchPalette.ochre)
        bucket.position = p + SCNVector3(-0.2, 0.55, 0.25)
        bucket.castsShadow = true
        root.addChildNode(bucket)
        let water = SCNNode(geometry: SCNCylinder(radius: 0.13, height: 0.04))
        water.geometry?.firstMaterial = Materials3D.water()
        water.position = p + SCNVector3(-0.2, 0.68, 0.25)
        root.addChildNode(water)
    }

    /// Soft wash brush wall — care loop densify (design-42 wash/brush)
    private static func addWashBrushWall(to root: SCNNode, at p: SCNVector3) {
        let board = SCNNode(geometry: SCNBox(width: 1.2, height: 0.7, length: 0.08, chamferRadius: 0.02))
        board.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        board.position = p + SCNVector3(-2.0, 1.2, 0.8)
        board.castsShadow = true
        root.addChildNode(board)
        for i in 0..<5 {
            let handle = SCNNode(geometry: SCNCylinder(radius: 0.025, height: 0.35))
            handle.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            handle.position = p + SCNVector3(-2.4 + Float(i) * 0.22, 1.15, 0.9)
            handle.eulerAngles.x = 0.4
            root.addChildNode(handle)
            let bristle = SCNNode(geometry: SCNBox(width: 0.08, height: 0.1, length: 0.08, chamferRadius: 0.01))
            bristle.geometry?.firstMaterial = Materials3D.matte(RanchPalette.cream, roughness: 0.9)
            bristle.position = p + SCNVector3(-2.4 + Float(i) * 0.22, 0.95, 0.98)
            root.addChildNode(bristle)
        }
        let comb = SCNNode(geometry: SCNBox(width: 0.06, height: 0.28, length: 0.04, chamferRadius: 0.008))
        comb.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.3)
        comb.position = p + SCNVector3(-1.55, 1.35, 0.9)
        root.addChildNode(comb)
    }

    /// Soft Frank seed bins + rake (design-42 plant shop)
    private static func addFrankSeedBins(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        for i in 0..<4 {
            let bin = SCNNode(geometry: SCNBox(width: 0.45, height: 0.4, length: 0.45, chamferRadius: 0.03))
            bin.geometry?.firstMaterial = wood
            bin.position = p + SCNVector3(Float(i) * 0.6 - 0.9, 0.22, 2.55)
            bin.castsShadow = true
            root.addChildNode(bin)
            let seed = SCNNode(geometry: SCNCylinder(radius: 0.16, height: 0.08))
            seed.geometry?.firstMaterial = Materials3D.matte(
                [RanchPalette.ochre, RanchPalette.dirt, RanchPalette.meadow, RanchPalette.sand][i],
                roughness: 0.95
            )
            seed.position = p + SCNVector3(Float(i) * 0.6 - 0.9, 0.45, 2.55)
            root.addChildNode(seed)
        }
        let rake = SCNNode(geometry: SCNCylinder(radius: 0.025, height: 1.3))
        rake.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        rake.position = p + SCNVector3(1.5, 0.65, 2.4)
        rake.eulerAngles.x = -0.4
        root.addChildNode(rake)
        let head = SCNNode(geometry: SCNBox(width: 0.4, height: 0.05, length: 0.12, chamferRadius: 0.01))
        head.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.4)
        head.position = p + SCNVector3(1.5, 0.12, 2.65)
        root.addChildNode(head)
    }

    /// Soft Ray clothing rail with hanging garments (design-42 clothes shop)
    private static func addRayClothingRail(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for x in [-0.7, 0.7] as [Float] {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.05, height: 1.7))
            post.geometry?.firstMaterial = wood
            post.position = p + SCNVector3(x, 0.85, 2.45)
            post.castsShadow = true
            root.addChildNode(post)
        }
        let rail = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 1.5))
        rail.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.5)
        rail.eulerAngles.z = .pi / 2
        rail.position = p + SCNVector3(0, 1.55, 2.45)
        root.addChildNode(rail)
        let colors: [UIColor] = [RanchPalette.terracotta, RanchPalette.accent, RanchPalette.ochre, RanchPalette.cream]
        for i in 0..<4 {
            let shirt = SCNNode(geometry: SCNBox(width: 0.28, height: 0.45, length: 0.06, chamferRadius: 0.02))
            shirt.geometry?.firstMaterial = Materials3D.satin(colors[i], roughness: 0.65)
            shirt.position = p + SCNVector3(Float(i) * 0.35 - 0.52, 1.25, 2.45)
            root.addChildNode(shirt)
        }
    }

    /// Soft meadow wildflower drift — photo turf pads + blooms (B14 no voxel lawn)
    private static func addMeadowWildflowerDrift(to root: SCNNode, at p: SCNVector3) {
        let turf = Materials3D.grass()
        turf.roughness.contents = 0.98
        let blooms: [UIColor] = [RanchPalette.ochre, RanchPalette.terracotta, RanchPalette.cream, RanchPalette.accent]
        for i in 0..<10 {
            let ox = Float((i * 7) % 11) * 0.7 - 3.5
            let oz = Float((i * 5) % 9) * 0.8 - 3.0
            let pad = SCNNode(geometry: SCNCylinder(radius: CGFloat(0.45 + Float(i % 3) * 0.1), height: 0.035))
            pad.geometry?.firstMaterial = turf
            pad.position = p + SCNVector3(ox, 0.02, oz)
            pad.scale = SCNVector3(1.25, 1, 0.85)
            root.addChildNode(pad)
            let leaf = Materials3D.foliage(RanchPalette.meadow)
            for b in 0..<3 {
                let blade = GeometryKit3D.taperedBlade(width: 0.045, height: 0.3, material: leaf, curve: 0.14)
                blade.position = p + SCNVector3(ox + Float(b) * 0.08 - 0.08, 0.04, oz)
                blade.eulerAngles.y = Float(b + i) * 0.9
                root.addChildNode(blade)
            }
            let bloom = SCNNode(geometry: SCNSphere(radius: 0.05))
            bloom.geometry?.firstMaterial = Materials3D.satin(blooms[i % blooms.count], roughness: 0.6)
            bloom.position = p + SCNVector3(ox, 0.28, oz)
            root.addChildNode(bloom)
        }
    }

    /// Soft jump course brush line — irregular foliage boxes (HT schooling)
    private static func addJumpCourseBrushLine(to root: SCNNode, at p: SCNVector3) {
        let leaf = Materials3D.foliage(RanchPalette.sage)
        for i in 0..<6 {
            let ox = Float(i) * 1.1 - 2.5
            let box = SCNNode(geometry: SCNBox(
                width: CGFloat(0.7 + Float(i % 2) * 0.15),
                height: CGFloat(0.45 + Float(i % 3) * 0.08),
                length: 0.4,
                chamferRadius: 0.08
            ))
            box.geometry?.firstMaterial = leaf
            box.position = p + SCNVector3(ox, 0.28, -4.8 + Float(i % 2) * 0.2)
            box.castsShadow = true
            root.addChildNode(box)
            for b in 0..<4 {
                let blade = GeometryKit3D.taperedBlade(width: 0.05, height: 0.35, material: leaf, curve: 0.15)
                blade.position = p + SCNVector3(ox + Float(b % 2) * 0.15 - 0.08, 0.45, -4.8)
                blade.eulerAngles.y = Float(b) * 0.8
                root.addChildNode(blade)
            }
        }
    }

    /// Soft town plaza bench pair (B13 plaza dwell densify)
    private static func addTownPlazaBenchPair(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        let bark = Materials3D.wood(RanchPalette.bark)
        for i in 0..<2 {
            let ox = Float(i) * 4.5 - 2.2
            let seat = SCNNode(geometry: SCNBox(width: 1.6, height: 0.1, length: 0.45, chamferRadius: 0.02))
            seat.geometry?.firstMaterial = wood
            seat.position = p + SCNVector3(ox, 0.42, 4.5)
            seat.castsShadow = true
            root.addChildNode(seat)
            let back = SCNNode(geometry: SCNBox(width: 1.6, height: 0.45, length: 0.08, chamferRadius: 0.02))
            back.geometry?.firstMaterial = wood
            back.position = p + SCNVector3(ox, 0.7, 4.7)
            root.addChildNode(back)
            for x in [-0.65, 0.65] as [Float] {
                let leg = SCNNode(geometry: SCNBox(width: 0.08, height: 0.4, length: 0.08, chamferRadius: 0.01))
                leg.geometry?.firstMaterial = bark
                leg.position = p + SCNVector3(ox + x, 0.2, 4.5)
                root.addChildNode(leg)
            }
        }
    }

    /// Soft show steward booth — townsfolk show hosts (design-42 Bob/Abby/Hilary/Olivia)
    private static func addShowStewardBooth(to root: SCNNode, at p: SCNVector3, label: String) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        let bark = Materials3D.wood(RanchPalette.bark)
        let booth = SCNNode(geometry: SCNBox(width: 1.4, height: 1.1, length: 1.0, chamferRadius: 0.04))
        booth.geometry?.firstMaterial = wood
        booth.position = p + SCNVector3(6.8, 0.55, -5.2)
        booth.castsShadow = true
        root.addChildNode(booth)
        let roof = SCNNode(geometry: SCNBox(width: 1.7, height: 0.1, length: 1.3, chamferRadius: 0.02))
        roof.geometry?.firstMaterial = Materials3D.shingles()
        roof.position = p + SCNVector3(6.8, 1.25, -5.2)
        roof.eulerAngles.x = -0.08
        root.addChildNode(roof)
        let post = SCNNode(geometry: SCNCylinder(radius: 0.06, height: 1.5))
        post.geometry?.firstMaterial = bark
        post.position = p + SCNVector3(6.1, 0.75, -5.2)
        root.addChildNode(post)
        let board = SCNNode(geometry: SCNBox(width: 0.7, height: 0.28, length: 0.05, chamferRadius: 0.015))
        board.geometry?.firstMaterial = Materials3D.wood(RanchPalette.cream)
        board.position = p + SCNVector3(6.8, 1.0, -4.65)
        root.addChildNode(board)
        let text = SCNText(string: label, extrusionDepth: 0.015)
        text.font = UIFont(name: "Georgia-Bold", size: 0.14) ?? .systemFont(ofSize: 0.14, weight: .bold)
        text.firstMaterial = Materials3D.satin(RanchPalette.hudInk, roughness: 0.5)
        let node = SCNNode(geometry: text)
        let (bmin, bmax) = node.boundingBox
        node.pivot = SCNMatrix4MakeTranslation((bmin.x + bmax.x) / 2, bmin.y, 0)
        node.position = p + SCNVector3(6.8, 0.92, -4.62)
        root.addChildNode(node)
    }

    /// Soft dry dirt approaches to show arenas (B13/B15 path continuity)
    private static func addArenaApproachDirt(to root: SCNNode) {
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.97
        dirt.metalness.contents = 0.0
        let hubs: [WorldPlace] = [.jumpArena, .dressageArena, .barrelArena, .raceTrack]
        for place in hubs {
            let c = WorldCoords3D.place(place)
            for i in 0..<5 {
                let t = Float(i) / 4
                let pad = SCNNode(geometry: SCNCylinder(radius: CGFloat(0.7 + Float(i % 2) * 0.15), height: 0.04))
                pad.geometry?.firstMaterial = dirt
                pad.position = SCNVector3(c.x - 2.5 + t * 2.0, 0.02, c.z + 6.5 - t * 1.2)
                pad.scale = SCNVector3(1.3, 1, 0.85)
                root.addChildNode(pad)
            }
        }
    }

    /// Soft lawn dry turf patches — photo grass, roughness 0.98 (B14/B15)
    private static func addLawnDryTurfPatches(to root: SCNNode, at p: SCNVector3) {
        let turf = Materials3D.grass()
        turf.roughness.contents = 0.98
        turf.metalness.contents = 0.0
        for i in 0..<8 {
            let ox = Float((i * 3) % 7) * 0.9 - 2.8
            let oz = Float((i * 5) % 6) * 0.85 - 2.0
            let pad = SCNNode(geometry: SCNCylinder(radius: CGFloat(0.65 + Float(i % 3) * 0.12), height: 0.035))
            pad.geometry?.firstMaterial = turf
            pad.position = p + SCNVector3(ox, 0.015, oz)
            pad.scale = SCNVector3(1.35 + Float(i % 2) * 0.2, 1, 0.8)
            root.addChildNode(pad)
        }
    }

    /// Soft forest resource stumps + axe (design-42 forest resources)
    private static func addForestResourceStumps(to root: SCNNode, at p: SCNVector3) {
        let bark = Materials3D.wood(RanchPalette.bark)
        for i in 0..<4 {
            let stump = SCNNode(geometry: SCNCylinder(radius: CGFloat(0.28 + Float(i % 2) * 0.08), height: 0.35))
            stump.geometry?.firstMaterial = bark
            stump.position = p + SCNVector3(Float(i) * 1.4 - 2.0, 0.18, 3.5 + Float(i % 2) * 0.4)
            stump.castsShadow = true
            root.addChildNode(stump)
            let rings = SCNNode(geometry: SCNCylinder(radius: CGFloat(0.26 + Float(i % 2) * 0.08), height: 0.02))
            rings.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
            rings.position = p + SCNVector3(Float(i) * 1.4 - 2.0, 0.37, 3.5 + Float(i % 2) * 0.4)
            root.addChildNode(rings)
        }
        let axe = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 0.9))
        axe.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        axe.position = p + SCNVector3(1.2, 0.5, 3.3)
        axe.eulerAngles.x = -0.5
        root.addChildNode(axe)
        let head = SCNNode(geometry: SCNBox(width: 0.22, height: 0.08, length: 0.12, chamferRadius: 0.01))
        head.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.55)
        head.position = p + SCNVector3(1.2, 0.2, 3.55)
        root.addChildNode(head)
    }

    /// Soft barn tack shelf jars / oil cans (care densify)
    private static func addBarnTackShelfJars(to root: SCNNode, at p: SCNVector3) {
        for i in 0..<5 {
            let jar = SCNNode(geometry: SCNCylinder(radius: CGFloat(0.08 + Float(i % 2) * 0.02), height: 0.2))
            jar.geometry?.firstMaterial = Materials3D.satin(
                [RanchPalette.ochre, RanchPalette.cream, RanchPalette.bark, RanchPalette.accent, RanchPalette.stone][i],
                roughness: 0.55
            )
            jar.position = p + SCNVector3(4.35, 1.85, Float(i) * 0.55 - 1.1)
            root.addChildNode(jar)
        }
        let oil = SCNNode(geometry: SCNBox(width: 0.15, height: 0.25, length: 0.1, chamferRadius: 0.02))
        oil.geometry?.firstMaterial = Materials3D.satin(RanchPalette.hudInk, roughness: 0.4, metalness: 0.3)
        oil.position = p + SCNVector3(4.35, 1.9, 1.8)
        root.addChildNode(oil)
    }

    /// Soft dressage letter cones at A/C — HT arena markers densify
    private static func addDressageLetterCones(to root: SCNNode, at p: SCNVector3) {
        let cream = Materials3D.satin(RanchPalette.cream, roughness: 0.65)
        for (x, z) in [(0, 5.0), (0, -5.0), (-5.6, 0), (5.6, 0)] as [(Float, Float)] {
            let cone = SCNNode(geometry: SCNCone(topRadius: 0.02, bottomRadius: 0.18, height: 0.4))
            cone.geometry?.firstMaterial = cream
            cone.position = p + SCNVector3(x, 0.2, z)
            cone.castsShadow = true
            root.addChildNode(cone)
            let band = SCNNode(geometry: SCNTorus(ringRadius: 0.12, pipeRadius: 0.02))
            band.geometry?.firstMaterial = Materials3D.satin(RanchPalette.terracotta, roughness: 0.55)
            band.position = p + SCNVector3(x, 0.12, z)
            root.addChildNode(band)
        }
    }

    /// Soft pasture corner run-in shelter (design-42 turnout densify)
    private static func addPastureCornerShelter(to root: SCNNode, at p: SCNVector3) {
        let siding = Materials3D.barnSiding()
        let wood = Materials3D.wood(RanchPalette.bark)
        let back = SCNNode(geometry: SCNBox(width: 3.2, height: 2.0, length: 0.18, chamferRadius: 0.03))
        back.geometry?.firstMaterial = siding
        back.position = p + SCNVector3(-7.5, 1.0, -7.0)
        back.castsShadow = true
        root.addChildNode(back)
        for x in [-1.5, 1.5] as [Float] {
            let side = SCNNode(geometry: SCNBox(width: 0.18, height: 2.0, length: 2.2, chamferRadius: 0.03))
            side.geometry?.firstMaterial = siding
            side.position = p + SCNVector3(-7.5 + x, 1.0, -6.0)
            root.addChildNode(side)
        }
        let roof = SCNNode(geometry: SCNBox(width: 3.5, height: 0.14, length: 2.6, chamferRadius: 0.02))
        roof.geometry?.firstMaterial = Materials3D.shingles()
        roof.position = p + SCNVector3(-7.5, 2.15, -6.2)
        roof.eulerAngles.x = -0.12
        root.addChildNode(roof)
        for x in [-1.4, 1.4] as [Float] {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.1, height: 2.1))
            post.geometry?.firstMaterial = wood
            post.position = p + SCNVector3(-7.5 + x, 1.05, -5.1)
            root.addChildNode(post)
        }
        let straw = SCNNode(geometry: SCNBox(width: 2.8, height: 0.08, length: 1.8, chamferRadius: 0.02))
        straw.geometry?.firstMaterial = Materials3D.hay()
        straw.position = p + SCNVector3(-7.5, 0.05, -6.2)
        root.addChildNode(straw)
    }

    /// Soft beach boardwalk planks (B13 shoreline path densify)
    private static func addBeachBoardwalkPlanks(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        for i in 0..<8 {
            let plank = SCNNode(geometry: SCNBox(width: 1.4, height: 0.07, length: 0.35, chamferRadius: 0.015))
            plank.geometry?.firstMaterial = wood
            plank.position = p + SCNVector3(2.5, 0.05, -1.5 + Float(i) * 0.42)
            plank.eulerAngles.y = Float(i % 2) * 0.04 - 0.02
            plank.castsShadow = true
            root.addChildNode(plank)
        }
        for z in [-1.4, 1.6] as [Float] {
            let beam = SCNNode(geometry: SCNBox(width: 0.12, height: 0.12, length: 3.5, chamferRadius: 0.02))
            beam.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            beam.position = p + SCNVector3(2.0 + (z > 0 ? 1.0 : 0), 0.02, z)
            root.addChildNode(beam)
        }
    }

    /// Soft garden row marker stakes (design-42 farm plant densify)
    private static func addGardenRowLabels(to root: SCNNode, at p: SCNVector3) {
        let labels = ["Carrots", "Lettuce", "Beans"]
        for (i, title) in labels.enumerated() {
            let stake = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 0.55))
            stake.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            stake.position = p + SCNVector3(-2.0, 0.28, Float(i) * 1.4 - 1.4)
            root.addChildNode(stake)
            let board = SCNNode(geometry: SCNBox(width: 0.55, height: 0.18, length: 0.04, chamferRadius: 0.01))
            board.geometry?.firstMaterial = Materials3D.wood(RanchPalette.cream)
            board.position = p + SCNVector3(-2.0, 0.55, Float(i) * 1.4 - 1.4)
            root.addChildNode(board)
            let text = SCNText(string: title, extrusionDepth: 0.01)
            text.font = UIFont(name: "Georgia", size: 0.09) ?? .systemFont(ofSize: 0.09)
            text.firstMaterial = Materials3D.satin(RanchPalette.hudInk, roughness: 0.55)
            let node = SCNNode(geometry: text)
            let (bmin, bmax) = node.boundingBox
            node.pivot = SCNMatrix4MakeTranslation((bmin.x + bmax.x) / 2, bmin.y, 0)
            node.position = p + SCNVector3(-2.0, 0.48, Float(i) * 1.4 - 1.37)
            root.addChildNode(node)
        }
    }

    /// Soft race paddock fence spur (B107 densify)
    private static func addRacePaddockFence(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.cream)
        for i in 0..<6 {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.06, height: 1.15))
            post.geometry?.firstMaterial = wood
            post.position = p + SCNVector3(-7.5, 0.58, Float(i) * 1.3 - 2.5)
            post.castsShadow = true
            root.addChildNode(post)
            if i < 5 {
                for y: Float in [0.4, 0.85] {
                    let rail = SCNNode(geometry: SCNBox(width: 0.07, height: 0.08, length: 1.25, chamferRadius: 0.01))
                    rail.geometry?.firstMaterial = wood
                    rail.position = p + SCNVector3(-7.5, y, Float(i) * 1.3 - 2.5 + 0.65)
                    root.addChildNode(rail)
                }
            }
        }
    }

    /// Soft house chimney stack densify (HT homestead silhouette)
    private static func addHouseChimneySmokeStack(to root: SCNNode, at p: SCNVector3) {
        let stone = Materials3D.matte(RanchPalette.stone, roughness: 0.92)
        let stack = SCNNode(geometry: SCNBox(width: 0.55, height: 1.8, length: 0.55, chamferRadius: 0.04))
        stack.geometry?.firstMaterial = stone
        stack.position = p + SCNVector3(-1.2, 4.2, -0.8)
        stack.castsShadow = true
        root.addChildNode(stack)
        let cap = SCNNode(geometry: SCNBox(width: 0.7, height: 0.12, length: 0.7, chamferRadius: 0.02))
        cap.geometry?.firstMaterial = Materials3D.matte(RanchPalette.bark, roughness: 0.9)
        cap.position = p + SCNVector3(-1.2, 5.15, -0.8)
        root.addChildNode(cap)
        // Soft pot
        let pot = SCNNode(geometry: SCNCylinder(radius: 0.12, height: 0.25))
        pot.geometry?.firstMaterial = Materials3D.satin(RanchPalette.terracotta, roughness: 0.7)
        pot.position = p + SCNVector3(-1.2, 5.35, -0.8)
        root.addChildNode(pot)
    }

    /// Soft orchard fence spur (B13 farm edge densify)
    private static func addOrchardFenceSpur(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let light = Materials3D.wood(RanchPalette.woodLight)
        for i in 0..<7 {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.06, height: 1.2))
            post.geometry?.firstMaterial = wood
            post.position = p + SCNVector3(Float(i) * 1.35 - 4.0, 0.6, 4.5)
            post.castsShadow = true
            root.addChildNode(post)
            if i < 6 {
                for y: Float in [0.4, 0.85] {
                    let rail = SCNNode(geometry: SCNBox(width: 1.3, height: 0.07, length: 0.07, chamferRadius: 0.01))
                    rail.geometry?.firstMaterial = light
                    rail.position = p + SCNVector3(Float(i) * 1.35 - 4.0 + 0.65, y, 4.5)
                    root.addChildNode(rail)
                }
            }
        }
    }

    /// Soft meadow picnic set — blanket + basket (design-42 free roam densify)
    private static func addMeadowPicnicBlanketSet(to root: SCNNode, at p: SCNVector3) {
        let blanket = SCNNode(geometry: SCNBox(width: 1.6, height: 0.03, length: 1.2, chamferRadius: 0.01))
        blanket.geometry?.firstMaterial = Materials3D.satin(RanchPalette.terracotta, roughness: 0.75)
        blanket.position = p + SCNVector3(-2.5, 0.02, 2.0)
        blanket.eulerAngles.y = 0.3
        root.addChildNode(blanket)
        let stripe = SCNNode(geometry: SCNBox(width: 1.55, height: 0.02, length: 0.12, chamferRadius: 0.005))
        stripe.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.7)
        stripe.position = p + SCNVector3(-2.5, 0.035, 2.0)
        stripe.eulerAngles.y = 0.3
        root.addChildNode(stripe)
        let basket = SCNNode(geometry: SCNCylinder(radius: 0.22, height: 0.28))
        basket.geometry?.firstMaterial = Materials3D.wood(RanchPalette.ochre)
        basket.position = p + SCNVector3(-2.0, 0.18, 1.6)
        basket.castsShadow = true
        root.addChildNode(basket)
        let lid = SCNNode(geometry: SCNCylinder(radius: 0.23, height: 0.04))
        lid.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        lid.position = p + SCNVector3(-2.0, 0.34, 1.6)
        root.addChildNode(lid)
    }

    /// Soft jump judge corner flags (Hilary arena densify)
    private static func addJumpJudgeFlags(to root: SCNNode, at p: SCNVector3) {
        for (x, z) in [(-6.5, 5.5), (6.5, 5.5)] as [(Float, Float)] {
            let pole = SCNNode(geometry: SCNCylinder(radius: 0.035, height: 2.0))
            pole.geometry?.firstMaterial = Materials3D.wood(RanchPalette.cream)
            pole.position = p + SCNVector3(x, 1.0, z)
            pole.castsShadow = true
            root.addChildNode(pole)
            let flag = SCNNode(geometry: SCNBox(width: 0.55, height: 0.35, length: 0.03, chamferRadius: 0.01))
            flag.geometry?.firstMaterial = Materials3D.satin(RanchPalette.accent, roughness: 0.6)
            flag.position = p + SCNVector3(x + (x < 0 ? -0.3 : 0.3), 1.7, z)
            root.addChildNode(flag)
        }
    }

    /// Soft wash hose reel cart (care densify — design-42 wash)
    private static func addWashHoseReelCart(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let cart = SCNNode(geometry: SCNBox(width: 0.7, height: 0.35, length: 0.5, chamferRadius: 0.03))
        cart.geometry?.firstMaterial = wood
        cart.position = p + SCNVector3(1.8, 0.35, -1.5)
        cart.castsShadow = true
        root.addChildNode(cart)
        let reel = SCNNode(geometry: SCNTorus(ringRadius: 0.22, pipeRadius: 0.05))
        reel.geometry?.firstMaterial = Materials3D.satin(RanchPalette.meadow, roughness: 0.65)
        reel.eulerAngles.y = .pi / 2
        reel.position = p + SCNVector3(1.8, 0.7, -1.5)
        root.addChildNode(reel)
        for x in [-0.25, 0.25] as [Float] {
            let wheel = SCNNode(geometry: SCNTorus(ringRadius: 0.14, pipeRadius: 0.03))
            wheel.geometry?.firstMaterial = Materials3D.satin(RanchPalette.hudInk, roughness: 0.55)
            wheel.eulerAngles.y = .pi / 2
            wheel.position = p + SCNVector3(1.8 + x, 0.16, -1.5)
            root.addChildNode(wheel)
        }
    }

    /// Soft barrel alley guide poles (Olivia densify)
    private static func addBarrelAlleyPoles(to root: SCNNode, at p: SCNVector3) {
        for i in 0..<5 {
            let pole = SCNNode(geometry: SCNCylinder(radius: 0.05, height: 1.3))
            pole.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.6)
            pole.position = p + SCNVector3(-4.5, 0.65, Float(i) * 1.5 - 3.0)
            pole.castsShadow = true
            root.addChildNode(pole)
            let tip = SCNNode(geometry: SCNSphere(radius: 0.08))
            tip.geometry?.firstMaterial = Materials3D.satin(RanchPalette.terracotta, roughness: 0.55)
            tip.position = p + SCNVector3(-4.5, 1.35, Float(i) * 1.5 - 3.0)
            root.addChildNode(tip)
        }
    }

    /// Soft town shop awnings — plaza densify (B13)
    private static func addTownShopAwnings(to root: SCNNode) {
        let shops: [(WorldPlace, UIColor)] = [
            (.maryTreats, RanchPalette.terracotta),
            (.garyTack, RanchPalette.ochre),
            (.rayBoutique, RanchPalette.accent),
            (.frankGarden, RanchPalette.meadow)
        ]
        for (place, color) in shops {
            let p = WorldCoords3D.place(place)
            let awning = SCNNode(geometry: SCNBox(width: 2.4, height: 0.08, length: 1.0, chamferRadius: 0.02))
            awning.geometry?.firstMaterial = Materials3D.satin(color, roughness: 0.7)
            awning.position = p + SCNVector3(0, 2.35, 1.8)
            awning.eulerAngles.x = -0.25
            awning.castsShadow = true
            root.addChildNode(awning)
            for x in [-1.1, 1.1] as [Float] {
                let strut = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 0.9))
                strut.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
                strut.position = p + SCNVector3(x, 1.95, 2.1)
                strut.eulerAngles.x = 0.35
                root.addChildNode(strut)
            }
        }
    }

    /// Soft forest pine-needle carpet — dry matte (B14/B15 forest floor)
    private static func addForestPineNeedleCarpet(to root: SCNNode, at p: SCNVector3) {
        let needles = Materials3D.matte(
            UIColor(red: 0.42, green: 0.38, blue: 0.28, alpha: 1),
            roughness: 0.98
        )
        for i in 0..<9 {
            let ox = Float((i * 4) % 10) * 0.85 - 4.0
            let oz = Float((i * 7) % 9) * 0.9 - 3.5
            let pad = SCNNode(geometry: SCNCylinder(radius: CGFloat(0.7 + Float(i % 3) * 0.15), height: 0.03))
            pad.geometry?.firstMaterial = needles
            pad.position = p + SCNVector3(ox, 0.015, oz)
            pad.scale = SCNVector3(1.3, 1, 0.85)
            root.addChildNode(pad)
        }
    }

    /// Soft barn manure wheelbarrow (care densify)
    private static func addBarnManureWheelbarrow(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        let tub = SCNNode(geometry: SCNBox(width: 1.0, height: 0.4, length: 0.65, chamferRadius: 0.05))
        tub.geometry?.firstMaterial = wood
        tub.position = p + SCNVector3(-1.8, 0.45, 5.5)
        tub.castsShadow = true
        root.addChildNode(tub)
        let handles = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 0.9))
        handles.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        handles.eulerAngles.z = .pi / 2
        handles.position = p + SCNVector3(-2.5, 0.55, 5.5)
        root.addChildNode(handles)
        let wheel = SCNNode(geometry: SCNTorus(ringRadius: 0.22, pipeRadius: 0.04))
        wheel.geometry?.firstMaterial = Materials3D.satin(RanchPalette.hudInk, roughness: 0.55)
        wheel.eulerAngles.y = .pi / 2
        wheel.position = p + SCNVector3(-1.2, 0.25, 5.5)
        root.addChildNode(wheel)
        let load = SCNNode(geometry: SCNSphere(radius: 0.22))
        load.geometry?.firstMaterial = Materials3D.matte(RanchPalette.dirt, roughness: 0.95)
        load.position = p + SCNVector3(-1.8, 0.7, 5.5)
        load.scale = SCNVector3(1.4, 0.7, 1.1)
        root.addChildNode(load)
    }

    /// Soft pasture mineral / salt block stand
    private static func addPastureMineralBlock(to root: SCNNode, at p: SCNVector3) {
        let stand = SCNNode(geometry: SCNBox(width: 0.5, height: 0.5, length: 0.5, chamferRadius: 0.03))
        stand.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        stand.position = p + SCNVector3(6.5, 0.25, 2.0)
        stand.castsShadow = true
        root.addChildNode(stand)
        let block = SCNNode(geometry: SCNBox(width: 0.35, height: 0.28, length: 0.35, chamferRadius: 0.02))
        block.geometry?.firstMaterial = Materials3D.matte(RanchPalette.cream, roughness: 0.9)
        block.position = p + SCNVector3(6.5, 0.6, 2.0)
        root.addChildNode(block)
    }

    /// Soft dressage quarter-line markers (Abby densify)
    private static func addDressageQuarterLine(to root: SCNNode, at p: SCNVector3) {
        let cream = Materials3D.satin(RanchPalette.cream, roughness: 0.65)
        for z in [-2.0, 0.0, 2.0] as [Float] {
            for xSign: Float in [-1, 1] {
                let cone = SCNNode(geometry: SCNCone(topRadius: 0.015, bottomRadius: 0.1, height: 0.28))
                cone.geometry?.firstMaterial = cream
                cone.position = p + SCNVector3(xSign * 2.8, 0.14, z)
                root.addChildNode(cone)
            }
        }
    }

    /// Soft plaza fountain rim planters (town densify)
    private static func addPlazaFountainRimPlanters(to root: SCNNode, at p: SCNVector3) {
        let leaf = Materials3D.foliage(RanchPalette.sage)
        for i in 0..<6 {
            let a = Float(i) / 6 * (.pi * 2)
            let pot = SCNNode(geometry: SCNCylinder(radius: 0.22, height: 0.3))
            pot.geometry?.firstMaterial = Materials3D.matte(RanchPalette.terracotta, roughness: 0.92)
            pot.position = p + SCNVector3(cos(a) * 2.8, 0.15, sin(a) * 2.8)
            pot.castsShadow = true
            root.addChildNode(pot)
            for b in 0..<3 {
                let blade = GeometryKit3D.taperedBlade(width: 0.045, height: 0.32, material: leaf, curve: 0.14)
                blade.position = p + SCNVector3(cos(a) * 2.8, 0.3, sin(a) * 2.8)
                blade.eulerAngles.y = Float(b) * 2.1 + a
                root.addChildNode(blade)
            }
            let bloom = SCNNode(geometry: SCNSphere(radius: 0.06))
            bloom.geometry?.firstMaterial = Materials3D.satin(
                [RanchPalette.ochre, RanchPalette.terracotta, RanchPalette.cream][i % 3],
                roughness: 0.6
            )
            bloom.position = p + SCNVector3(cos(a) * 2.8, 0.48, sin(a) * 2.8)
            root.addChildNode(bloom)
        }
    }

    /// Soft house↔barn gravel ribbon — dry matte dirt stamps (B13/B15 path continuity)
    private static func addHouseBarnGravelRibbon(to root: SCNNode) {
        let house = WorldCoords3D.place(.house)
        let barn = WorldCoords3D.place(.barn)
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.98
        dirt.metalness.contents = 0.0
        for i in 0..<12 {
            let t = Float(i) / 11
            let x = house.x + (barn.x - house.x) * t
            let z = house.z + (barn.z - house.z) * t
            let pad = SCNNode(geometry: SCNCylinder(radius: CGFloat(0.55 + Float(i % 3) * 0.1), height: 0.04))
            pad.geometry?.firstMaterial = dirt
            pad.position = SCNVector3(x + Float(i % 2) * 0.25 - 0.12, 0.018, z + Float((i * 2) % 3) * 0.1 - 0.1)
            pad.scale = SCNVector3(1.45, 1, 0.75 + Float(i % 2) * 0.15)
            root.addChildNode(pad)
        }
    }

    /// Soft barn loft access ladder (HT aisle densify)
    private static func addBarnHayLoftLadder(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let light = Materials3D.wood(RanchPalette.woodLight)
        for x in [-0.25, 0.25] as [Float] {
            let rail = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 3.4))
            rail.geometry?.firstMaterial = wood
            rail.position = p + SCNVector3(2.8 + x, 1.7, -2.5)
            rail.eulerAngles.x = -0.18
            rail.castsShadow = true
            root.addChildNode(rail)
        }
        for i in 0..<8 {
            let rung = SCNNode(geometry: SCNBox(width: 0.55, height: 0.05, length: 0.08, chamferRadius: 0.01))
            rung.geometry?.firstMaterial = light
            rung.position = p + SCNVector3(2.8, 0.35 + Float(i) * 0.38, -2.5 - Float(i) * 0.05)
            root.addChildNode(rung)
        }
    }

    /// Soft wash drain grate — dry stone, not wet green (B15 care apron)
    private static func addWashSteamDrainGrate(to root: SCNNode, at p: SCNVector3) {
        let stone = Materials3D.matte(RanchPalette.stone, roughness: 0.95)
        let grate = SCNNode(geometry: SCNCylinder(radius: 0.55, height: 0.05))
        grate.geometry?.firstMaterial = stone
        grate.position = p + SCNVector3(0, 0.03, -0.4)
        root.addChildNode(grate)
        for i in 0..<5 {
            let slot = SCNNode(geometry: SCNBox(width: 0.9, height: 0.02, length: 0.04, chamferRadius: 0.005))
            slot.geometry?.firstMaterial = Materials3D.satin(RanchPalette.hudInk, roughness: 0.5, metalness: 0.4)
            slot.position = p + SCNVector3(0, 0.06, -0.7 + Float(i) * 0.15)
            root.addChildNode(slot)
        }
        let rim = SCNNode(geometry: SCNTorus(ringRadius: 0.56, pipeRadius: 0.03))
        rim.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.45, metalness: 0.35)
        rim.position = p + SCNVector3(0, 0.05, -0.4)
        root.addChildNode(rim)
    }

    /// Soft race odds / entry board (Bob densify)
    private static func addRaceOddsBoard(to root: SCNNode, at p: SCNVector3) {
        let post = SCNNode(geometry: SCNCylinder(radius: 0.07, height: 2.0))
        post.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        post.position = p + SCNVector3(7.2, 1.0, -2.5)
        post.castsShadow = true
        root.addChildNode(post)
        let board = SCNNode(geometry: SCNBox(width: 1.5, height: 1.0, length: 0.08, chamferRadius: 0.02))
        board.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        board.position = p + SCNVector3(7.2, 1.55, -2.5)
        root.addChildNode(board)
        let title = SCNText(string: "Entries", extrusionDepth: 0.015)
        title.font = UIFont(name: "Georgia-Bold", size: 0.16) ?? .systemFont(ofSize: 0.16, weight: .bold)
        title.firstMaterial = Materials3D.satin(RanchPalette.hudInk, roughness: 0.5)
        let label = SCNNode(geometry: title)
        let (bmin, bmax) = label.boundingBox
        label.pivot = SCNMatrix4MakeTranslation((bmin.x + bmax.x) / 2, bmin.y, 0)
        label.position = p + SCNVector3(7.2, 1.85, -2.45)
        root.addChildNode(label)
        for i in 0..<3 {
            let row = SCNNode(geometry: SCNBox(width: 1.2, height: 0.08, length: 0.03, chamferRadius: 0.005))
            row.geometry?.firstMaterial = Materials3D.matte(RanchPalette.cream, roughness: 0.85)
            row.position = p + SCNVector3(7.2, 1.55 - Float(i) * 0.22, -2.45)
            root.addChildNode(row)
        }
    }

    /// Soft cave approach lantern posts (B111 path densify)
    private static func addCaveLanternPosts(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for i in 0..<4 {
            let t = Float(i) / 3
            let post = SCNNode(geometry: SCNCylinder(radius: 0.06, height: 1.5))
            post.geometry?.firstMaterial = wood
            post.position = p + SCNVector3(3.5 + t * 1.5, 0.75, -3.5 - t * 1.0)
            post.castsShadow = true
            root.addChildNode(post)
            let lamp = SCNNode(geometry: SCNSphere(radius: 0.1))
            lamp.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.4)
            lamp.position = p + SCNVector3(3.5 + t * 1.5, 1.55, -3.5 - t * 1.0)
            root.addChildNode(lamp)
            let light = SCNNode()
            light.light = SCNLight()
            light.light?.type = .omni
            light.light?.color = UIColor(red: 1.0, green: 0.78, blue: 0.45, alpha: 1)
            light.light?.intensity = 180
            light.light?.attenuationStartDistance = 0.4
            light.light?.attenuationEndDistance = 6
            light.position = lamp.position
            root.addChildNode(light)
        }
    }

    /// Soft Mary treat display shelves (design-42 treat shop densify)
    private static func addMaryDisplayShelves(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        for y: Float in [0.9, 1.35] {
            let shelf = SCNNode(geometry: SCNBox(width: 1.8, height: 0.08, length: 0.4, chamferRadius: 0.02))
            shelf.geometry?.firstMaterial = wood
            shelf.position = p + SCNVector3(0, y, 1.9)
            shelf.castsShadow = true
            root.addChildNode(shelf)
            for i in 0..<4 {
                let jar = SCNNode(geometry: SCNCylinder(radius: 0.1, height: 0.22))
                jar.geometry?.firstMaterial = Materials3D.satin(
                    [RanchPalette.ochre, RanchPalette.terracotta, RanchPalette.cream, RanchPalette.accent][i],
                    roughness: 0.55
                )
                jar.position = p + SCNVector3(Float(i) * 0.4 - 0.6, y + 0.18, 1.9)
                root.addChildNode(jar)
            }
        }
    }

    /// Soft Gary bridle wall rails (tack densify)
    private static func addGaryBridleWallRails(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let rail = SCNNode(geometry: SCNBox(width: 1.6, height: 0.1, length: 0.1, chamferRadius: 0.02))
        rail.geometry?.firstMaterial = wood
        rail.position = p + SCNVector3(-1.8, 1.4, 1.9)
        rail.castsShadow = true
        root.addChildNode(rail)
        for i in 0..<5 {
            let hook = SCNNode(geometry: SCNTorus(ringRadius: 0.05, pipeRadius: 0.012))
            hook.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.5)
            hook.eulerAngles.x = .pi / 2
            hook.position = p + SCNVector3(-2.4 + Float(i) * 0.3, 1.3, 1.95)
            root.addChildNode(hook)
            let rein = SCNNode(geometry: SCNTorus(ringRadius: 0.12, pipeRadius: 0.018))
            rein.geometry?.firstMaterial = Materials3D.satin(
                [RanchPalette.bark, RanchPalette.ochre, RanchPalette.hudInk, RanchPalette.terracotta, RanchPalette.cream][i],
                roughness: 0.7
            )
            rein.eulerAngles.x = .pi / 2
            rein.position = p + SCNVector3(-2.4 + Float(i) * 0.3, 1.12, 1.95)
            root.addChildNode(rein)
        }
    }

    /// Soft jump warmup pair of standards + ground poles
    private static func addJumpWarmupStandards(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        for x in [6.5, 7.8] as [Float] {
            let std = SCNNode(geometry: SCNBox(width: 0.14, height: 1.5, length: 0.14, chamferRadius: 0.02))
            std.geometry?.firstMaterial = wood
            std.position = p + SCNVector3(x, 0.75, -3.5)
            std.castsShadow = true
            root.addChildNode(std)
        }
        let rail = SCNNode(geometry: SCNCylinder(radius: 0.05, height: 1.35))
        rail.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.6)
        rail.eulerAngles.z = .pi / 2
        rail.position = p + SCNVector3(7.15, 0.95, -3.5)
        root.addChildNode(rail)
        for i in 0..<3 {
            let pole = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 1.2))
            pole.geometry?.firstMaterial = Materials3D.satin(RanchPalette.terracotta, roughness: 0.55)
            pole.eulerAngles.z = .pi / 2
            pole.position = p + SCNVector3(7.15, 0.05, -2.5 - Float(i) * 0.7)
            root.addChildNode(pole)
        }
    }

    /// Soft meadow stone path — irregular dry pads (B14 no rectangular grass)
    private static func addMeadowStonePath(to root: SCNNode, at p: SCNVector3) {
        let stone = Materials3D.matte(RanchPalette.stone, roughness: 0.94)
        for i in 0..<9 {
            let rock = SCNNode(geometry: SCNCylinder(radius: CGFloat(0.28 + Float(i % 3) * 0.06), height: 0.06))
            rock.geometry?.firstMaterial = stone
            rock.position = p + SCNVector3(Float(i) * 0.85 - 3.5, 0.03, Float(i % 2) * 0.35 - 0.2)
            rock.scale = SCNVector3(1.2 + Float(i % 2) * 0.2, 1, 0.9)
            rock.castsShadow = true
            root.addChildNode(rock)
        }
    }

    /// Soft Rosa sale barn signage (design-42 horse seller densify)
    private static func addRosaSaleSignage(to root: SCNNode, at p: SCNVector3) {
        let post = SCNNode(geometry: SCNCylinder(radius: 0.08, height: 2.2))
        post.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        post.position = p + SCNVector3(0, 1.1, 4.2)
        post.castsShadow = true
        root.addChildNode(post)
        let board = SCNNode(geometry: SCNBox(width: 1.6, height: 0.7, length: 0.08, chamferRadius: 0.03))
        board.geometry?.firstMaterial = Materials3D.wood(RanchPalette.cream)
        board.position = p + SCNVector3(0, 1.9, 4.2)
        root.addChildNode(board)
        let text = SCNText(string: "Horses", extrusionDepth: 0.02)
        text.font = UIFont(name: "Georgia-Bold", size: 0.22) ?? .systemFont(ofSize: 0.22, weight: .bold)
        text.firstMaterial = Materials3D.satin(RanchPalette.hudInk, roughness: 0.5)
        let label = SCNNode(geometry: text)
        let (bmin, bmax) = label.boundingBox
        label.pivot = SCNMatrix4MakeTranslation((bmin.x + bmax.x) / 2, bmin.y, 0)
        label.position = p + SCNVector3(0, 1.75, 4.25)
        root.addChildNode(label)
    }

    /// Soft Juan breeding water trough (care densify)
    private static func addJuanWaterTrough(to root: SCNNode, at p: SCNVector3) {
        let trough = SCNNode(geometry: SCNBox(width: 1.8, height: 0.4, length: 0.55, chamferRadius: 0.04))
        trough.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        trough.position = p + SCNVector3(0, 0.25, 1.5)
        trough.castsShadow = true
        root.addChildNode(trough)
        let water = SCNNode(geometry: SCNBox(width: 1.55, height: 0.06, length: 0.4, chamferRadius: 0.02))
        water.geometry?.firstMaterial = Materials3D.water()
        water.position = p + SCNVector3(0, 0.42, 1.5)
        root.addChildNode(water)
        let faucet = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 0.45))
        faucet.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.55)
        faucet.position = p + SCNVector3(0.7, 0.7, 1.5)
        root.addChildNode(faucet)
    }

    /// Soft beach lifeguard / lookout post (B13 shoreline densify)
    private static func addBeachLifeguardPost(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        let deck = SCNNode(geometry: SCNBox(width: 1.4, height: 0.12, length: 1.4, chamferRadius: 0.02))
        deck.geometry?.firstMaterial = wood
        deck.position = p + SCNVector3(-3.5, 1.6, 2.5)
        deck.castsShadow = true
        root.addChildNode(deck)
        for (x, z) in [(-0.55, -0.55), (0.55, -0.55), (-0.55, 0.55), (0.55, 0.55)] as [(Float, Float)] {
            let leg = SCNNode(geometry: SCNCylinder(radius: 0.07, height: 1.6))
            leg.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            leg.position = p + SCNVector3(-3.5 + x, 0.8, 2.5 + z)
            root.addChildNode(leg)
        }
        let umbrella = SCNNode(geometry: SCNCone(topRadius: 0.05, bottomRadius: 0.7, height: 0.35))
        umbrella.geometry?.firstMaterial = Materials3D.satin(RanchPalette.terracotta, roughness: 0.65)
        umbrella.position = p + SCNVector3(-3.5, 2.2, 2.5)
        root.addChildNode(umbrella)
        let pole = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 0.7))
        pole.geometry?.firstMaterial = Materials3D.wood(RanchPalette.cream)
        pole.position = p + SCNVector3(-3.5, 1.9, 2.5)
        root.addChildNode(pole)
    }

    /// Soft orchard irrigation ditch — dry dirt banks, contained water (B15/B50)
    private static func addOrchardIrrigationCanal(to root: SCNNode, at p: SCNVector3) {
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.97
        for i in 0..<6 {
            let bank = SCNNode(geometry: SCNCylinder(radius: 0.4, height: 0.08))
            bank.geometry?.firstMaterial = dirt
            bank.position = p + SCNVector3(Float(i) * 1.1 - 2.5, 0.04, 3.2)
            bank.scale = SCNVector3(1.5, 1, 0.7)
            root.addChildNode(bank)
        }
        let water = SCNNode(geometry: SCNBox(width: 6.0, height: 0.04, length: 0.35, chamferRadius: 0.02))
        water.geometry?.firstMaterial = Materials3D.water()
        water.position = p + SCNVector3(0.5, 0.03, 3.2)
        root.addChildNode(water)
    }

    /// Soft Frank compost bins (design-42 plant shop densify)
    private static func addFrankCompostBins(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for i in 0..<2 {
            let bin = SCNNode(geometry: SCNBox(width: 1.1, height: 0.7, length: 0.9, chamferRadius: 0.04))
            bin.geometry?.firstMaterial = wood
            bin.position = p + SCNVector3(Float(i) * 1.4 - 0.7, 0.35, -1.8)
            bin.castsShadow = true
            root.addChildNode(bin)
            let heap = SCNNode(geometry: SCNSphere(radius: 0.35))
            heap.geometry?.firstMaterial = Materials3D.matte(RanchPalette.dirt, roughness: 0.96)
            heap.position = p + SCNVector3(Float(i) * 1.4 - 0.7, 0.75, -1.8)
            heap.scale = SCNVector3(1.3, 0.6, 1.1)
            root.addChildNode(heap)
        }
    }

    /// Soft Ray fitting mirror (clothes shop densify)
    private static func addRayFittingMirror(to root: SCNNode, at p: SCNVector3) {
        let frame = SCNNode(geometry: SCNBox(width: 0.7, height: 1.5, length: 0.08, chamferRadius: 0.02))
        frame.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        frame.position = p + SCNVector3(1.6, 1.1, 2.0)
        frame.castsShadow = true
        root.addChildNode(frame)
        let glass = SCNNode(geometry: SCNBox(width: 0.55, height: 1.3, length: 0.03, chamferRadius: 0.01))
        glass.geometry?.firstMaterial = Materials3D.satin(RanchPalette.skyHorizon, roughness: 0.15, metalness: 0.4)
        glass.position = p + SCNVector3(1.6, 1.1, 2.05)
        root.addChildNode(glass)
        let base = SCNNode(geometry: SCNCylinder(radius: 0.25, height: 0.08))
        base.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        base.position = p + SCNVector3(1.6, 0.05, 2.0)
        root.addChildNode(base)
    }

    /// Soft Mark jump standards stack for sale (equipment densify)
    private static func addMarkJumpStandardsStack(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        for i in 0..<4 {
            let std = SCNNode(geometry: SCNBox(width: 0.12, height: 1.4, length: 0.12, chamferRadius: 0.015))
            std.geometry?.firstMaterial = wood
            std.position = p + SCNVector3(-2.5 + Float(i) * 0.25, 0.7, 1.2)
            std.eulerAngles.z = Float(i) * 0.05 - 0.08
            std.castsShadow = true
            root.addChildNode(std)
        }
        let rail = SCNNode(geometry: SCNCylinder(radius: 0.05, height: 1.5))
        rail.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.6)
        rail.eulerAngles.z = .pi / 2
        rail.position = p + SCNVector3(-2.1, 0.15, 1.5)
        root.addChildNode(rail)
    }

    /// Soft lawn clothesline (house yard densify)
    private static func addLawnClothesline(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for x in [-2.0, 2.0] as [Float] {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.07, height: 2.0))
            post.geometry?.firstMaterial = wood
            post.position = p + SCNVector3(x, 1.0, -2.8)
            post.castsShadow = true
            root.addChildNode(post)
        }
        let line = SCNNode(geometry: SCNCylinder(radius: 0.012, height: 4.0))
        line.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.7)
        line.eulerAngles.z = .pi / 2
        line.position = p + SCNVector3(0, 1.85, -2.8)
        root.addChildNode(line)
        for i in 0..<3 {
            let cloth = SCNNode(geometry: SCNBox(width: 0.45, height: 0.55, length: 0.03, chamferRadius: 0.01))
            cloth.geometry?.firstMaterial = Materials3D.satin(
                [RanchPalette.cream, RanchPalette.accent, RanchPalette.ochre][i], roughness: 0.7
            )
            cloth.position = p + SCNVector3(Float(i) * 1.0 - 1.0, 1.5, -2.8)
            root.addChildNode(cloth)
        }
    }

    /// Soft pasture fence corner braces (B11 family / turnout densify)
    private static func addPastureFenceCornerBraces(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let corners: [(Float, Float)] = [(8.5, 8.5), (-8.5, 8.5), (8.5, -8.5), (-8.5, -8.5)]
        for (cx, cz) in corners {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.12, height: 1.6))
            post.geometry?.firstMaterial = wood
            post.position = p + SCNVector3(cx, 0.8, cz)
            post.castsShadow = true
            root.addChildNode(post)
            let brace = SCNNode(geometry: SCNBox(width: 0.08, height: 0.1, length: 1.2, chamferRadius: 0.015))
            brace.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
            brace.position = p + SCNVector3(cx * 0.92, 0.7, cz * 0.92)
            brace.eulerAngles.y = atan2(-cx, -cz)
            brace.eulerAngles.x = 0.45
            root.addChildNode(brace)
        }
    }

    /// Soft dressage judge table (Abby densify)
    private static func addDressageJudgeTable(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        let table = SCNNode(geometry: SCNBox(width: 1.4, height: 0.1, length: 0.7, chamferRadius: 0.02))
        table.geometry?.firstMaterial = wood
        table.position = p + SCNVector3(-6.5, 0.75, -5.5)
        table.castsShadow = true
        root.addChildNode(table)
        for x in [-0.55, 0.55] as [Float] {
            for z in [-0.25, 0.25] as [Float] {
                let leg = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 0.7))
                leg.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
                leg.position = p + SCNVector3(-6.5 + x, 0.35, -5.5 + z)
                root.addChildNode(leg)
            }
        }
        let papers = SCNNode(geometry: SCNBox(width: 0.35, height: 0.02, length: 0.45, chamferRadius: 0.005))
        papers.geometry?.firstMaterial = Materials3D.matte(RanchPalette.cream, roughness: 0.9)
        papers.position = p + SCNVector3(-6.5, 0.82, -5.5)
        root.addChildNode(papers)
        let canopy = SCNNode(geometry: SCNBox(width: 1.8, height: 0.06, length: 1.2, chamferRadius: 0.02))
        canopy.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.7)
        canopy.position = p + SCNVector3(-6.5, 1.7, -5.5)
        root.addChildNode(canopy)
    }

    /// Soft barrel timing flags (Olivia densify)
    private static func addBarrelTimingFlags(to root: SCNNode, at p: SCNVector3) {
        for x in [-3.5, 3.5] as [Float] {
            let pole = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 1.8))
            pole.geometry?.firstMaterial = Materials3D.wood(RanchPalette.cream)
            pole.position = p + SCNVector3(x, 0.9, 5.5)
            pole.castsShadow = true
            root.addChildNode(pole)
            let flag = SCNNode(geometry: SCNBox(width: 0.45, height: 0.3, length: 0.03, chamferRadius: 0.01))
            flag.geometry?.firstMaterial = Materials3D.satin(RanchPalette.terracotta, roughness: 0.55)
            flag.position = p + SCNVector3(x + (x < 0 ? -0.25 : 0.25), 1.55, 5.5)
            root.addChildNode(flag)
        }
    }

    /// Soft town plaza lamp posts (B13 night-read densify)
    private static func addTownPlazaLampPosts(to root: SCNNode, at p: SCNVector3) {
        for i in 0..<4 {
            let a = Float(i) / 4 * (.pi * 2) + 0.4
            let post = SCNNode(geometry: SCNCylinder(radius: 0.07, height: 2.6))
            post.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            post.position = p + SCNVector3(cos(a) * 5.5, 1.3, sin(a) * 5.5)
            post.castsShadow = true
            root.addChildNode(post)
            let lamp = SCNNode(geometry: SCNSphere(radius: 0.16))
            lamp.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.35)
            lamp.position = p + SCNVector3(cos(a) * 5.5, 2.7, sin(a) * 5.5)
            root.addChildNode(lamp)
            let light = SCNNode()
            light.light = SCNLight()
            light.light?.type = .omni
            light.light?.color = UIColor(red: 1.0, green: 0.85, blue: 0.55, alpha: 1)
            light.light?.intensity = 220
            light.light?.attenuationStartDistance = 0.5
            light.light?.attenuationEndDistance = 10
            light.position = lamp.position
            root.addChildNode(light)
        }
    }

    /// Soft town↔barn dirt spine — dry matte stamps (B13/B15)
    private static func addTownBarnDirtSpine(to root: SCNNode) {
        let barn = WorldCoords3D.place(.barn)
        let plaza = WorldCoords3D.place(.townPlaza)
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.98
        dirt.metalness.contents = 0.0
        for i in 0..<14 {
            let t = Float(i) / 13
            let x = barn.x + (plaza.x - barn.x) * t
            let z = barn.z + (plaza.z - barn.z) * t
            let pad = SCNNode(geometry: SCNCylinder(radius: CGFloat(0.6 + Float(i % 3) * 0.1), height: 0.035))
            pad.geometry?.firstMaterial = dirt
            pad.position = SCNVector3(x + Float(i % 2) * 0.3 - 0.15, 0.016, z + Float((i * 3) % 4) * 0.08 - 0.12)
            pad.scale = SCNVector3(1.4, 1, 0.8)
            root.addChildNode(pad)
        }
    }

    /// Soft barn feed-room grain/hay bins (design-42 free hay/grain)
    private static func addBarnFeedRoomBins(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        for i in 0..<3 {
            let bin = SCNNode(geometry: SCNBox(width: 0.9, height: 0.85, length: 0.7, chamferRadius: 0.04))
            bin.geometry?.firstMaterial = wood
            bin.position = p + SCNVector3(3.6, 0.45, Float(i) * 1.1 - 2.0)
            bin.castsShadow = true
            root.addChildNode(bin)
            let fill = SCNNode(geometry: SCNBox(width: 0.75, height: 0.2, length: 0.55, chamferRadius: 0.02))
            fill.geometry?.firstMaterial = i == 0 ? Materials3D.hay() : Materials3D.matte(RanchPalette.ochre, roughness: 0.92)
            fill.position = p + SCNVector3(3.6, 0.85, Float(i) * 1.1 - 2.0)
            root.addChildNode(fill)
        }
    }

    /// Soft wash mirror / cross-tie rail (care densify)
    private static func addWashMirrorRail(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let rail = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 2.2))
        rail.geometry?.firstMaterial = wood
        rail.eulerAngles.z = .pi / 2
        rail.position = p + SCNVector3(0, 1.6, 1.7)
        root.addChildNode(rail)
        for x in [-1.0, 1.0] as [Float] {
            let ring = SCNNode(geometry: SCNTorus(ringRadius: 0.08, pipeRadius: 0.015))
            ring.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.5)
            ring.eulerAngles.x = .pi / 2
            ring.position = p + SCNVector3(x, 1.55, 1.7)
            root.addChildNode(ring)
        }
        let mirror = SCNNode(geometry: SCNBox(width: 0.5, height: 0.7, length: 0.04, chamferRadius: 0.015))
        mirror.geometry?.firstMaterial = Materials3D.satin(RanchPalette.skyHorizon, roughness: 0.2, metalness: 0.35)
        mirror.position = p + SCNVector3(-1.6, 1.4, 1.5)
        root.addChildNode(mirror)
    }

    /// Soft forest trail mile markers (design-42 trail adventures)
    private static func addForestTrailMileMarkers(to root: SCNNode, at p: SCNVector3) {
        for i in 0..<3 {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.06, height: 1.3))
            post.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            post.position = p + SCNVector3(Float(i) * 3.5 - 3.5, 0.65, 6.0)
            post.castsShadow = true
            root.addChildNode(post)
            let board = SCNNode(geometry: SCNBox(width: 0.45, height: 0.25, length: 0.05, chamferRadius: 0.015))
            board.geometry?.firstMaterial = Materials3D.wood(RanchPalette.cream)
            board.position = p + SCNVector3(Float(i) * 3.5 - 3.5, 1.2, 6.0)
            root.addChildNode(board)
            let text = SCNText(string: "\(i + 1)", extrusionDepth: 0.012)
            text.font = UIFont(name: "Georgia-Bold", size: 0.16) ?? .systemFont(ofSize: 0.16, weight: .bold)
            text.firstMaterial = Materials3D.satin(RanchPalette.hudInk, roughness: 0.5)
            let label = SCNNode(geometry: text)
            let (bmin, bmax) = label.boundingBox
            label.pivot = SCNMatrix4MakeTranslation((bmin.x + bmax.x) / 2, bmin.y, 0)
            label.position = p + SCNVector3(Float(i) * 3.5 - 3.5, 1.1, 6.04)
            root.addChildNode(label)
        }
    }

    /// Soft jump oxer pair (Hilary densify)
    private static func addJumpOxerPair(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        for zOff: Float in [-0.35, 0.35] {
            for x in [-1.5, 1.5] as [Float] {
                let std = SCNNode(geometry: SCNBox(width: 0.12, height: 1.25, length: 0.12, chamferRadius: 0.015))
                std.geometry?.firstMaterial = wood
                std.position = p + SCNVector3(x, 0.62, 2.8 + zOff)
                std.castsShadow = true
                root.addChildNode(std)
            }
            let rail = SCNNode(geometry: SCNCylinder(radius: 0.05, height: 3.0))
            rail.geometry?.firstMaterial = Materials3D.satin(RanchPalette.terracotta, roughness: 0.55)
            rail.eulerAngles.z = .pi / 2
            rail.position = p + SCNVector3(0, 0.85, 2.8 + zOff)
            root.addChildNode(rail)
        }
    }

    /// Soft race finish banner arch (Bob densify)
    private static func addRaceFinishBannerArch(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.cream)
        for x in [-3.5, 3.5] as [Float] {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.09, height: 2.8))
            post.geometry?.firstMaterial = wood
            post.position = p + SCNVector3(x, 1.4, 5.8)
            post.castsShadow = true
            root.addChildNode(post)
        }
        let beam = SCNNode(geometry: SCNBox(width: 7.2, height: 0.15, length: 0.15, chamferRadius: 0.02))
        beam.geometry?.firstMaterial = wood
        beam.position = p + SCNVector3(0, 2.7, 5.8)
        root.addChildNode(beam)
        let banner = SCNNode(geometry: SCNBox(width: 3.2, height: 0.55, length: 0.04, chamferRadius: 0.01))
        banner.geometry?.firstMaterial = Materials3D.satin(RanchPalette.terracotta, roughness: 0.6)
        banner.position = p + SCNVector3(0, 2.35, 5.8)
        root.addChildNode(banner)
        let text = SCNText(string: "FINISH", extrusionDepth: 0.02)
        text.font = UIFont(name: "Georgia-Bold", size: 0.28) ?? .systemFont(ofSize: 0.28, weight: .bold)
        text.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.5)
        let label = SCNNode(geometry: text)
        let (bmin, bmax) = label.boundingBox
        label.pivot = SCNMatrix4MakeTranslation((bmin.x + bmax.x) / 2, bmin.y, 0)
        label.position = p + SCNVector3(0, 2.2, 5.84)
        root.addChildNode(label)
    }

    /// Soft beach sand drift pads — dry matte sand (B14/B15 shoreline)
    private static func addBeachSandDriftPads(to root: SCNNode, at p: SCNVector3) {
        let sand = Materials3D.matte(RanchPalette.sand, roughness: 0.97)
        for i in 0..<10 {
            let a = Float(i) / 10 * (.pi * 2)
            let rad: Float = 2.0 + Float(i % 4) * 0.45
            let pad = SCNNode(geometry: SCNCylinder(radius: CGFloat(0.55 + Float(i % 3) * 0.12), height: 0.035))
            pad.geometry?.firstMaterial = sand
            pad.position = p + SCNVector3(cos(a) * rad, 0.015, sin(a) * rad * 0.7)
            pad.scale = SCNVector3(1.35, 1, 0.85)
            root.addChildNode(pad)
        }
    }

    /// Soft house front steps (homestead densify)
    private static func addHouseFrontSteps(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        for i in 0..<3 {
            let step = SCNNode(geometry: SCNBox(width: 1.8 - Float(i) * 0.15, height: 0.12, length: 0.4, chamferRadius: 0.02))
            step.geometry?.firstMaterial = wood
            step.position = p + SCNVector3(0, 0.08 + Float(i) * 0.14, 2.4 - Float(i) * 0.35)
            step.castsShadow = true
            root.addChildNode(step)
        }
        for x in [-0.85, 0.85] as [Float] {
            let rail = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 0.85))
            rail.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            rail.position = p + SCNVector3(x, 0.55, 2.0)
            root.addChildNode(rail)
        }
    }

    /// Soft garden scarecrow pole (design-42 farm densify)
    private static func addGardenScarecrowPole(to root: SCNNode, at p: SCNVector3) {
        let post = SCNNode(geometry: SCNCylinder(radius: 0.05, height: 1.8))
        post.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        post.position = p + SCNVector3(2.5, 0.9, 0)
        post.castsShadow = true
        root.addChildNode(post)
        let arms = SCNNode(geometry: SCNCylinder(radius: 0.035, height: 1.1))
        arms.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        arms.eulerAngles.z = .pi / 2
        arms.position = p + SCNVector3(2.5, 1.4, 0)
        root.addChildNode(arms)
        let head = SCNNode(geometry: SCNSphere(radius: 0.16))
        head.geometry?.firstMaterial = Materials3D.matte(RanchPalette.ochre, roughness: 0.85)
        head.position = p + SCNVector3(2.5, 1.85, 0)
        root.addChildNode(head)
        let shirt = SCNNode(geometry: SCNBox(width: 0.45, height: 0.5, length: 0.2, chamferRadius: 0.04))
        shirt.geometry?.firstMaterial = Materials3D.satin(RanchPalette.accent, roughness: 0.7)
        shirt.position = p + SCNVector3(2.5, 1.25, 0)
        root.addChildNode(shirt)
    }

    /// Soft well stone ring densify (design-42 free water)
    private static func addWellStoneRing(to root: SCNNode, at p: SCNVector3) {
        let stone = Materials3D.matte(RanchPalette.stone, roughness: 0.94)
        for i in 0..<10 {
            let a = Float(i) / 10 * (.pi * 2)
            let rock = SCNNode(geometry: SCNSphere(radius: CGFloat(0.18 + Float(i % 3) * 0.05)))
            rock.geometry?.firstMaterial = stone
            rock.position = p + SCNVector3(cos(a) * 1.15, 0.12, sin(a) * 1.15)
            rock.scale = SCNVector3(1.2, 0.65, 1.0)
            rock.castsShadow = true
            root.addChildNode(rock)
        }
    }

    /// Soft meadow fence gap stile (B11 family / free roam)
    private static func addMeadowFenceGapStile(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for x in [-0.6, 0.6] as [Float] {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.08, height: 1.3))
            post.geometry?.firstMaterial = wood
            post.position = p + SCNVector3(x + 4.0, 0.65, -5.5)
            post.castsShadow = true
            root.addChildNode(post)
        }
        for i in 0..<3 {
            let step = SCNNode(geometry: SCNBox(width: 1.1, height: 0.07, length: 0.28, chamferRadius: 0.015))
            step.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
            step.position = p + SCNVector3(4.0, 0.25 + Float(i) * 0.3, -5.35 - Float(i) * 0.1)
            root.addChildNode(step)
        }
    }

    /// Soft orchard bee hive row (farm densify)
    private static func addOrchardBeeHiveRow(to root: SCNNode, at p: SCNVector3) {
        for i in 0..<4 {
            let hive = SCNNode(geometry: SCNBox(width: 0.4, height: 0.55, length: 0.4, chamferRadius: 0.03))
            hive.geometry?.firstMaterial = Materials3D.wood(RanchPalette.ochre)
            hive.position = p + SCNVector3(-3.5 + Float(i) * 0.7, 0.3, 2.5)
            hive.castsShadow = true
            root.addChildNode(hive)
            let lid = SCNNode(geometry: SCNBox(width: 0.45, height: 0.08, length: 0.45, chamferRadius: 0.015))
            lid.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            lid.position = p + SCNVector3(-3.5 + Float(i) * 0.7, 0.6, 2.5)
            root.addChildNode(lid)
        }
    }

    /// Soft dressage centerline cones (Abby densify)
    private static func addDressageCenterlineCones(to root: SCNNode, at p: SCNVector3) {
        let cream = Materials3D.satin(RanchPalette.cream, roughness: 0.65)
        for z in stride(from: Float(-3.5), through: 3.5, by: 1.75) {
            let cone = SCNNode(geometry: SCNCone(topRadius: 0.015, bottomRadius: 0.09, height: 0.25))
            cone.geometry?.firstMaterial = cream
            cone.position = p + SCNVector3(0, 0.12, z)
            root.addChildNode(cone)
        }
    }

    /// Soft barn aisle rubber mats — dry matte (B15 aisle densify)
    private static func addBarnAisleMats(to root: SCNNode, at p: SCNVector3) {
        let mat = Materials3D.matte(RanchPalette.dirt, roughness: 0.96)
        for i in 0..<6 {
            let pad = SCNNode(geometry: SCNBox(width: 1.4, height: 0.04, length: 1.8, chamferRadius: 0.02))
            pad.geometry?.firstMaterial = mat
            pad.position = p + SCNVector3(0.2, 0.03, Float(i) * 2.0 - 5.0)
            root.addChildNode(pad)
        }
    }

    /// Soft pasture round bales (turnout densify — rectangular/round hay, not spheres as hero)
    private static func addPastureRoundBales(to root: SCNNode, at p: SCNVector3) {
        let hay = Materials3D.hay()
        for i in 0..<3 {
            let bale = SCNNode(geometry: SCNCylinder(radius: 0.55, height: 0.7))
            bale.geometry?.firstMaterial = hay
            bale.eulerAngles.z = .pi / 2
            bale.position = p + SCNVector3(-5.5 + Float(i) * 1.4, 0.55, 5.5)
            bale.castsShadow = true
            root.addChildNode(bale)
            let band = SCNNode(geometry: SCNTorus(ringRadius: 0.56, pipeRadius: 0.025))
            band.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.7)
            band.eulerAngles.y = .pi / 2
            band.position = p + SCNVector3(-5.5 + Float(i) * 1.4, 0.55, 5.5)
            root.addChildNode(band)
        }
    }

    /// Soft Gary bit / metalware display (tack densify)
    private static func addGaryBitDisplay(to root: SCNNode, at p: SCNVector3) {
        let board = SCNNode(geometry: SCNBox(width: 0.9, height: 0.7, length: 0.06, chamferRadius: 0.02))
        board.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        board.position = p + SCNVector3(1.5, 1.3, 2.0)
        board.castsShadow = true
        root.addChildNode(board)
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.3, metalness: 0.6)
        for i in 0..<4 {
            let ring = SCNNode(geometry: SCNTorus(ringRadius: 0.07, pipeRadius: 0.012))
            ring.geometry?.firstMaterial = metal
            ring.position = p + SCNVector3(1.25 + Float(i % 2) * 0.45, 1.45 - Float(i / 2) * 0.3, 2.05)
            root.addChildNode(ring)
            let bar = SCNNode(geometry: SCNCylinder(radius: 0.01, height: 0.2))
            bar.geometry?.firstMaterial = metal
            bar.eulerAngles.z = .pi / 2
            bar.position = p + SCNVector3(1.25 + Float(i % 2) * 0.45, 1.35 - Float(i / 2) * 0.3, 2.05)
            root.addChildNode(bar)
        }
    }

    /// Soft Mary human elixir / snack jars (design-42 treat shop buffs)
    private static func addMaryElixirJars(to root: SCNNode, at p: SCNVector3) {
        for i in 0..<5 {
            let jar = SCNNode(geometry: SCNCylinder(radius: CGFloat(0.08 + Float(i % 2) * 0.02), height: 0.28))
            jar.geometry?.firstMaterial = Materials3D.satin(
                [RanchPalette.accent, RanchPalette.ochre, RanchPalette.terracotta, RanchPalette.cream, RanchPalette.meadow][i],
                roughness: 0.4
            )
            jar.position = p + SCNVector3(1.2, 1.15, 2.0 + Float(i) * 0.15)
            jar.castsShadow = true
            root.addChildNode(jar)
            let cork = SCNNode(geometry: SCNCylinder(radius: 0.06, height: 0.05))
            cork.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            cork.position = p + SCNVector3(1.2, 1.32, 2.0 + Float(i) * 0.15)
            root.addChildNode(cork)
        }
    }

    /// Soft forest fallen-log trail bridge (B13 trail densify)
    private static func addForestFallenLogBridge(to root: SCNNode, at p: SCNVector3) {
        let bark = Materials3D.wood(RanchPalette.bark)
        let log = SCNNode(geometry: SCNCylinder(radius: 0.28, height: 4.2))
        log.geometry?.firstMaterial = bark
        log.eulerAngles.z = .pi / 2
        log.position = p + SCNVector3(-5.0, 0.35, 0.5)
        log.castsShadow = true
        root.addChildNode(log)
        for i in 0..<5 {
            let plank = SCNNode(geometry: SCNBox(width: 0.7, height: 0.06, length: 0.35, chamferRadius: 0.015))
            plank.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
            plank.position = p + SCNVector3(-6.5 + Float(i) * 0.75, 0.58, 0.5)
            root.addChildNode(plank)
        }
    }

    /// Soft jump landing ground poles (Hilary densify)
    private static func addJumpLandingPoles(to root: SCNNode, at p: SCNVector3) {
        for i in 0..<4 {
            let pole = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 2.4))
            pole.geometry?.firstMaterial = Materials3D.satin(
                [RanchPalette.cream, RanchPalette.terracotta][i % 2], roughness: 0.6
            )
            pole.eulerAngles.z = .pi / 2
            pole.position = p + SCNVector3(0, 0.05, -1.5 - Float(i) * 0.55)
            root.addChildNode(pole)
        }
    }

    /// Soft barrel cloverleaf practice drums (Olivia densify)
    private static func addBarrelCloverleafDrums(to root: SCNNode, at p: SCNVector3) {
        let spots: [(Float, Float)] = [(0, 3.5), (-2.8, -1.5), (2.8, -1.5)]
        for (i, spot) in spots.enumerated() {
            let drum = SCNNode(geometry: SCNCylinder(radius: 0.42, height: 0.9))
            drum.geometry?.firstMaterial = Materials3D.satin(
                [RanchPalette.terracotta, RanchPalette.ochre, RanchPalette.accent][i], roughness: 0.55
            )
            drum.position = p + SCNVector3(spot.0, 0.45, spot.1)
            drum.castsShadow = true
            root.addChildNode(drum)
            let rim = SCNNode(geometry: SCNTorus(ringRadius: 0.43, pipeRadius: 0.025))
            rim.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.5)
            rim.position = p + SCNVector3(spot.0, 0.85, spot.1)
            root.addChildNode(rim)
        }
    }

    /// Soft race spectator umbrellas (Bob densify)
    private static func addRaceSpectatorUmbrellas(to root: SCNNode, at p: SCNVector3) {
        for i in 0..<3 {
            let ox = Float(i) * 2.2 - 2.2
            let pole = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 1.6))
            pole.geometry?.firstMaterial = Materials3D.wood(RanchPalette.cream)
            pole.position = p + SCNVector3(ox, 0.8, 7.2)
            root.addChildNode(pole)
            let canopy = SCNNode(geometry: SCNCone(topRadius: 0.05, bottomRadius: 0.75, height: 0.3))
            canopy.geometry?.firstMaterial = Materials3D.satin(
                [RanchPalette.terracotta, RanchPalette.accent, RanchPalette.ochre][i], roughness: 0.65
            )
            canopy.position = p + SCNVector3(ox, 1.7, 7.2)
            canopy.castsShadow = true
            root.addChildNode(canopy)
        }
    }

    /// Soft plaza market crates (town densify)
    private static func addPlazaMarketCrates(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        for i in 0..<5 {
            let crate = SCNNode(geometry: SCNBox(
                width: CGFloat(0.5 + Float(i % 2) * 0.15),
                height: CGFloat(0.4 + Float(i % 3) * 0.08),
                length: 0.45,
                chamferRadius: 0.025
            ))
            crate.geometry?.firstMaterial = wood
            crate.position = p + SCNVector3(Float(i) * 0.7 - 1.4, 0.25, -4.0)
            crate.eulerAngles.y = Float(i) * 0.1
            crate.castsShadow = true
            root.addChildNode(crate)
        }
    }

    /// Soft wash cross-ties (care densify)
    private static func addWashCrossTies(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for x in [-1.4, 1.4] as [Float] {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.08, height: 2.0))
            post.geometry?.firstMaterial = wood
            post.position = p + SCNVector3(x, 1.0, -1.6)
            post.castsShadow = true
            root.addChildNode(post)
            let rope = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 1.0))
            rope.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.75)
            rope.eulerAngles.z = x < 0 ? 0.9 : -0.9
            rope.position = p + SCNVector3(x * 0.5, 1.5, -1.6)
            root.addChildNode(rope)
        }
    }

    /// Soft house window shutters (homestead densify)
    private static func addHouseWindowShutters(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        for (x, y) in [(-1.8, 1.6), (1.8, 1.6), (-1.8, 2.8), (1.8, 2.8)] as [(Float, Float)] {
            for side: Float in [-1, 1] {
                let shutter = SCNNode(geometry: SCNBox(width: 0.35, height: 0.7, length: 0.06, chamferRadius: 0.015))
                shutter.geometry?.firstMaterial = wood
                shutter.position = p + SCNVector3(x + side * 0.4, y, 2.05)
                shutter.eulerAngles.y = side * 0.35
                root.addChildNode(shutter)
            }
        }
    }

    /// Soft beach tide-pool rocks — contained water (B50/B15)
    private static func addBeachTidePoolRocks(to root: SCNNode, at p: SCNVector3) {
        let stone = Materials3D.matte(RanchPalette.stone, roughness: 0.94)
        for i in 0..<7 {
            let a = Float(i) / 7 * (.pi * 2)
            let rock = SCNNode(geometry: SCNSphere(radius: CGFloat(0.22 + Float(i % 3) * 0.06)))
            rock.geometry?.firstMaterial = stone
            rock.position = p + SCNVector3(4.0 + cos(a) * 0.9, 0.12, cos(a) * 0.2 + sin(a) * 0.9 - 0.5)
            rock.scale = SCNVector3(1.2, 0.55, 1.0)
            rock.castsShadow = true
            root.addChildNode(rock)
        }
        let pool = SCNNode(geometry: SCNCylinder(radius: 0.55, height: 0.04))
        pool.geometry?.firstMaterial = Materials3D.water()
        pool.position = p + SCNVector3(4.0, 0.04, -0.5)
        root.addChildNode(pool)
    }

    /// Soft lawn dry dirt wear ring — photo dirt, not green water (B14/B15)
    private static func addLawnDryDirtPatchRing(to root: SCNNode, at p: SCNVector3) {
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.98
        for i in 0..<8 {
            let a = Float(i) / 8 * (.pi * 2)
            let pad = SCNNode(geometry: SCNCylinder(radius: CGFloat(0.4 + Float(i % 2) * 0.1), height: 0.03))
            pad.geometry?.firstMaterial = dirt
            pad.position = p + SCNVector3(cos(a) * 2.2, 0.014, sin(a) * 1.6)
            pad.scale = SCNVector3(1.3, 1, 0.85)
            root.addChildNode(pad)
        }
    }

    /// Soft Rosa hitch posts for sale horses (design-42 horse seller)
    private static func addRosaHitchPosts(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for i in 0..<3 {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.09, height: 1.5))
            post.geometry?.firstMaterial = wood
            post.position = p + SCNVector3(Float(i) * 2.0 - 2.0, 0.75, 1.2)
            post.castsShadow = true
            root.addChildNode(post)
            let ring = SCNNode(geometry: SCNTorus(ringRadius: 0.08, pipeRadius: 0.015))
            ring.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.5)
            ring.eulerAngles.x = .pi / 2
            ring.position = p + SCNVector3(Float(i) * 2.0 - 2.0, 1.2, 1.2)
            root.addChildNode(ring)
        }
        let rail = SCNNode(geometry: SCNCylinder(radius: 0.045, height: 4.2))
        rail.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        rail.eulerAngles.z = .pi / 2
        rail.position = p + SCNVector3(0, 1.15, 1.2)
        root.addChildNode(rail)
    }

    /// Soft Juan breeding rail fence spur (B11 family)
    private static func addJuanBreedingRailFence(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let light = Materials3D.wood(RanchPalette.woodLight)
        for i in 0..<5 {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.07, height: 1.35))
            post.geometry?.firstMaterial = wood
            post.position = p + SCNVector3(-3.5, 0.68, Float(i) * 1.4 - 2.8)
            post.castsShadow = true
            root.addChildNode(post)
            if i < 4 {
                for y: Float in [0.4, 0.85] {
                    let rail = SCNNode(geometry: SCNBox(width: 0.07, height: 0.08, length: 1.35, chamferRadius: 0.01))
                    rail.geometry?.firstMaterial = light
                    rail.position = p + SCNVector3(-3.5, y, Float(i) * 1.4 - 2.8 + 0.7)
                    root.addChildNode(rail)
                }
            }
        }
    }

    /// Soft Frank tool lean-to (plant shop densify)
    private static func addFrankToolLeanTo(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let roof = SCNNode(geometry: SCNBox(width: 2.2, height: 0.1, length: 1.2, chamferRadius: 0.02))
        roof.geometry?.firstMaterial = Materials3D.shingles()
        roof.position = p + SCNVector3(-2.0, 1.6, 1.5)
        roof.eulerAngles.x = -0.25
        roof.castsShadow = true
        root.addChildNode(roof)
        for x in [-0.9, 0.9] as [Float] {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.06, height: 1.5))
            post.geometry?.firstMaterial = wood
            post.position = p + SCNVector3(-2.0 + x, 0.75, 1.8)
            root.addChildNode(post)
        }
        for i in 0..<3 {
            let tool = SCNNode(geometry: SCNCylinder(radius: 0.025, height: 1.1))
            tool.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
            tool.position = p + SCNVector3(-2.4 + Float(i) * 0.35, 0.7, 1.5)
            tool.eulerAngles.x = -0.3
            root.addChildNode(tool)
        }
    }

    /// Soft Ray hat stand (clothes shop densify)
    private static func addRayHatStand(to root: SCNNode, at p: SCNVector3) {
        let post = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 1.5))
        post.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        post.position = p + SCNVector3(-1.5, 0.75, 2.2)
        post.castsShadow = true
        root.addChildNode(post)
        for i in 0..<3 {
            let brim = SCNNode(geometry: SCNCylinder(radius: CGFloat(0.22 + Float(i) * 0.02), height: 0.04))
            brim.geometry?.firstMaterial = Materials3D.satin(
                [RanchPalette.terracotta, RanchPalette.ochre, RanchPalette.cream][i], roughness: 0.65
            )
            brim.position = p + SCNVector3(-1.5, 1.2 + Float(i) * 0.22, 2.2)
            root.addChildNode(brim)
            let crown = SCNNode(geometry: SCNCylinder(radius: 0.12, height: 0.14))
            crown.geometry?.firstMaterial = Materials3D.satin(
                [RanchPalette.terracotta, RanchPalette.ochre, RanchPalette.cream][i], roughness: 0.65
            )
            crown.position = p + SCNVector3(-1.5, 1.3 + Float(i) * 0.22, 2.2)
            root.addChildNode(crown)
        }
    }

    /// Soft Mark barrel stack for sale (equipment densify)
    private static func addMarkBarrelStack(to root: SCNNode, at p: SCNVector3) {
        for i in 0..<3 {
            let barrel = SCNNode(geometry: SCNCylinder(radius: 0.35, height: 0.75))
            barrel.geometry?.firstMaterial = Materials3D.satin(RanchPalette.terracotta, roughness: 0.55)
            barrel.position = p + SCNVector3(2.2 + Float(i % 2) * 0.5, 0.4 + Float(i / 2) * 0.75, 0.8)
            barrel.castsShadow = true
            root.addChildNode(barrel)
        }
    }

    /// Soft dressage long-side mirror panel (Abby densify)
    private static func addDressageMirrorPanel(to root: SCNNode, at p: SCNVector3) {
        let frame = SCNNode(geometry: SCNBox(width: 0.12, height: 1.8, length: 4.5, chamferRadius: 0.02))
        frame.geometry?.firstMaterial = Materials3D.wood(RanchPalette.cream)
        frame.position = p + SCNVector3(6.2, 1.0, 0)
        frame.castsShadow = true
        root.addChildNode(frame)
        let glass = SCNNode(geometry: SCNBox(width: 0.04, height: 1.5, length: 4.1, chamferRadius: 0.01))
        glass.geometry?.firstMaterial = Materials3D.satin(RanchPalette.skyHorizon, roughness: 0.18, metalness: 0.35)
        glass.position = p + SCNVector3(6.12, 1.0, 0)
        root.addChildNode(glass)
    }

    /// Soft jump brush wing boxes (Hilary densify)
    private static func addJumpBrushWingBoxes(to root: SCNNode, at p: SCNVector3) {
        let leaf = Materials3D.foliage(RanchPalette.sage)
        for xSign: Float in [-1, 1] {
            let box = SCNNode(geometry: SCNBox(width: 0.9, height: 0.7, length: 0.55, chamferRadius: 0.06))
            box.geometry?.firstMaterial = leaf
            box.position = p + SCNVector3(xSign * 4.2, 0.35, 0.5)
            box.castsShadow = true
            root.addChildNode(box)
            for b in 0..<5 {
                let blade = GeometryKit3D.taperedBlade(width: 0.05, height: 0.4, material: leaf, curve: 0.15)
                blade.position = p + SCNVector3(xSign * 4.2 + Float(b % 3) * 0.1 - 0.1, 0.7, 0.5)
                blade.eulerAngles.y = Float(b) * 0.9
                root.addChildNode(blade)
            }
        }
    }

    /// Soft pasture shade tree ring — dry turf pads under canopy (B14/B15)
    private static func addPastureShadeTreeRing(to root: SCNNode, at p: SCNVector3) {
        let turf = Materials3D.grass()
        turf.roughness.contents = 0.98
        for i in 0..<8 {
            let a = Float(i) / 8 * (.pi * 2)
            let pad = SCNNode(geometry: SCNCylinder(radius: CGFloat(0.7 + Float(i % 3) * 0.1), height: 0.035))
            pad.geometry?.firstMaterial = turf
            pad.position = p + SCNVector3(cos(a) * 3.5 + 2.0, 0.015, sin(a) * 3.5 - 2.0)
            pad.scale = SCNVector3(1.3, 1, 0.85)
            root.addChildNode(pad)
        }
    }

    /// Soft meadow dry turf islands (B14 no rectangular grass)
    private static func addMeadowDryTurfIslands(to root: SCNNode, at p: SCNVector3) {
        let turf = Materials3D.grass()
        turf.roughness.contents = 0.98
        turf.metalness.contents = 0.0
        for i in 0..<7 {
            let ox = Float((i * 5) % 11) * 0.9 - 4.5
            let oz = Float((i * 3) % 9) * 0.85 - 3.5
            let pad = SCNNode(geometry: SCNCylinder(radius: CGFloat(0.8 + Float(i % 3) * 0.15), height: 0.03))
            pad.geometry?.firstMaterial = turf
            pad.position = p + SCNVector3(ox, 0.012, oz)
            pad.scale = SCNVector3(1.4, 1, 0.8)
            root.addChildNode(pad)
        }
    }

    /// Soft barn exterior Dutch latch hardware densify (B11)
    private static func addBarnDutchLatchHardware(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.55)
        for side: Float in [-1, 1] {
            let latch = SCNNode(geometry: SCNBox(width: 0.12, height: 0.08, length: 0.25, chamferRadius: 0.01))
            latch.geometry?.firstMaterial = metal
            latch.position = p + SCNVector3(side * 0.35, 1.0, 8.25)
            root.addChildNode(latch)
            let plate = SCNNode(geometry: SCNBox(width: 0.18, height: 0.25, length: 0.04, chamferRadius: 0.008))
            plate.geometry?.firstMaterial = metal
            plate.position = p + SCNVector3(side * 0.55, 1.0, 8.2)
            root.addChildNode(plate)
        }
    }

    /// Soft orchard picking ladder lean (farm densify)
    private static func addOrchardFruitLadder(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for x in [-0.2, 0.2] as [Float] {
            let rail = SCNNode(geometry: SCNCylinder(radius: 0.035, height: 3.0))
            rail.geometry?.firstMaterial = wood
            rail.position = p + SCNVector3(-2.5 + x, 1.4, -1.0)
            rail.eulerAngles.x = -0.45
            rail.castsShadow = true
            root.addChildNode(rail)
        }
        for i in 0..<7 {
            let rung = SCNNode(geometry: SCNBox(width: 0.45, height: 0.04, length: 0.06, chamferRadius: 0.008))
            rung.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
            rung.position = p + SCNVector3(-2.5, 0.35 + Float(i) * 0.35, -1.0 - Float(i) * 0.12)
            root.addChildNode(rung)
        }
    }

    /// Soft beach rope coil (shore densify)
    private static func addBeachRopeCoil(to root: SCNNode, at p: SCNVector3) {
        let rope = Materials3D.satin(RanchPalette.ochre, roughness: 0.8)
        let coil = SCNNode(geometry: SCNTorus(ringRadius: 0.35, pipeRadius: 0.06))
        coil.geometry?.firstMaterial = rope
        coil.position = p + SCNVector3(-1.5, 0.08, 1.5)
        coil.castsShadow = true
        root.addChildNode(coil)
        let coil2 = SCNNode(geometry: SCNTorus(ringRadius: 0.22, pipeRadius: 0.05))
        coil2.geometry?.firstMaterial = rope
        coil2.position = p + SCNVector3(-1.5, 0.14, 1.5)
        root.addChildNode(coil2)
    }

    /// Soft cave mouth moss ledge (B111 densify)
    private static func addCaveMouthMossLedge(to root: SCNNode, at p: SCNVector3) {
        let moss = Materials3D.foliage(RanchPalette.sageDeep)
        let ledge = SCNNode(geometry: SCNBox(width: 2.2, height: 0.25, length: 0.6, chamferRadius: 0.08))
        ledge.geometry?.firstMaterial = Materials3D.matte(RanchPalette.stone, roughness: 0.94)
        ledge.position = p + SCNVector3(5.2, 1.7, -4.9)
        ledge.castsShadow = true
        root.addChildNode(ledge)
        for i in 0..<6 {
            let blade = GeometryKit3D.taperedBlade(width: 0.05, height: 0.3, material: moss, curve: 0.14)
            blade.position = p + SCNVector3(5.2 + Float(i) * 0.3 - 0.75, 1.85, -4.9)
            blade.eulerAngles.y = Float(i) * 0.7
            root.addChildNode(blade)
        }
    }

    /// Soft barn stall name plates (B11 stall densify)
    private static func addBarnStallNamePlates(to root: SCNNode, at p: SCNVector3) {
        for i in 0..<5 {
            let plate = SCNNode(geometry: SCNBox(width: 0.55, height: 0.2, length: 0.04, chamferRadius: 0.015))
            plate.geometry?.firstMaterial = Materials3D.wood(RanchPalette.cream)
            plate.position = p + SCNVector3(-1.0, 1.55, Float(i) * 2.4 - 4.8)
            root.addChildNode(plate)
            let text = SCNText(string: "\(i + 1)", extrusionDepth: 0.012)
            text.font = UIFont(name: "Georgia-Bold", size: 0.14) ?? .systemFont(ofSize: 0.14, weight: .bold)
            text.firstMaterial = Materials3D.satin(RanchPalette.hudInk, roughness: 0.5)
            let label = SCNNode(geometry: text)
            let (bmin, bmax) = label.boundingBox
            label.pivot = SCNMatrix4MakeTranslation((bmin.x + bmax.x) / 2, bmin.y, 0)
            label.position = p + SCNVector3(-1.0, 1.48, Float(i) * 2.4 - 4.76)
            root.addChildNode(label)
        }
    }

    /// Soft wash bucket shelf (care densify)
    private static func addWashBucketShelf(to root: SCNNode, at p: SCNVector3) {
        let shelf = SCNNode(geometry: SCNBox(width: 1.5, height: 0.08, length: 0.45, chamferRadius: 0.02))
        shelf.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        shelf.position = p + SCNVector3(1.8, 0.9, 1.2)
        shelf.castsShadow = true
        root.addChildNode(shelf)
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.4)
        for i in 0..<3 {
            let bucket = SCNNode(geometry: SCNCylinder(radius: 0.16, height: 0.32))
            bucket.geometry?.firstMaterial = metal
            bucket.position = p + SCNVector3(1.4 + Float(i) * 0.4, 1.15, 1.2)
            root.addChildNode(bucket)
        }
    }

    /// Soft race starting bell post (Bob densify)
    private static func addRaceStartingBell(to root: SCNNode, at p: SCNVector3) {
        let post = SCNNode(geometry: SCNCylinder(radius: 0.07, height: 2.2))
        post.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        post.position = p + SCNVector3(-6.5, 1.1, -4.0)
        post.castsShadow = true
        root.addChildNode(post)
        let bell = SCNNode(geometry: SCNSphere(radius: 0.18))
        bell.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.3, metalness: 0.55)
        bell.position = p + SCNVector3(-6.5, 2.2, -4.0)
        root.addChildNode(bell)
        let clapper = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 0.2))
        clapper.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.5)
        clapper.position = p + SCNVector3(-6.5, 2.0, -4.0)
        root.addChildNode(clapper)
    }

    /// Soft plaza cobble ring — dry matte stone (B14/B15)
    private static func addPlazaCobbleRing(to root: SCNNode, at p: SCNVector3) {
        let stone = Materials3D.matte(RanchPalette.stone, roughness: 0.95)
        for i in 0..<12 {
            let a = Float(i) / 12 * (.pi * 2)
            let cobble = SCNNode(geometry: SCNCylinder(radius: CGFloat(0.35 + Float(i % 3) * 0.06), height: 0.05))
            cobble.geometry?.firstMaterial = stone
            cobble.position = p + SCNVector3(cos(a) * 3.8, 0.025, sin(a) * 3.8)
            cobble.scale = SCNVector3(1.3, 1, 0.9)
            root.addChildNode(cobble)
        }
    }

    /// Soft garden watering cans (design-42 farm densify)
    private static func addGardenWateringCans(to root: SCNNode, at p: SCNVector3) {
        for i in 0..<2 {
            let can = SCNNode(geometry: SCNCylinder(radius: 0.14, height: 0.35))
            can.geometry?.firstMaterial = Materials3D.satin(
                [RanchPalette.accent, RanchPalette.ochre][i], roughness: 0.5, metalness: 0.25
            )
            can.position = p + SCNVector3(1.8 + Float(i) * 0.5, 0.22, -1.5)
            can.castsShadow = true
            root.addChildNode(can)
            let spout = SCNNode(geometry: SCNCylinder(radius: 0.025, height: 0.35))
            spout.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.4)
            spout.eulerAngles.z = 0.9
            spout.position = p + SCNVector3(2.0 + Float(i) * 0.5, 0.35, -1.5)
            root.addChildNode(spout)
        }
    }

    /// Soft house porch swing (homestead densify)
    private static func addHousePorchSwing(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        let seat = SCNNode(geometry: SCNBox(width: 1.3, height: 0.08, length: 0.5, chamferRadius: 0.02))
        seat.geometry?.firstMaterial = wood
        seat.position = p + SCNVector3(-2.5, 0.55, 1.8)
        seat.castsShadow = true
        root.addChildNode(seat)
        let back = SCNNode(geometry: SCNBox(width: 1.3, height: 0.5, length: 0.06, chamferRadius: 0.015))
        back.geometry?.firstMaterial = wood
        back.position = p + SCNVector3(-2.5, 0.85, 2.0)
        root.addChildNode(back)
        for x in [-0.55, 0.55] as [Float] {
            let chain = SCNNode(geometry: SCNCylinder(radius: 0.015, height: 0.9))
            chain.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.5)
            chain.position = p + SCNVector3(-2.5 + x, 1.15, 1.8)
            root.addChildNode(chain)
        }
    }

    /// Soft pasture water tank (turnout densify)
    private static func addPastureWaterTank(to root: SCNNode, at p: SCNVector3) {
        let tank = SCNNode(geometry: SCNCylinder(radius: 0.85, height: 0.7))
        tank.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.45, metalness: 0.35)
        tank.position = p + SCNVector3(4.5, 0.35, -4.0)
        tank.castsShadow = true
        root.addChildNode(tank)
        let water = SCNNode(geometry: SCNCylinder(radius: 0.75, height: 0.05))
        water.geometry?.firstMaterial = Materials3D.water()
        water.position = p + SCNVector3(4.5, 0.65, -4.0)
        root.addChildNode(water)
        let rim = SCNNode(geometry: SCNTorus(ringRadius: 0.86, pipeRadius: 0.03))
        rim.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.5)
        rim.position = p + SCNVector3(4.5, 0.7, -4.0)
        root.addChildNode(rim)
    }

    /// Soft jump number standards 1–3 (Hilary densify)
    private static func addJumpNumberStandards(to root: SCNNode, at p: SCNVector3) {
        for i in 0..<3 {
            let std = SCNNode(geometry: SCNBox(width: 0.15, height: 1.2, length: 0.15, chamferRadius: 0.02))
            std.geometry?.firstMaterial = Materials3D.wood(RanchPalette.cream)
            std.position = p + SCNVector3(-5.5 + Float(i) * 0.4, 0.6, -3.0)
            std.castsShadow = true
            root.addChildNode(std)
            let plate = SCNNode(geometry: SCNBox(width: 0.3, height: 0.3, length: 0.04, chamferRadius: 0.01))
            plate.geometry?.firstMaterial = Materials3D.satin(RanchPalette.terracotta, roughness: 0.55)
            plate.position = p + SCNVector3(-5.5 + Float(i) * 0.4, 1.1, -3.0)
            root.addChildNode(plate)
        }
    }

    /// Soft barrel alley hay wall (Olivia densify)
    private static func addBarrelAlleyHayWall(to root: SCNNode, at p: SCNVector3) {
        let hay = Materials3D.hay()
        for i in 0..<4 {
            for h in 0..<2 {
                let bale = SCNNode(geometry: SCNBox(width: 0.85, height: 0.45, length: 0.5, chamferRadius: 0.03))
                bale.geometry?.firstMaterial = hay
                bale.position = p + SCNVector3(5.5, 0.25 + Float(h) * 0.48, Float(i) * 1.0 - 1.5)
                bale.eulerAngles.y = Float(h) * 0.08
                bale.castsShadow = true
                root.addChildNode(bale)
            }
        }
    }

    /// Soft dressage corner letter flags (Abby densify)
    private static func addDressageLetterFlags(to root: SCNNode, at p: SCNVector3) {
        let letters = ["A", "C", "E", "B"]
        let spots: [(Float, Float)] = [(0, 5.8), (0, -5.8), (-6.2, 0), (6.2, 0)]
        for (i, spot) in spots.enumerated() {
            let pole = SCNNode(geometry: SCNCylinder(radius: 0.035, height: 1.4))
            pole.geometry?.firstMaterial = Materials3D.wood(RanchPalette.cream)
            pole.position = p + SCNVector3(spot.0, 0.7, spot.1)
            pole.castsShadow = true
            root.addChildNode(pole)
            let flag = SCNNode(geometry: SCNBox(width: 0.35, height: 0.28, length: 0.03, chamferRadius: 0.01))
            flag.geometry?.firstMaterial = Materials3D.satin(RanchPalette.accent, roughness: 0.6)
            flag.position = p + SCNVector3(spot.0 + 0.2, 1.25, spot.1)
            root.addChildNode(flag)
            let text = SCNText(string: letters[i], extrusionDepth: 0.01)
            text.font = UIFont(name: "Georgia-Bold", size: 0.14) ?? .systemFont(ofSize: 0.14, weight: .bold)
            text.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.5)
            let label = SCNNode(geometry: text)
            let (bmin, bmax) = label.boundingBox
            label.pivot = SCNMatrix4MakeTranslation((bmin.x + bmax.x) / 2, bmin.y, 0)
            label.position = p + SCNVector3(spot.0 + 0.2, 1.15, spot.1 + 0.03)
            root.addChildNode(label)
        }
    }

    /// Soft forest berry bushes — foliage clumps (B14 no voxel)
    private static func addForestBerryBushes(to root: SCNNode, at p: SCNVector3) {
        let leaf = Materials3D.foliage(RanchPalette.sage)
        for i in 0..<6 {
            let ox = Float((i * 4) % 9) * 0.9 - 3.5
            let oz = Float((i * 7) % 8) * 0.85 - 2.5
            let bush = SCNNode(geometry: SCNSphere(radius: CGFloat(0.35 + Float(i % 3) * 0.08)))
            bush.geometry?.firstMaterial = leaf
            bush.position = p + SCNVector3(ox, 0.3, oz)
            bush.scale = SCNVector3(1.2, 0.7, 1.1)
            bush.castsShadow = true
            root.addChildNode(bush)
            let berry = SCNNode(geometry: SCNSphere(radius: 0.04))
            berry.geometry?.firstMaterial = Materials3D.satin(RanchPalette.terracotta, roughness: 0.55)
            berry.position = p + SCNVector3(ox, 0.45, oz)
            root.addChildNode(berry)
        }
    }

    /// Soft beach driftwood bench (shore densify)
    private static func addBeachDriftwoodBench(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let seat = SCNNode(geometry: SCNCylinder(radius: 0.18, height: 1.6))
        seat.geometry?.firstMaterial = wood
        seat.eulerAngles.z = .pi / 2
        seat.position = p + SCNVector3(1.5, 0.35, 2.8)
        seat.castsShadow = true
        root.addChildNode(seat)
        for x in [-0.6, 0.6] as [Float] {
            let leg = SCNNode(geometry: SCNCylinder(radius: 0.1, height: 0.35))
            leg.geometry?.firstMaterial = wood
            leg.position = p + SCNVector3(1.5 + x, 0.15, 2.8)
            root.addChildNode(leg)
        }
    }

    /// Soft town-path dry shoulder stamps (B13/B15)
    private static func addTownPathDryShoulder(to root: SCNNode) {
        let barn = WorldCoords3D.place(.barn)
        let plaza = WorldCoords3D.place(.townPlaza)
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.98
        for i in 0..<10 {
            let t = Float(i) / 9
            let x = barn.x + (plaza.x - barn.x) * t
            let z = barn.z + (plaza.z - barn.z) * t
            let pad = SCNNode(geometry: SCNCylinder(radius: CGFloat(0.45 + Float(i % 2) * 0.1), height: 0.03))
            pad.geometry?.firstMaterial = dirt
            pad.position = SCNVector3(x + 1.8, 0.014, z + Float(i % 3) * 0.15 - 0.15)
            pad.scale = SCNVector3(1.25, 1, 0.8)
            root.addChildNode(pad)
        }
    }

    /// Soft barn pitchfork lean (care densify)
    private static func addBarnPitchforkLean(to root: SCNNode, at p: SCNVector3) {
        let handle = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 1.6))
        handle.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        handle.position = p + SCNVector3(-3.5, 0.9, 6.0)
        handle.eulerAngles.x = -0.35
        handle.castsShadow = true
        root.addChildNode(handle)
        let head = SCNNode(geometry: SCNBox(width: 0.35, height: 0.05, length: 0.2, chamferRadius: 0.01))
        head.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.55)
        head.position = p + SCNVector3(-3.5, 0.2, 6.35)
        root.addChildNode(head)
        for i in 0..<4 {
            let tine = SCNNode(geometry: SCNCylinder(radius: 0.012, height: 0.25))
            tine.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.55)
            tine.position = p + SCNVector3(-3.65 + Float(i) * 0.1, 0.12, 6.4)
            root.addChildNode(tine)
        }
    }

    /// Soft Gary blanket shelf (tack densify)
    private static func addGaryBlanketShelf(to root: SCNNode, at p: SCNVector3) {
        let shelf = SCNNode(geometry: SCNBox(width: 1.4, height: 0.08, length: 0.5, chamferRadius: 0.02))
        shelf.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        shelf.position = p + SCNVector3(0, 1.5, 1.8)
        shelf.castsShadow = true
        root.addChildNode(shelf)
        for i in 0..<3 {
            let blanket = SCNNode(geometry: SCNBox(width: 0.35, height: 0.12, length: 0.4, chamferRadius: 0.02))
            blanket.geometry?.firstMaterial = Materials3D.satin(
                [RanchPalette.terracotta, RanchPalette.accent, RanchPalette.ochre][i], roughness: 0.7
            )
            blanket.position = p + SCNVector3(Float(i) * 0.4 - 0.4, 1.65, 1.8)
            root.addChildNode(blanket)
        }
    }

    /// Soft Mary candy / treat jars (treat shop densify)
    private static func addMaryCandyJars(to root: SCNNode, at p: SCNVector3) {
        for i in 0..<4 {
            let jar = SCNNode(geometry: SCNCylinder(radius: 0.12, height: 0.35))
            jar.geometry?.firstMaterial = Materials3D.satin(RanchPalette.skyHorizon, roughness: 0.25, metalness: 0.15)
            jar.position = p + SCNVector3(-1.2 + Float(i) * 0.4, 1.2, 2.1)
            jar.castsShadow = true
            root.addChildNode(jar)
            let candy = SCNNode(geometry: SCNSphere(radius: 0.08))
            candy.geometry?.firstMaterial = Materials3D.satin(
                [RanchPalette.terracotta, RanchPalette.ochre, RanchPalette.accent, RanchPalette.cream][i], roughness: 0.55
            )
            candy.position = p + SCNVector3(-1.2 + Float(i) * 0.4, 1.25, 2.1)
            root.addChildNode(candy)
        }
    }

    /// Soft well hand pump (design-42 free water densify)
    private static func addWellHandPump(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.55)
        let body = SCNNode(geometry: SCNCylinder(radius: 0.08, height: 0.9))
        body.geometry?.firstMaterial = metal
        body.position = p + SCNVector3(1.2, 0.55, 0.8)
        body.castsShadow = true
        root.addChildNode(body)
        let handle = SCNNode(geometry: SCNBox(width: 0.45, height: 0.05, length: 0.05, chamferRadius: 0.01))
        handle.geometry?.firstMaterial = metal
        handle.position = p + SCNVector3(1.4, 1.05, 0.8)
        handle.eulerAngles.z = -0.4
        root.addChildNode(handle)
        let spout = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 0.25))
        spout.geometry?.firstMaterial = metal
        spout.eulerAngles.z = .pi / 2
        spout.position = p + SCNVector3(1.0, 0.7, 0.8)
        root.addChildNode(spout)
    }

    /// Soft meadow butterfly flower patch (B14 foliage densify)
    private static func addMeadowButterflyPatch(to root: SCNNode, at p: SCNVector3) {
        let leaf = Materials3D.foliage(RanchPalette.meadow)
        for i in 0..<8 {
            let ox = Float((i * 3) % 7) * 0.55 - 1.8
            let oz = Float((i * 5) % 6) * 0.5 - 1.2
            for b in 0..<3 {
                let blade = GeometryKit3D.taperedBlade(width: 0.04, height: 0.35, material: leaf, curve: 0.14)
                blade.position = p + SCNVector3(ox + 3.5, 0.05, oz + 1.5)
                blade.eulerAngles.y = Float(b + i) * 0.8
                root.addChildNode(blade)
            }
            let bloom = SCNNode(geometry: SCNSphere(radius: 0.05))
            bloom.geometry?.firstMaterial = Materials3D.satin(
                [RanchPalette.ochre, RanchPalette.terracotta, RanchPalette.cream][i % 3], roughness: 0.6
            )
            bloom.position = p + SCNVector3(ox + 3.5, 0.32, oz + 1.5)
            root.addChildNode(bloom)
        }
    }

    /// Soft race outer rail posts (B107 densify)
    private static func addRaceOuterRailPosts(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.cream)
        for i in 0..<16 {
            let a = Float(i) / 16 * (.pi * 2)
            let rx: Float = 7.5
            let rz: Float = 4.8
            let post = SCNNode(geometry: SCNCylinder(radius: 0.05, height: 1.1))
            post.geometry?.firstMaterial = wood
            post.position = p + SCNVector3(cos(a) * rx, 0.55, sin(a) * rz)
            post.castsShadow = true
            root.addChildNode(post)
        }
    }

    /// Soft jump cup standards pair (Hilary densify)
    private static func addJumpCupStandards(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        for x in [-2.0, 2.0] as [Float] {
            let std = SCNNode(geometry: SCNBox(width: 0.14, height: 1.4, length: 0.14, chamferRadius: 0.02))
            std.geometry?.firstMaterial = wood
            std.position = p + SCNVector3(x, 0.7, -2.0)
            std.castsShadow = true
            root.addChildNode(std)
            for y: Float in [0.5, 0.85, 1.15] {
                let cup = SCNNode(geometry: SCNBox(width: 0.2, height: 0.05, length: 0.08, chamferRadius: 0.01))
                cup.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.4)
                cup.position = p + SCNVector3(x, y, -2.0)
                root.addChildNode(cup)
            }
        }
        let rail = SCNNode(geometry: SCNCylinder(radius: 0.05, height: 3.9))
        rail.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.6)
        rail.eulerAngles.z = .pi / 2
        rail.position = p + SCNVector3(0, 0.9, -2.0)
        root.addChildNode(rail)
    }

    /// Soft orchard crate + ladder pair (farm densify)
    private static func addOrchardCrateLadderPair(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        let crate = SCNNode(geometry: SCNBox(width: 0.7, height: 0.5, length: 0.55, chamferRadius: 0.03))
        crate.geometry?.firstMaterial = wood
        crate.position = p + SCNVector3(2.5, 0.28, 1.5)
        crate.castsShadow = true
        root.addChildNode(crate)
        for i in 0..<3 {
            let fruit = SCNNode(geometry: SCNSphere(radius: 0.08))
            fruit.geometry?.firstMaterial = Materials3D.satin(RanchPalette.terracotta, roughness: 0.55)
            fruit.position = p + SCNVector3(2.35 + Float(i) * 0.12, 0.58, 1.5)
            root.addChildNode(fruit)
        }
    }

    /// Soft house chimney pot densify
    private static func addHouseChimneyPot(to root: SCNNode, at p: SCNVector3) {
        let pot = SCNNode(geometry: SCNCylinder(radius: 0.14, height: 0.35))
        pot.geometry?.firstMaterial = Materials3D.matte(RanchPalette.terracotta, roughness: 0.88)
        pot.position = p + SCNVector3(1.5, 5.4, -0.5)
        pot.castsShadow = true
        root.addChildNode(pot)
        let rim = SCNNode(geometry: SCNTorus(ringRadius: 0.15, pipeRadius: 0.025))
        rim.geometry?.firstMaterial = Materials3D.matte(RanchPalette.stone, roughness: 0.9)
        rim.position = p + SCNVector3(1.5, 5.55, -0.5)
        root.addChildNode(rim)
    }

    /// Soft wash soap bottles (care densify)
    private static func addWashSoapBottles(to root: SCNNode, at p: SCNVector3) {
        for i in 0..<4 {
            let bottle = SCNNode(geometry: SCNCylinder(radius: CGFloat(0.05 + Float(i % 2) * 0.015), height: 0.22))
            bottle.geometry?.firstMaterial = Materials3D.satin(
                [RanchPalette.cream, RanchPalette.accent, RanchPalette.ochre, RanchPalette.skyHorizon][i],
                roughness: 0.4
            )
            bottle.position = p + SCNVector3(-1.5 + Float(i) * 0.25, 1.1, 1.4)
            root.addChildNode(bottle)
        }
    }

    /// Soft pasture gate latch post densify (B11)
    private static func addPastureGateLatchPost(to root: SCNNode, at p: SCNVector3) {
        let post = SCNNode(geometry: SCNCylinder(radius: 0.1, height: 1.5))
        post.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        post.position = p + SCNVector3(0, 0.75, 0.3)
        post.castsShadow = true
        root.addChildNode(post)
        let latch = SCNNode(geometry: SCNBox(width: 0.35, height: 0.08, length: 0.08, chamferRadius: 0.015))
        latch.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.5)
        latch.position = p + SCNVector3(0.15, 0.9, 0.3)
        root.addChildNode(latch)
        let cap = SCNNode(geometry: SCNSphere(radius: 0.12))
        cap.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        cap.position = p + SCNVector3(0, 1.55, 0.3)
        root.addChildNode(cap)
    }

    /// Soft forest fern clumps — foliage blades (B14)
    private static func addForestFernClumps(to root: SCNNode, at p: SCNVector3) {
        let fern = Materials3D.foliage(RanchPalette.sageDeep)
        for i in 0..<7 {
            let ox = Float((i * 5) % 10) * 0.8 - 3.5
            let oz = Float((i * 3) % 8) * 0.7 - 2.5
            for b in 0..<5 {
                let blade = GeometryKit3D.taperedBlade(
                    width: 0.06, height: CGFloat(0.4 + Float(b) * 0.08),
                    material: fern, curve: 0.18
                )
                blade.position = p + SCNVector3(ox, 0.05, oz)
                blade.eulerAngles.y = Float(b) * 0.9 + Float(i) * 0.2
                root.addChildNode(blade)
            }
        }
    }

    /// Soft lawn stepping dirt pads (B15 dry path)
    private static func addLawnSteppingDirtPads(to root: SCNNode, at p: SCNVector3) {
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.98
        for i in 0..<6 {
            let pad = SCNNode(geometry: SCNCylinder(radius: CGFloat(0.35 + Float(i % 2) * 0.08), height: 0.04))
            pad.geometry?.firstMaterial = dirt
            pad.position = p + SCNVector3(Float(i) * 0.7 - 1.8, 0.02, 1.5 + Float(i % 2) * 0.2)
            pad.scale = SCNVector3(1.2, 1, 0.9)
            root.addChildNode(pad)
        }
    }

    /// Soft Rosa feed buckets for sale horses (design-42)
    private static func addRosaFeedBuckets(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.4)
        for i in 0..<3 {
            let bucket = SCNNode(geometry: SCNCylinder(radius: 0.2, height: 0.3))
            bucket.geometry?.firstMaterial = metal
            bucket.position = p + SCNVector3(Float(i) * 2.0 - 2.0, 0.2, 0.5)
            bucket.castsShadow = true
            root.addChildNode(bucket)
            let feed = SCNNode(geometry: SCNCylinder(radius: 0.16, height: 0.06))
            feed.geometry?.firstMaterial = Materials3D.hay()
            feed.position = p + SCNVector3(Float(i) * 2.0 - 2.0, 0.35, 0.5)
            root.addChildNode(feed)
        }
    }

    /// Soft Juan salt block stand (breeding densify)
    private static func addJuanSaltBlockStand(to root: SCNNode, at p: SCNVector3) {
        let stand = SCNNode(geometry: SCNBox(width: 0.55, height: 0.45, length: 0.55, chamferRadius: 0.03))
        stand.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        stand.position = p + SCNVector3(2.0, 0.25, 1.8)
        stand.castsShadow = true
        root.addChildNode(stand)
        let block = SCNNode(geometry: SCNBox(width: 0.35, height: 0.25, length: 0.35, chamferRadius: 0.02))
        block.geometry?.firstMaterial = Materials3D.matte(RanchPalette.cream, roughness: 0.9)
        block.position = p + SCNVector3(2.0, 0.55, 1.8)
        root.addChildNode(block)
    }

    /// Soft Frank seed sack stack (plant shop densify)
    private static func addFrankSeedSackStack(to root: SCNNode, at p: SCNVector3) {
        for i in 0..<4 {
            let sack = SCNNode(geometry: SCNBox(
                width: CGFloat(0.45 + Float(i % 2) * 0.08),
                height: 0.35,
                length: 0.35,
                chamferRadius: 0.04
            ))
            sack.geometry?.firstMaterial = Materials3D.matte(
                [RanchPalette.ochre, RanchPalette.dirt, RanchPalette.cream, RanchPalette.sand][i],
                roughness: 0.92
            )
            sack.position = p + SCNVector3(Float(i % 2) * 0.5 - 0.25, 0.2 + Float(i / 2) * 0.38, -1.2)
            sack.castsShadow = true
            root.addChildNode(sack)
        }
    }

    /// Soft Ray boot rack (clothes densify)
    private static func addRayBootRack(to root: SCNNode, at p: SCNVector3) {
        let rack = SCNNode(geometry: SCNBox(width: 1.2, height: 0.08, length: 0.4, chamferRadius: 0.02))
        rack.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        rack.position = p + SCNVector3(0, 0.35, 1.8)
        rack.castsShadow = true
        root.addChildNode(rack)
        let leather = Materials3D.satin(UIColor(red: 0.25, green: 0.15, blue: 0.08, alpha: 1), roughness: 0.65)
        for i in 0..<4 {
            let boot = SCNNode(geometry: SCNCylinder(radius: 0.07, height: 0.35))
            boot.geometry?.firstMaterial = leather
            boot.position = p + SCNVector3(Float(i) * 0.28 - 0.42, 0.55, 1.8)
            root.addChildNode(boot)
        }
    }

    /// Soft Mark trailer hitch block (equipment densify)
    private static func addMarkTrailerHitchBlock(to root: SCNNode, at p: SCNVector3) {
        let block = SCNNode(geometry: SCNBox(width: 0.5, height: 0.35, length: 0.4, chamferRadius: 0.03))
        block.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        block.position = p + SCNVector3(1.2, 0.2, 1.2)
        block.castsShadow = true
        root.addChildNode(block)
        let hitch = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 0.5))
        hitch.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.55)
        hitch.eulerAngles.z = .pi / 2
        hitch.position = p + SCNVector3(0.85, 0.4, 1.2)
        root.addChildNode(hitch)
        let ball = SCNNode(geometry: SCNSphere(radius: 0.06))
        ball.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.3, metalness: 0.6)
        ball.position = p + SCNVector3(0.6, 0.4, 1.2)
        root.addChildNode(ball)
    }

    /// Soft dressage short-side corner rails (Abby densify)
    private static func addDressageCornerRails(to root: SCNNode, at p: SCNVector3) {
        let cream = Materials3D.wood(RanchPalette.cream)
        for zSign: Float in [-1, 1] {
            for i in 0..<4 {
                let post = SCNNode(geometry: SCNCylinder(radius: 0.05, height: 0.9))
                post.geometry?.firstMaterial = cream
                post.position = p + SCNVector3(Float(i) * 2.5 - 3.75, 0.45, zSign * 5.4)
                post.castsShadow = true
                root.addChildNode(post)
            }
            for y: Float in [0.3, 0.65] {
                let rail = SCNNode(geometry: SCNBox(width: 7.6, height: 0.07, length: 0.07, chamferRadius: 0.01))
                rail.geometry?.firstMaterial = cream
                rail.position = p + SCNVector3(0, y, zSign * 5.4)
                root.addChildNode(rail)
            }
        }
    }

    /// Soft barrel start cones (Olivia densify)
    private static func addBarrelStartCones(to root: SCNNode, at p: SCNVector3) {
        for x in [-1.5, 1.5] as [Float] {
            let cone = SCNNode(geometry: SCNCone(topRadius: 0.02, bottomRadius: 0.16, height: 0.4))
            cone.geometry?.firstMaterial = Materials3D.satin(RanchPalette.terracotta, roughness: 0.55)
            cone.position = p + SCNVector3(x, 0.2, 5.8)
            cone.castsShadow = true
            root.addChildNode(cone)
        }
    }

    /// Soft race paddock hinged gate (B11 family)
    private static func addRacePaddockGate(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        let bark = Materials3D.wood(RanchPalette.bark)
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.5)
        for x in [-1.2, 1.2] as [Float] {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.09, height: 1.4))
            post.geometry?.firstMaterial = bark
            post.position = p + SCNVector3(-8.2 + x, 0.7, 0)
            post.castsShadow = true
            root.addChildNode(post)
        }
        let leaf = SCNNode()
        let kick = SCNNode(geometry: SCNBox(width: 2.1, height: 0.5, length: 0.08, chamferRadius: 0.015))
        kick.geometry?.firstMaterial = bark
        kick.position = SCNVector3(1.05, 0.28, 0)
        leaf.addChildNode(kick)
        for y: Float in [0.7, 1.05] {
            let rail = SCNNode(geometry: SCNBox(width: 2.05, height: 0.08, length: 0.07, chamferRadius: 0.01))
            rail.geometry?.firstMaterial = wood
            rail.position = SCNVector3(1.05, y, 0)
            leaf.addChildNode(rail)
        }
        for hy: Float in [0.25, 0.7, 1.15] {
            let hinge = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 0.12))
            hinge.geometry?.firstMaterial = metal
            hinge.eulerAngles.z = .pi / 2
            hinge.position = SCNVector3(0.05, hy, 0)
            leaf.addChildNode(hinge)
        }
        leaf.position = p + SCNVector3(-9.4, 0, 0)
        leaf.eulerAngles.y = -0.65
        root.addChildNode(leaf)
    }

    /// Soft beach sandbag seam — dry sand, contained (B15)
    private static func addBeachSandbagSeam(to root: SCNNode, at p: SCNVector3) {
        let sand = Materials3D.matte(RanchPalette.sand, roughness: 0.96)
        for i in 0..<8 {
            let bag = SCNNode(geometry: SCNBox(width: 0.55, height: 0.25, length: 0.35, chamferRadius: 0.06))
            bag.geometry?.firstMaterial = sand
            bag.position = p + SCNVector3(Float(i) * 0.5 - 1.8, 0.15, -4.0)
            bag.eulerAngles.y = Float(i % 2) * 0.1 - 0.05
            bag.castsShadow = true
            root.addChildNode(bag)
        }
    }

    /// Soft barn aisle lanterns (HT warm stall light densify)
    private static func addBarnAisleLanterns(to root: SCNNode, at p: SCNVector3) {
        for i in 0..<4 {
            let hanger = SCNNode(geometry: SCNCylinder(radius: 0.015, height: 0.4))
            hanger.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.5)
            hanger.position = p + SCNVector3(0, 3.4, Float(i) * 3.0 - 4.5)
            root.addChildNode(hanger)
            let lamp = SCNNode(geometry: SCNSphere(radius: 0.12))
            lamp.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.35)
            lamp.position = p + SCNVector3(0, 3.15, Float(i) * 3.0 - 4.5)
            root.addChildNode(lamp)
            let light = SCNNode()
            light.light = SCNLight()
            light.light?.type = .omni
            light.light?.color = UIColor(red: 1.0, green: 0.8, blue: 0.5, alpha: 1)
            light.light?.intensity = 160
            light.light?.attenuationStartDistance = 0.3
            light.light?.attenuationEndDistance = 5
            light.position = lamp.position
            root.addChildNode(light)
        }
    }

    /// Soft wash rubber mat — dry matte (B15)
    private static func addWashRubberMat(to root: SCNNode, at p: SCNVector3) {
        let mat = Materials3D.matte(RanchPalette.dirt, roughness: 0.97)
        let pad = SCNNode(geometry: SCNCylinder(radius: 1.6, height: 0.04))
        pad.geometry?.firstMaterial = mat
        pad.position = p + SCNVector3(0, 0.025, 0)
        pad.scale = SCNVector3(1.2, 1, 1.0)
        root.addChildNode(pad)
    }

    /// Soft plaza notice kiosk (town densify / design-42 quests)
    private static func addPlazaNoticeKiosk(to root: SCNNode, at p: SCNVector3) {
        let post = SCNNode(geometry: SCNCylinder(radius: 0.08, height: 2.0))
        post.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        post.position = p + SCNVector3(-3.5, 1.0, 3.5)
        post.castsShadow = true
        root.addChildNode(post)
        let board = SCNNode(geometry: SCNBox(width: 1.3, height: 1.0, length: 0.08, chamferRadius: 0.02))
        board.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        board.position = p + SCNVector3(-3.5, 1.5, 3.5)
        root.addChildNode(board)
        for i in 0..<3 {
            let paper = SCNNode(geometry: SCNBox(width: 0.3, height: 0.35, length: 0.02, chamferRadius: 0.005))
            paper.geometry?.firstMaterial = Materials3D.matte(RanchPalette.cream, roughness: 0.9)
            paper.position = p + SCNVector3(-3.85 + Float(i) * 0.35, 1.55, 3.55)
            root.addChildNode(paper)
        }
    }

    /// Soft cave approach dry dirt pads (B13/B15/B111)
    private static func addCaveApproachDirtPads(to root: SCNNode, at p: SCNVector3) {
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.98
        for i in 0..<6 {
            let t = Float(i) / 5
            let pad = SCNNode(geometry: SCNCylinder(radius: CGFloat(0.5 + Float(i % 2) * 0.1), height: 0.035))
            pad.geometry?.firstMaterial = dirt
            pad.position = p + SCNVector3(3.0 + t * 2.0, 0.015, -2.5 - t * 1.8)
            pad.scale = SCNVector3(1.3, 1, 0.85)
            root.addChildNode(pad)
        }
    }

    /// Soft jump arena in-gate — hinged leaf on posts (B11)
    private static func addJumpInGate(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        let bark = Materials3D.wood(RanchPalette.bark)
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.55)
        for x in [-1.1, 1.1] as [Float] {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.1, height: 1.55))
            post.geometry?.firstMaterial = bark
            post.position = p + SCNVector3(x - 6.5, 0.78, 7.2)
            post.castsShadow = true
            root.addChildNode(post)
        }
        let leaf = SCNNode()
        let kick = SCNNode(geometry: SCNBox(width: 2.0, height: 0.55, length: 0.09, chamferRadius: 0.015))
        kick.geometry?.firstMaterial = bark
        kick.position = SCNVector3(1.0, 0.3, 0)
        leaf.addChildNode(kick)
        for y: Float in [0.75, 1.15] {
            let rail = SCNNode(geometry: SCNBox(width: 1.95, height: 0.08, length: 0.07, chamferRadius: 0.01))
            rail.geometry?.firstMaterial = wood
            rail.position = SCNVector3(1.0, y, 0)
            leaf.addChildNode(rail)
        }
        for hy: Float in [0.28, 0.75, 1.22] {
            let hinge = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 0.12))
            hinge.geometry?.firstMaterial = metal
            hinge.eulerAngles.z = .pi / 2
            hinge.position = SCNVector3(0.05, hy, 0)
            leaf.addChildNode(hinge)
        }
        leaf.position = p + SCNVector3(-7.6, 0, 7.2)
        leaf.eulerAngles.y = 0.7
        root.addChildNode(leaf)
    }

    private static func addMaryElixirShelf(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        let board = SCNNode(geometry: SCNBox(width: 1.1, height: 0.08, length: 0.35, chamferRadius: 0.015))
        board.geometry?.firstMaterial = wood
        board.position = p + SCNVector3(-1.6, 1.1, 0.9)
        board.castsShadow = true
        root.addChildNode(board)
        for i in 0..<4 {
            let bottle = SCNNode(geometry: SCNCylinder(radius: 0.06, height: 0.28))
            bottle.geometry?.firstMaterial = Materials3D.satin(
                [RanchPalette.sage, RanchPalette.terracotta, RanchPalette.ochre, RanchPalette.cream][i],
                roughness: 0.4
            )
            bottle.position = p + SCNVector3(-1.95 + Float(i) * 0.22, 1.28, 0.9)
            root.addChildNode(bottle)
            let cork = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 0.05))
            cork.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            cork.position = bottle.position + SCNVector3(0, 0.16, 0)
            root.addChildNode(cork)
        }
    }

    /// Soft meadow trail grit pads — dry matte (B13/B15)
    private static func addMeadowTrailGritPads(to root: SCNNode, at p: SCNVector3) {
        let grit = Materials3D.dirt()
        grit.roughness.contents = 0.97
        for i in 0..<7 {
            let t = Float(i) / 6
            let pad = SCNNode(geometry: SCNCylinder(radius: CGFloat(0.45 + Float(i % 3) * 0.08), height: 0.03))
            pad.geometry?.firstMaterial = grit
            pad.position = p + SCNVector3(-2.0 + t * 5.5, 0.015, 1.5 - t * 0.6)
            pad.scale = SCNVector3(1.4, 1, 0.9)
            root.addChildNode(pad)
        }
    }

    /// Soft Gary stirrup hooks (tack shop densify / design-42)
    private static func addGaryStirrupHooks(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.6)
        let board = SCNNode(geometry: SCNBox(width: 0.9, height: 0.7, length: 0.08, chamferRadius: 0.015))
        board.geometry?.firstMaterial = wood
        board.position = p + SCNVector3(-1.7, 1.2, 1.1)
        board.castsShadow = true
        root.addChildNode(board)
        for i in 0..<3 {
            let peg = SCNNode(geometry: SCNCylinder(radius: 0.025, height: 0.14))
            peg.geometry?.firstMaterial = metal
            peg.eulerAngles.x = .pi / 2
            peg.position = p + SCNVector3(-1.95 + Float(i) * 0.25, 1.35, 1.18)
            root.addChildNode(peg)
            let stirrup = SCNNode(geometry: SCNTorus(ringRadius: 0.1, pipeRadius: 0.02))
            stirrup.geometry?.firstMaterial = metal
            stirrup.position = peg.position + SCNVector3(0, -0.18, 0.05)
            stirrup.eulerAngles.x = 0.3
            root.addChildNode(stirrup)
        }
    }

    /// Soft Rosa hay wall rack (horse sales densify)
    private static func addRosaHayWallRack(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let hay = Materials3D.hay()
        let frame = SCNNode(geometry: SCNBox(width: 1.6, height: 1.0, length: 0.4, chamferRadius: 0.02))
        frame.geometry?.firstMaterial = wood
        frame.position = p + SCNVector3(2.0, 0.7, -1.4)
        frame.castsShadow = true
        root.addChildNode(frame)
        for i in 0..<2 {
            let flake = SCNNode(geometry: SCNBox(width: 1.4, height: 0.35, length: 0.32, chamferRadius: 0.04))
            flake.geometry?.firstMaterial = hay
            flake.position = p + SCNVector3(2.0, 0.4 + Float(i) * 0.4, -1.4)
            root.addChildNode(flake)
        }
    }

    /// Soft Juan breeding record board (design-42 breeding)
    private static func addJuanBreedingBoard(to root: SCNNode, at p: SCNVector3) {
        let post = SCNNode(geometry: SCNCylinder(radius: 0.07, height: 1.8))
        post.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        post.position = p + SCNVector3(-2.2, 0.9, 1.5)
        post.castsShadow = true
        root.addChildNode(post)
        let board = SCNNode(geometry: SCNBox(width: 1.2, height: 0.9, length: 0.07, chamferRadius: 0.02))
        board.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        board.position = p + SCNVector3(-2.2, 1.4, 1.5)
        root.addChildNode(board)
        for i in 0..<4 {
            let slip = SCNNode(geometry: SCNBox(width: 0.45, height: 0.15, length: 0.02, chamferRadius: 0.005))
            slip.geometry?.firstMaterial = Materials3D.matte(RanchPalette.cream, roughness: 0.9)
            slip.position = p + SCNVector3(-2.4 + Float(i % 2) * 0.4, 1.55 - Float(i / 2) * 0.25, 1.55)
            root.addChildNode(slip)
        }
    }

    /// Soft Frank compost fork lean (garden densify)
    private static func addFrankCompostForkLean(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.55)
        let wood = Materials3D.wood(RanchPalette.bark)
        let handle = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 1.4))
        handle.geometry?.firstMaterial = wood
        handle.position = p + SCNVector3(1.5, 0.7, 1.8)
        handle.eulerAngles.z = 0.25
        handle.castsShadow = true
        root.addChildNode(handle)
        let head = SCNNode(geometry: SCNBox(width: 0.35, height: 0.08, length: 0.12, chamferRadius: 0.01))
        head.geometry?.firstMaterial = metal
        head.position = p + SCNVector3(1.65, 0.12, 1.8)
        head.eulerAngles.z = 0.25
        root.addChildNode(head)
        for i in 0..<4 {
            let tine = SCNNode(geometry: SCNCylinder(radius: 0.012, height: 0.28))
            tine.geometry?.firstMaterial = metal
            tine.position = p + SCNVector3(1.52 + Float(i) * 0.08, 0.02, 1.8)
            tine.eulerAngles.z = 0.25
            root.addChildNode(tine)
        }
    }

    /// Soft beach kelp treat crate (B109 mer densify)
    private static func addBeachKelpTreatCrate(to root: SCNNode, at p: SCNVector3) {
        let crate = SCNNode(geometry: SCNBox(width: 0.7, height: 0.4, length: 0.55, chamferRadius: 0.02))
        crate.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        crate.position = p + SCNVector3(-2.5, 0.22, -2.0)
        crate.castsShadow = true
        root.addChildNode(crate)
        for i in 0..<5 {
            let kelp = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 0.35 + Float(i % 2) * 0.1))
            kelp.geometry?.firstMaterial = Materials3D.satin(RanchPalette.sageDeep, roughness: 0.85)
            kelp.position = p + SCNVector3(-2.7 + Float(i) * 0.1, 0.45, -2.0)
            kelp.eulerAngles.z = Float(i) * 0.15 - 0.3
            root.addChildNode(kelp)
        }
    }

    /// Soft pasture Dutch gate latch plate (B11 hardware densify)
    private static func addPastureDutchLatchPlate(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.65)
        let wood = Materials3D.wood(RanchPalette.bark)
        let post = SCNNode(geometry: SCNCylinder(radius: 0.11, height: 1.6))
        post.geometry?.firstMaterial = wood
        post.position = p + SCNVector3(-4.2, 0.8, 3.5)
        post.castsShadow = true
        root.addChildNode(post)
        let plate = SCNNode(geometry: SCNBox(width: 0.28, height: 0.35, length: 0.06, chamferRadius: 0.01))
        plate.geometry?.firstMaterial = metal
        plate.position = p + SCNVector3(-4.0, 1.0, 3.5)
        root.addChildNode(plate)
        let latch = SCNNode(geometry: SCNBox(width: 0.22, height: 0.05, length: 0.05, chamferRadius: 0.01))
        latch.geometry?.firstMaterial = metal
        latch.position = p + SCNVector3(-3.85, 1.05, 3.55)
        root.addChildNode(latch)
        let handle = SCNNode(geometry: SCNTorus(ringRadius: 0.06, pipeRadius: 0.015))
        handle.geometry?.firstMaterial = metal
        handle.position = p + SCNVector3(-3.75, 1.05, 3.6)
        handle.eulerAngles.y = .pi / 2
        root.addChildNode(handle)
    }

    /// Soft dressage mounting block with dry pad (Abby / B15)
    private static func addDressageMountingBlockPad(to root: SCNNode, at p: SCNVector3) {
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.97
        let pad = SCNNode(geometry: SCNCylinder(radius: 1.1, height: 0.035))
        pad.geometry?.firstMaterial = dirt
        pad.position = p + SCNVector3(-5.5, 0.02, 4.0)
        pad.scale = SCNVector3(1.2, 1, 0.9)
        root.addChildNode(pad)
        let wood = Materials3D.wood(RanchPalette.woodLight)
        for step in 0..<3 {
            let w: Float = 0.9 - Float(step) * 0.15
            let block = SCNNode(geometry: SCNBox(width: CGFloat(w), height: 0.22, length: 0.45, chamferRadius: 0.02))
            block.geometry?.firstMaterial = wood
            block.position = p + SCNVector3(-5.5, 0.12 + Float(step) * 0.22, 4.0 - Float(step) * 0.08)
            block.castsShadow = true
            root.addChildNode(block)
        }
    }

    /// Soft barrel alley dry dirt ribbon (Olivia / B15)
    private static func addBarrelAlleyDirt(to root: SCNNode, at p: SCNVector3) {
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.98
        for i in 0..<8 {
            let t = Float(i) / 7
            let pad = SCNNode(geometry: SCNCylinder(radius: 0.7, height: 0.03))
            pad.geometry?.firstMaterial = dirt
            pad.position = p + SCNVector3(-1.2 + t * 2.4, 0.015, 4.5 - t * 9.0)
            pad.scale = SCNVector3(1.1, 1, 1.3)
            root.addChildNode(pad)
        }
    }

    /// Soft race judge umbrella (Bob densify)
    private static func addRaceJudgeUmbrella(to root: SCNNode, at p: SCNVector3) {
        let pole = SCNNode(geometry: SCNCylinder(radius: 0.035, height: 2.2))
        pole.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.5)
        pole.position = p + SCNVector3(9.5, 1.1, 2.0)
        pole.castsShadow = true
        root.addChildNode(pole)
        let canopy = SCNNode(geometry: SCNCone(topRadius: 0.05, bottomRadius: 1.1, height: 0.35))
        canopy.geometry?.firstMaterial = Materials3D.satin(RanchPalette.terracotta, roughness: 0.65)
        canopy.position = p + SCNVector3(9.5, 2.3, 2.0)
        root.addChildNode(canopy)
        let stool = SCNNode(geometry: SCNCylinder(radius: 0.22, height: 0.45))
        stool.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        stool.position = p + SCNVector3(9.5, 0.25, 2.0)
        root.addChildNode(stool)
    }

    /// Soft orchard ladder lean (farm densify)
    private static func addOrchardLadderLean(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        let railL = SCNNode(geometry: SCNBox(width: 0.07, height: 2.4, length: 0.07, chamferRadius: 0.01))
        railL.geometry?.firstMaterial = wood
        railL.position = p + SCNVector3(2.2, 1.0, -1.0)
        railL.eulerAngles.z = -0.35
        railL.castsShadow = true
        root.addChildNode(railL)
        let railR = SCNNode(geometry: SCNBox(width: 0.07, height: 2.4, length: 0.07, chamferRadius: 0.01))
        railR.geometry?.firstMaterial = wood
        railR.position = p + SCNVector3(2.7, 1.0, -1.0)
        railR.eulerAngles.z = -0.35
        root.addChildNode(railR)
        for i in 0..<7 {
            let rung = SCNNode(geometry: SCNBox(width: 0.55, height: 0.05, length: 0.06, chamferRadius: 0.01))
            rung.geometry?.firstMaterial = wood
            let y = 0.25 + Float(i) * 0.3
            rung.position = p + SCNVector3(2.45, y, -1.0)
            rung.eulerAngles.z = -0.35
            root.addChildNode(rung)
        }
    }

    /// Soft wash brush caddy (care densify / design-42)
    private static func addWashBrushCaddy(to root: SCNNode, at p: SCNVector3) {
        let caddy = SCNNode(geometry: SCNBox(width: 0.55, height: 0.25, length: 0.4, chamferRadius: 0.03))
        caddy.geometry?.firstMaterial = Materials3D.satin(RanchPalette.terracotta, roughness: 0.7)
        caddy.position = p + SCNVector3(1.4, 0.15, 0.8)
        caddy.castsShadow = true
        root.addChildNode(caddy)
        for i in 0..<3 {
            let brush = SCNNode(geometry: SCNCylinder(radius: 0.05, height: 0.22))
            brush.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            brush.position = p + SCNVector3(1.25 + Float(i) * 0.12, 0.35, 0.8)
            root.addChildNode(brush)
            let bristle = SCNNode(geometry: SCNCylinder(radius: 0.07, height: 0.08))
            bristle.geometry?.firstMaterial = Materials3D.matte(RanchPalette.cream, roughness: 0.95)
            bristle.position = brush.position + SCNVector3(0, 0.14, 0)
            root.addChildNode(bristle)
        }
    }

    /// Soft house mudroom bench (spawn/house densify)
    private static func addHouseMudroomBench(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        let seat = SCNNode(geometry: SCNBox(width: 1.4, height: 0.1, length: 0.45, chamferRadius: 0.02))
        seat.geometry?.firstMaterial = wood
        seat.position = p + SCNVector3(1.8, 0.45, 2.2)
        seat.castsShadow = true
        root.addChildNode(seat)
        for x in [-0.55, 0.55] as [Float] {
            let leg = SCNNode(geometry: SCNBox(width: 0.08, height: 0.4, length: 0.08, chamferRadius: 0.01))
            leg.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            leg.position = p + SCNVector3(1.8 + x, 0.2, 2.2)
            root.addChildNode(leg)
        }
        let cushion = SCNNode(geometry: SCNBox(width: 1.2, height: 0.08, length: 0.38, chamferRadius: 0.03))
        cushion.geometry?.firstMaterial = Materials3D.satin(RanchPalette.sage, roughness: 0.75)
        cushion.position = p + SCNVector3(1.8, 0.54, 2.2)
        root.addChildNode(cushion)
    }

    /// Soft forest trail cairn stack (B13 path densify)
    private static func addForestTrailCairnStack(to root: SCNNode, at p: SCNVector3) {
        let stone = Materials3D.matte(RanchPalette.stone, roughness: 0.92)
        var y: Float = 0.08
        for (i, r) in [0.28, 0.22, 0.16, 0.12].enumerated() {
            let rock = SCNNode(geometry: SCNSphere(radius: CGFloat(r)))
            rock.geometry?.firstMaterial = stone
            rock.position = p + SCNVector3(-1.5 + Float(i % 2) * 0.05, y, 2.8)
            rock.scale = SCNVector3(1.2, 0.7, 1.0)
            rock.castsShadow = true
            root.addChildNode(rock)
            y += r * 0.9
        }
    }

    /// Soft Hilary jump brush box fill (show densify)
    private static func addHilaryJumpBrushBox(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let box = SCNNode(geometry: SCNBox(width: 1.6, height: 0.55, length: 0.55, chamferRadius: 0.03))
        box.geometry?.firstMaterial = wood
        box.position = p + SCNVector3(2.5, 0.3, -3.0)
        box.castsShadow = true
        root.addChildNode(box)
        for i in 0..<6 {
            let frond = SCNNode(geometry: SCNCone(topRadius: 0.02, bottomRadius: 0.08, height: 0.55))
            frond.geometry?.firstMaterial = Materials3D.foliage(RanchPalette.sageDeep)
            frond.position = p + SCNVector3(2.0 + Float(i) * 0.2, 0.75, -3.0 + Float(i % 2) * 0.1)
            frond.eulerAngles.z = Float(i % 3) * 0.1 - 0.1
            root.addChildNode(frond)
        }
    }

    /// Soft Abby dressage letter marker cone
    private static func addAbbyLetterCone(to root: SCNNode, at p: SCNVector3) {
        for (x, z) in [(-6.0, 0.0), (6.0, 0.0), (0.0, -4.5), (0.0, 4.5)] as [(Float, Float)] {
            let cone = SCNNode(geometry: SCNCone(topRadius: 0.02, bottomRadius: 0.18, height: 0.5))
            cone.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.55)
            cone.position = p + SCNVector3(x, 0.25, z)
            cone.castsShadow = true
            root.addChildNode(cone)
            let disc = SCNNode(geometry: SCNCylinder(radius: 0.12, height: 0.04))
            disc.geometry?.firstMaterial = Materials3D.satin(RanchPalette.terracotta, roughness: 0.5)
            disc.position = cone.position + SCNVector3(0, 0.28, 0)
            root.addChildNode(disc)
        }
    }

    /// Soft Olivia barrel approach pad — dry dirt (B15)
    private static func addOliviaBarrelPad(to root: SCNNode, at p: SCNVector3) {
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.98
        for i in 0..<5 {
            let pad = SCNNode(geometry: SCNCylinder(radius: CGFloat(0.9 - Float(i) * 0.05), height: 0.03))
            pad.geometry?.firstMaterial = dirt
            pad.position = p + SCNVector3(0, 0.015, 3.5 - Float(i) * 1.2)
            pad.scale = SCNVector3(1.3, 1, 1.0)
            root.addChildNode(pad)
        }
    }

    /// Soft Bob race finish bunting
    private static func addBobFinishBunting(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for x in [-3.0, 3.0] as [Float] {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.08, height: 3.0))
            post.geometry?.firstMaterial = wood
            post.position = p + SCNVector3(x, 1.5, -12.0)
            post.castsShadow = true
            root.addChildNode(post)
        }
        let wire = SCNNode(geometry: SCNCylinder(radius: 0.015, height: 6.0))
        wire.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.5)
        wire.eulerAngles.z = .pi / 2
        wire.position = p + SCNVector3(0, 2.8, -12.0)
        root.addChildNode(wire)
        for i in 0..<7 {
            let flag = SCNNode(geometry: SCNBox(width: 0.35, height: 0.45, length: 0.02, chamferRadius: 0.005))
            flag.geometry?.firstMaterial = Materials3D.satin(
                [RanchPalette.terracotta, RanchPalette.cream, RanchPalette.sage][i % 3],
                roughness: 0.7
            )
            flag.position = p + SCNVector3(-2.4 + Float(i) * 0.8, 2.5, -12.0)
            root.addChildNode(flag)
        }
    }

    /// Soft garden row markers (Frank densify / design-42 farm)
    private static func addGardenRowMarkers(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for row in 0..<3 {
            for i in 0..<4 {
                let stake = SCNNode(geometry: SCNCylinder(radius: 0.025, height: 0.55))
                stake.geometry?.firstMaterial = wood
                stake.position = p + SCNVector3(Float(i) * 1.1 - 1.6, 0.28, Float(row) * 1.2 - 1.0)
                stake.castsShadow = true
                root.addChildNode(stake)
                let tag = SCNNode(geometry: SCNBox(width: 0.12, height: 0.08, length: 0.02, chamferRadius: 0.005))
                tag.geometry?.firstMaterial = Materials3D.matte(RanchPalette.cream, roughness: 0.9)
                tag.position = stake.position + SCNVector3(0.02, 0.2, 0)
                root.addChildNode(tag)
            }
        }
    }

    /// Soft wild meadow nest box (nature densify)
    private static func addWildMeadowNestBox(to root: SCNNode, at p: SCNVector3) {
        let post = SCNNode(geometry: SCNCylinder(radius: 0.06, height: 2.0))
        post.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        post.position = p + SCNVector3(3.2, 1.0, -2.0)
        post.castsShadow = true
        root.addChildNode(post)
        let box = SCNNode(geometry: SCNBox(width: 0.35, height: 0.4, length: 0.3, chamferRadius: 0.02))
        box.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        box.position = p + SCNVector3(3.2, 1.9, -2.0)
        root.addChildNode(box)
        let hole = SCNNode(geometry: SCNSphere(radius: 0.06))
        hole.geometry?.firstMaterial = Materials3D.matte(RanchPalette.dirt, roughness: 0.95)
        hole.position = p + SCNVector3(3.2, 1.95, -1.84)
        root.addChildNode(hole)
    }

    /// Soft barn Dutch top leaf — hinged upper half (B11)
    private static func addBarnDutchTopLeaf(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        let bark = Materials3D.wood(RanchPalette.bark)
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.55)
        for x in [-1.0, 1.0] as [Float] {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.1, height: 2.2))
            post.geometry?.firstMaterial = bark
            post.position = p + SCNVector3(x, 1.1, 4.5)
            post.castsShadow = true
            root.addChildNode(post)
        }
        let leaf = SCNNode()
        let panel = SCNNode(geometry: SCNBox(width: 1.85, height: 0.95, length: 0.08, chamferRadius: 0.02))
        panel.geometry?.firstMaterial = wood
        panel.position = SCNVector3(0.95, 0.5, 0)
        leaf.addChildNode(panel)
        for hy: Float in [0.2, 0.5, 0.85] {
            let hinge = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 0.12))
            hinge.geometry?.firstMaterial = metal
            hinge.eulerAngles.z = .pi / 2
            hinge.position = SCNVector3(0.05, hy, 0)
            leaf.addChildNode(hinge)
        }
        leaf.position = p + SCNVector3(-1.0, 1.15, 4.5)
        leaf.eulerAngles.y = -0.55
        root.addChildNode(leaf)
    }

    /// Soft town path dirt seam — dry matte (B13/B15)
    private static func addTownPathDirtSeam(to root: SCNNode, at p: SCNVector3) {
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.97
        for i in 0..<9 {
            let t = Float(i) / 8
            let pad = SCNNode(geometry: SCNCylinder(radius: CGFloat(0.55 + Float(i % 2) * 0.1), height: 0.03))
            pad.geometry?.firstMaterial = dirt
            pad.position = p + SCNVector3(-4.0 + t * 8.0, 0.015, 2.2 + sin(t * 3.0) * 0.3)
            pad.scale = SCNVector3(1.3, 1, 0.85)
            root.addChildNode(pad)
        }
    }

    /// Soft Mary display basket (treat shop densify)
    private static func addMaryDisplayBasket(to root: SCNNode, at p: SCNVector3) {
        let basket = SCNNode(geometry: SCNCylinder(radius: 0.35, height: 0.28))
        basket.geometry?.firstMaterial = Materials3D.wood(RanchPalette.ochre)
        basket.position = p + SCNVector3(1.3, 0.2, -0.8)
        basket.castsShadow = true
        root.addChildNode(basket)
        for i in 0..<6 {
            let treat = SCNNode(geometry: SCNSphere(radius: 0.07))
            treat.geometry?.firstMaterial = Materials3D.satin(
                [RanchPalette.terracotta, RanchPalette.cream, RanchPalette.sage][i % 3],
                roughness: 0.65
            )
            let a = Float(i) * (.pi / 3)
            treat.position = p + SCNVector3(1.3 + cos(a) * 0.15, 0.38, -0.8 + sin(a) * 0.15)
            root.addChildNode(treat)
        }
    }

    /// Soft Gary bit board (tack densify / design-42)
    private static func addGaryBitBoard(to root: SCNNode, at p: SCNVector3) {
        let board = SCNNode(geometry: SCNBox(width: 0.9, height: 0.7, length: 0.06, chamferRadius: 0.015))
        board.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        board.position = p + SCNVector3(-1.4, 1.3, -1.0)
        board.castsShadow = true
        root.addChildNode(board)
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.3, metalness: 0.7)
        for i in 0..<4 {
            let hook = SCNNode(geometry: SCNCylinder(radius: 0.015, height: 0.1))
            hook.geometry?.firstMaterial = metal
            hook.eulerAngles.x = .pi / 2
            hook.position = p + SCNVector3(-1.65 + Float(i) * 0.18, 1.45, -0.95)
            root.addChildNode(hook)
            let bit = SCNNode(geometry: SCNTorus(ringRadius: 0.07, pipeRadius: 0.012))
            bit.geometry?.firstMaterial = metal
            bit.position = hook.position + SCNVector3(0, -0.12, 0.02)
            root.addChildNode(bit)
        }
    }

    /// Soft Mark trailer wheel chock (equipment densify)
    private static func addMarkTrailerChock(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for x in [-0.9, 0.9] as [Float] {
            let chock = SCNNode(geometry: SCNBox(width: 0.35, height: 0.22, length: 0.45, chamferRadius: 0.03))
            chock.geometry?.firstMaterial = wood
            chock.position = p + SCNVector3(x, 0.12, 2.4)
            chock.eulerAngles.z = x > 0 ? -0.4 : 0.4
            chock.castsShadow = true
            root.addChildNode(chock)
        }
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.97
        let pad = SCNNode(geometry: SCNCylinder(radius: 1.2, height: 0.03))
        pad.geometry?.firstMaterial = dirt
        pad.position = p + SCNVector3(0, 0.015, 2.4)
        pad.scale = SCNVector3(1.4, 1, 0.8)
        root.addChildNode(pad)
    }

    /// Soft jump warmup pole rack (Hilary densify)
    private static func addJumpWarmupPoleRack(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        for z in [-0.4, 0.4] as [Float] {
            let rail = SCNNode(geometry: SCNBox(width: 2.2, height: 0.08, length: 0.08, chamferRadius: 0.01))
            rail.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            rail.position = p + SCNVector3(-4.0, 0.7, z - 5.0)
            rail.castsShadow = true
            root.addChildNode(rail)
        }
        for i in 0..<5 {
            let pole = SCNNode(geometry: SCNCylinder(radius: 0.05, height: 2.0))
            pole.geometry?.firstMaterial = wood
            pole.eulerAngles.z = .pi / 2
            pole.position = p + SCNVector3(-4.0, 0.85 + Float(i) * 0.12, -5.0)
            root.addChildNode(pole)
        }
    }

    /// Soft dressage sand edge — dry grit ribbon (B15)
    private static func addDressageSandEdge(to root: SCNNode, at p: SCNVector3) {
        let grit = Materials3D.dirt()
        grit.roughness.contents = 0.98
        for i in 0..<12 {
            let a = Float(i) / 12 * .pi * 2
            let pad = SCNNode(geometry: SCNCylinder(radius: 0.4, height: 0.03))
            pad.geometry?.firstMaterial = grit
            pad.position = p + SCNVector3(cos(a) * 6.2, 0.015, sin(a) * 4.2)
            pad.scale = SCNVector3(1.2, 1, 0.8)
            root.addChildNode(pad)
        }
    }

    /// Soft beach driftwood log (coast densify)
    private static func addBeachDriftwoodLog(to root: SCNNode, at p: SCNVector3) {
        let log = SCNNode(geometry: SCNCylinder(radius: 0.22, height: 2.4))
        log.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        log.eulerAngles.z = .pi / 2
        log.eulerAngles.y = 0.35
        log.position = p + SCNVector3(3.0, 0.2, -1.5)
        log.castsShadow = true
        root.addChildNode(log)
        for i in 0..<3 {
            let knot = SCNNode(geometry: SCNSphere(radius: 0.08))
            knot.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
            knot.position = p + SCNVector3(2.3 + Float(i) * 0.5, 0.28, -1.5)
            root.addChildNode(knot)
        }
    }

    /// Soft lawn boot scraper stone (house approach / B14 soft stone)
    private static func addLawnBootScraperStone(to root: SCNNode, at p: SCNVector3) {
        let stone = Materials3D.matte(RanchPalette.stone, roughness: 0.93)
        let slab = SCNNode(geometry: SCNBox(width: 0.7, height: 0.12, length: 0.45, chamferRadius: 0.04))
        slab.geometry?.firstMaterial = stone
        slab.position = p + SCNVector3(0.8, 0.08, 1.5)
        slab.castsShadow = true
        root.addChildNode(slab)
        let blade = SCNNode(geometry: SCNBox(width: 0.5, height: 0.08, length: 0.04, chamferRadius: 0.005))
        blade.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.6)
        blade.position = p + SCNVector3(0.8, 0.18, 1.5)
        root.addChildNode(blade)
    }

    /// Soft cave mouth torch (B111 approach densify)
    private static func addCaveMouthTorch(to root: SCNNode, at p: SCNVector3) {
        let post = SCNNode(geometry: SCNCylinder(radius: 0.06, height: 1.6))
        post.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        post.position = p + SCNVector3(4.5, 0.8, -3.2)
        post.castsShadow = true
        root.addChildNode(post)
        let bowl = SCNNode(geometry: SCNCone(topRadius: 0.12, bottomRadius: 0.05, height: 0.2))
        bowl.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.5, metalness: 0.4)
        bowl.position = p + SCNVector3(4.5, 1.7, -3.2)
        root.addChildNode(bowl)
        let flame = SCNNode(geometry: SCNCone(topRadius: 0.02, bottomRadius: 0.08, height: 0.25))
        flame.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.4)
        flame.position = p + SCNVector3(4.5, 1.9, -3.2)
        root.addChildNode(flame)
        let light = SCNNode()
        light.light = SCNLight()
        light.light?.type = .omni
        light.light?.color = UIColor(red: 1.0, green: 0.7, blue: 0.35, alpha: 1)
        light.light?.intensity = 220
        light.light?.attenuationStartDistance = 0.4
        light.light?.attenuationEndDistance = 6
        light.position = flame.position
        root.addChildNode(light)
    }

    /// Soft pasture shade post with canopy (turnout densify / design-42)
    private static func addPastureShadePost(to root: SCNNode, at p: SCNVector3) {
        let post = SCNNode(geometry: SCNCylinder(radius: 0.12, height: 3.2))
        post.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        post.position = p + SCNVector3(3.5, 1.6, -2.0)
        post.castsShadow = true
        root.addChildNode(post)
        let beam = SCNNode(geometry: SCNBox(width: 3.0, height: 0.12, length: 0.12, chamferRadius: 0.02))
        beam.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        beam.position = p + SCNVector3(3.5, 3.15, -2.0)
        root.addChildNode(beam)
        for i in 0..<5 {
            let slat = SCNNode(geometry: SCNBox(width: 0.12, height: 0.05, length: 2.2, chamferRadius: 0.01))
            slat.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            slat.position = p + SCNVector3(2.3 + Float(i) * 0.6, 3.05, -2.0)
            root.addChildNode(slat)
        }
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.97
        let pad = SCNNode(geometry: SCNCylinder(radius: 1.8, height: 0.03))
        pad.geometry?.firstMaterial = dirt
        pad.position = p + SCNVector3(3.5, 0.015, -2.0)
        root.addChildNode(pad)
    }

    /// Soft Olivia barrel timing stand
    private static func addOliviaTimingStand(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let deck = SCNNode(geometry: SCNBox(width: 1.2, height: 0.12, length: 0.9, chamferRadius: 0.02))
        deck.geometry?.firstMaterial = wood
        deck.position = p + SCNVector3(5.0, 1.1, 0)
        deck.castsShadow = true
        root.addChildNode(deck)
        for x in [-0.45, 0.45] as [Float] {
            for z in [-0.3, 0.3] as [Float] {
                let leg = SCNNode(geometry: SCNCylinder(radius: 0.05, height: 1.05))
                leg.geometry?.firstMaterial = wood
                leg.position = p + SCNVector3(5.0 + x, 0.55, z)
                root.addChildNode(leg)
            }
        }
        let clock = SCNNode(geometry: SCNCylinder(radius: 0.22, height: 0.08))
        clock.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.5)
        clock.eulerAngles.x = .pi / 2
        clock.position = p + SCNVector3(5.0, 1.35, 0)
        root.addChildNode(clock)
    }

    /// Soft Abby dressage judge chair
    private static func addAbbyJudgeChair(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        let seat = SCNNode(geometry: SCNBox(width: 0.55, height: 0.08, length: 0.5, chamferRadius: 0.02))
        seat.geometry?.firstMaterial = wood
        seat.position = p + SCNVector3(0, 0.5, 6.5)
        seat.castsShadow = true
        root.addChildNode(seat)
        let back = SCNNode(geometry: SCNBox(width: 0.55, height: 0.6, length: 0.08, chamferRadius: 0.02))
        back.geometry?.firstMaterial = wood
        back.position = p + SCNVector3(0, 0.85, 6.72)
        root.addChildNode(back)
        for x in [-0.2, 0.2] as [Float] {
            let leg = SCNNode(geometry: SCNCylinder(radius: 0.035, height: 0.48))
            leg.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            leg.position = p + SCNVector3(x, 0.24, 6.5)
            root.addChildNode(leg)
        }
        let pad = SCNNode(geometry: SCNBox(width: 0.5, height: 0.05, length: 0.45, chamferRadius: 0.02))
        pad.geometry?.firstMaterial = Materials3D.satin(RanchPalette.sage, roughness: 0.75)
        pad.position = p + SCNVector3(0, 0.56, 6.5)
        root.addChildNode(pad)
    }

    /// Soft Hilary jump number pegs
    private static func addHilaryNumberPegs(to root: SCNNode, at p: SCNVector3) {
        for i in 0..<4 {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.05, height: 1.0))
            post.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            post.position = p + SCNVector3(Float(i) * 3.5 - 5.0, 0.5, -1.5)
            post.castsShadow = true
            root.addChildNode(post)
            let plate = SCNNode(geometry: SCNBox(width: 0.3, height: 0.35, length: 0.05, chamferRadius: 0.01))
            plate.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.55)
            plate.position = post.position + SCNVector3(0, 0.35, 0.05)
            root.addChildNode(plate)
        }
    }

    /// Soft Bob race rail corner flags
    private static func addBobRailFlag(to root: SCNNode, at p: SCNVector3) {
        for (x, z) in [(-10.0, 0.0), (10.0, 0.0), (0.0, -18.0)] as [(Float, Float)] {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.05, height: 1.8))
            post.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            post.position = p + SCNVector3(x, 0.9, z)
            post.castsShadow = true
            root.addChildNode(post)
            let flag = SCNNode(geometry: SCNBox(width: 0.45, height: 0.3, length: 0.02, chamferRadius: 0.005))
            flag.geometry?.firstMaterial = Materials3D.satin(RanchPalette.terracotta, roughness: 0.65)
            flag.position = post.position + SCNVector3(0.25, 0.6, 0)
            root.addChildNode(flag)
        }
    }

    /// Soft orchard wheelbarrow (farm densify)
    private static func addOrchardWheelbarrow(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.55)
        let tub = SCNNode(geometry: SCNBox(width: 0.9, height: 0.35, length: 0.55, chamferRadius: 0.04))
        tub.geometry?.firstMaterial = wood
        tub.position = p + SCNVector3(-2.0, 0.35, 1.5)
        tub.eulerAngles.x = -0.15
        tub.castsShadow = true
        root.addChildNode(tub)
        let wheel = SCNNode(geometry: SCNTorus(ringRadius: 0.22, pipeRadius: 0.04))
        wheel.geometry?.firstMaterial = metal
        wheel.position = p + SCNVector3(-2.55, 0.25, 1.5)
        wheel.eulerAngles.y = .pi / 2
        root.addChildNode(wheel)
        let handle = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 0.9))
        handle.geometry?.firstMaterial = wood
        handle.eulerAngles.z = .pi / 2
        handle.position = p + SCNVector3(-1.4, 0.55, 1.5)
        root.addChildNode(handle)
    }

    /// Soft Rosa lead rope hooks (horse sales densify)
    private static func addRosaLeadRopeHooks(to root: SCNNode, at p: SCNVector3) {
        let board = SCNNode(geometry: SCNBox(width: 1.0, height: 0.25, length: 0.08, chamferRadius: 0.015))
        board.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        board.position = p + SCNVector3(-1.8, 1.4, 1.2)
        board.castsShadow = true
        root.addChildNode(board)
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.6)
        for i in 0..<4 {
            let hook = SCNNode(geometry: SCNTorus(ringRadius: 0.05, pipeRadius: 0.012))
            hook.geometry?.firstMaterial = metal
            hook.position = p + SCNVector3(-2.15 + Float(i) * 0.22, 1.35, 1.28)
            root.addChildNode(hook)
            let coil = SCNNode(geometry: SCNTorus(ringRadius: 0.1, pipeRadius: 0.025))
            coil.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.8)
            coil.position = hook.position + SCNVector3(0, -0.18, 0.02)
            root.addChildNode(coil)
        }
    }

    /// Soft Frank potting bench (garden densify / design-42)
    private static func addFrankPottingBench(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        let top = SCNNode(geometry: SCNBox(width: 1.6, height: 0.1, length: 0.7, chamferRadius: 0.02))
        top.geometry?.firstMaterial = wood
        top.position = p + SCNVector3(-1.5, 0.9, -1.2)
        top.castsShadow = true
        root.addChildNode(top)
        for x in [-0.65, 0.65] as [Float] {
            let leg = SCNNode(geometry: SCNBox(width: 0.08, height: 0.85, length: 0.08, chamferRadius: 0.01))
            leg.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            leg.position = p + SCNVector3(-1.5 + x, 0.45, -1.2)
            root.addChildNode(leg)
        }
        for i in 0..<3 {
            let pot = SCNNode(geometry: SCNCylinder(radius: 0.12, height: 0.2))
            pot.geometry?.firstMaterial = Materials3D.satin(RanchPalette.terracotta, roughness: 0.75)
            pot.position = p + SCNVector3(-2.0 + Float(i) * 0.35, 1.1, -1.2)
            root.addChildNode(pot)
        }
    }

    /// Soft Juan foaling straw bales (breeding densify / design-42)
    private static func addJuanFoalingStraw(to root: SCNNode, at p: SCNVector3) {
        let hay = Materials3D.hay()
        for i in 0..<3 {
            let bale = SCNNode(geometry: SCNBox(width: 0.9, height: 0.45, length: 0.55, chamferRadius: 0.05))
            bale.geometry?.firstMaterial = hay
            bale.position = p + SCNVector3(1.5 + Float(i % 2) * 0.3, 0.25 + Float(i / 2) * 0.45, -1.5 - Float(i) * 0.15)
            bale.eulerAngles.y = Float(i) * 0.2
            bale.castsShadow = true
            root.addChildNode(bale)
        }
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.97
        let pad = SCNNode(geometry: SCNCylinder(radius: 1.4, height: 0.03))
        pad.geometry?.firstMaterial = dirt
        pad.position = p + SCNVector3(1.7, 0.015, -1.6)
        root.addChildNode(pad)
    }

    /// Soft well bucket on hook (ranch densify)
    private static func addWellBucketOnHook(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.55)
        let arm = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 0.9))
        arm.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        arm.eulerAngles.z = .pi / 2
        arm.position = p + SCNVector3(0.8, 1.4, 0)
        arm.castsShadow = true
        root.addChildNode(arm)
        let hook = SCNNode(geometry: SCNTorus(ringRadius: 0.06, pipeRadius: 0.015))
        hook.geometry?.firstMaterial = metal
        hook.position = p + SCNVector3(1.2, 1.25, 0)
        root.addChildNode(hook)
        let bucket = SCNNode(geometry: SCNCylinder(radius: 0.18, height: 0.28))
        bucket.geometry?.firstMaterial = metal
        bucket.position = p + SCNVector3(1.2, 0.95, 0)
        root.addChildNode(bucket)
        let bail = SCNNode(geometry: SCNTorus(ringRadius: 0.16, pipeRadius: 0.012))
        bail.geometry?.firstMaterial = metal
        bail.eulerAngles.x = .pi / 2
        bail.position = p + SCNVector3(1.2, 1.12, 0)
        root.addChildNode(bail)
    }

    /// Soft house porch rail (spawn densify)
    private static func addHousePorchRail(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        let bark = Materials3D.wood(RanchPalette.bark)
        for x in [-1.4, 1.4] as [Float] {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.07, height: 0.95))
            post.geometry?.firstMaterial = bark
            post.position = p + SCNVector3(x, 0.5, 3.2)
            post.castsShadow = true
            root.addChildNode(post)
        }
        for y: Float in [0.4, 0.85] {
            let rail = SCNNode(geometry: SCNBox(width: 2.9, height: 0.07, length: 0.07, chamferRadius: 0.01))
            rail.geometry?.firstMaterial = wood
            rail.position = p + SCNVector3(0, y, 3.2)
            root.addChildNode(rail)
        }
    }

    /// Soft barn grooming tote (care densify / design-42)
    private static func addBarnGroomingTote(to root: SCNNode, at p: SCNVector3) {
        let tote = SCNNode(geometry: SCNBox(width: 0.55, height: 0.3, length: 0.4, chamferRadius: 0.03))
        tote.geometry?.firstMaterial = Materials3D.satin(RanchPalette.sage, roughness: 0.7)
        tote.position = p + SCNVector3(-2.2, 0.2, 2.0)
        tote.castsShadow = true
        root.addChildNode(tote)
        for i in 0..<3 {
            let tool = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 0.28))
            tool.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            tool.position = p + SCNVector3(-2.35 + Float(i) * 0.12, 0.4, 2.0)
            root.addChildNode(tool)
        }
        let curry = SCNNode(geometry: SCNSphere(radius: 0.09))
        curry.geometry?.firstMaterial = Materials3D.satin(RanchPalette.terracotta, roughness: 0.6)
        curry.position = p + SCNVector3(-2.05, 0.38, 2.05)
        root.addChildNode(curry)
    }

    /// Soft race paddock dirt apron — dry matte (B15 / B11 approach)
    private static func addRacePaddockDirt(to root: SCNNode, at p: SCNVector3) {
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.98
        for i in 0..<6 {
            let pad = SCNNode(geometry: SCNCylinder(radius: CGFloat(0.8 + Float(i % 2) * 0.15), height: 0.03))
            pad.geometry?.firstMaterial = dirt
            pad.position = p + SCNVector3(-8.5 + Float(i) * 0.7, 0.015, Float(i % 3) * 0.4 - 0.4)
            pad.scale = SCNVector3(1.2, 1, 1.0)
            root.addChildNode(pad)
        }
    }

    /// Soft beach tide marker posts
    private static func addBeachTidePost(to root: SCNNode, at p: SCNVector3) {
        for i in 0..<4 {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.07, height: 1.1 + Float(i % 2) * 0.2))
            post.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            post.position = p + SCNVector3(-3.0 + Float(i) * 1.4, 0.55, 3.5)
            post.eulerAngles.z = Float(i % 2) * 0.08 - 0.04
            post.castsShadow = true
            root.addChildNode(post)
            let rope = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 1.3))
            rope.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.85)
            rope.eulerAngles.z = .pi / 2
            if i < 3 {
                rope.position = p + SCNVector3(-2.3 + Float(i) * 1.4, 0.7, 3.5)
                root.addChildNode(rope)
            }
        }
    }

    /// Soft town plaza bench pair (design-42 town)
    private static func addTownBenchPair(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        for side in [-1.0, 1.0] as [Float] {
            let seat = SCNNode(geometry: SCNBox(width: 1.5, height: 0.1, length: 0.45, chamferRadius: 0.02))
            seat.geometry?.firstMaterial = wood
            seat.position = p + SCNVector3(side * 4.0, 0.45, -2.5)
            seat.castsShadow = true
            root.addChildNode(seat)
            let back = SCNNode(geometry: SCNBox(width: 1.5, height: 0.5, length: 0.08, chamferRadius: 0.02))
            back.geometry?.firstMaterial = wood
            back.position = p + SCNVector3(side * 4.0, 0.75, -2.7)
            root.addChildNode(back)
            for x in [-0.55, 0.55] as [Float] {
                let leg = SCNNode(geometry: SCNBox(width: 0.08, height: 0.4, length: 0.08, chamferRadius: 0.01))
                leg.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
                leg.position = p + SCNVector3(side * 4.0 + x, 0.2, -2.5)
                root.addChildNode(leg)
            }
        }
    }

    /// Soft meadow path fence stile (B13 trail densify)
    private static func addMeadowPathFenceStile(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for x in [-0.7, 0.7] as [Float] {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.09, height: 1.5))
            post.geometry?.firstMaterial = wood
            post.position = p + SCNVector3(x - 3.0, 0.75, 0.5)
            post.castsShadow = true
            root.addChildNode(post)
        }
        let stepYs: [Float] = [0.35, 0.7, 1.05]
        for i in 0..<stepYs.count {
            let y = stepYs[i]
            let step = SCNNode(geometry: SCNBox(width: CGFloat(1.5 - Float(i) * 0.15), height: 0.08, length: 0.35, chamferRadius: 0.015))
            step.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
            step.position = p + SCNVector3(-3.0, y, 0.5 + Float(i) * 0.15)
            root.addChildNode(step)
        }
    }

    /// Soft Olivia barrel cone caddy
    private static func addBarrelConeCaddy(to root: SCNNode, at p: SCNVector3) {
        let caddy = SCNNode(geometry: SCNBox(width: 0.7, height: 0.35, length: 0.5, chamferRadius: 0.03))
        caddy.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        caddy.position = p + SCNVector3(-4.5, 0.2, 4.0)
        caddy.castsShadow = true
        root.addChildNode(caddy)
        for i in 0..<4 {
            let cone = SCNNode(geometry: SCNCone(topRadius: 0.02, bottomRadius: 0.12, height: 0.35))
            cone.geometry?.firstMaterial = Materials3D.satin(RanchPalette.terracotta, roughness: 0.55)
            cone.position = p + SCNVector3(-4.75 + Float(i) * 0.15, 0.5, 4.0)
            root.addChildNode(cone)
        }
    }

    /// Soft Hilary jump landing dirt — dry matte (B15)
    private static func addJumpLandingDirt(to root: SCNNode, at p: SCNVector3) {
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.98
        for i in 0..<5 {
            let pad = SCNNode(geometry: SCNCylinder(radius: CGFloat(1.0 - Float(i) * 0.08), height: 0.03))
            pad.geometry?.firstMaterial = dirt
            pad.position = p + SCNVector3(0, 0.015, -2.0 - Float(i) * 1.1)
            pad.scale = SCNVector3(1.4, 1, 1.0)
            root.addChildNode(pad)
        }
    }

    /// Soft Gary saddle pad stack (tack densify)
    private static func addGarySaddlePadStack(to root: SCNNode, at p: SCNVector3) {
        for i in 0..<4 {
            let pad = SCNNode(geometry: SCNBox(width: 0.7, height: 0.08, length: 0.55, chamferRadius: 0.03))
            pad.geometry?.firstMaterial = Materials3D.satin(
                [RanchPalette.sage, RanchPalette.cream, RanchPalette.ochre, RanchPalette.terracotta][i],
                roughness: 0.75
            )
            pad.position = p + SCNVector3(1.2, 0.2 + Float(i) * 0.1, 1.5)
            pad.eulerAngles.y = Float(i) * 0.05
            pad.castsShadow = true
            root.addChildNode(pad)
        }
    }

    /// Soft pasture water trough rim + dry pad (turnout / B15)
    private static func addPastureWaterTroughRim(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.45, metalness: 0.5)
        let trough = SCNNode(geometry: SCNBox(width: 1.8, height: 0.45, length: 0.7, chamferRadius: 0.05))
        trough.geometry?.firstMaterial = metal
        trough.position = p + SCNVector3(-3.0, 0.3, -3.5)
        trough.castsShadow = true
        root.addChildNode(trough)
        let water = SCNNode(geometry: SCNBox(width: 1.6, height: 0.05, length: 0.5, chamferRadius: 0.02))
        water.geometry?.firstMaterial = Materials3D.water()
        water.position = p + SCNVector3(-3.0, 0.48, -3.5)
        root.addChildNode(water)
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.97
        let pad = SCNNode(geometry: SCNCylinder(radius: 1.5, height: 0.03))
        pad.geometry?.firstMaterial = dirt
        pad.position = p + SCNVector3(-3.0, 0.015, -3.5)
        pad.scale = SCNVector3(1.3, 1, 0.9)
        root.addChildNode(pad)
    }

    /// Soft forest mushroom ring (trail densify / B13)
    private static func addForestMushroomRing(to root: SCNNode, at p: SCNVector3) {
        for i in 0..<8 {
            let a = Float(i) / 8 * .pi * 2
            let stem = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 0.18))
            stem.geometry?.firstMaterial = Materials3D.matte(RanchPalette.cream, roughness: 0.9)
            stem.position = p + SCNVector3(cos(a) * 1.2 - 2.0, 0.1, sin(a) * 1.2 + 1.5)
            root.addChildNode(stem)
            let cap = SCNNode(geometry: SCNSphere(radius: 0.1))
            cap.geometry?.firstMaterial = Materials3D.satin(RanchPalette.terracotta, roughness: 0.7)
            cap.position = stem.position + SCNVector3(0, 0.12, 0)
            cap.scale = SCNVector3(1.3, 0.6, 1.3)
            cap.castsShadow = true
            root.addChildNode(cap)
        }
    }

    /// Soft Mary kelp jar (mer treat densify / B109)
    private static func addMaryKelpJar(to root: SCNNode, at p: SCNVector3) {
        let jar = SCNNode(geometry: SCNCylinder(radius: 0.14, height: 0.35))
        jar.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.35)
        jar.position = p + SCNVector3(-0.9, 1.0, 0.6)
        jar.castsShadow = true
        root.addChildNode(jar)
        for i in 0..<4 {
            let kelp = SCNNode(geometry: SCNCylinder(radius: 0.025, height: 0.22))
            kelp.geometry?.firstMaterial = Materials3D.satin(RanchPalette.sageDeep, roughness: 0.85)
            kelp.position = p + SCNVector3(-0.95 + Float(i) * 0.04, 1.05, 0.6)
            kelp.eulerAngles.z = Float(i) * 0.1 - 0.15
            root.addChildNode(kelp)
        }
        let lid = SCNNode(geometry: SCNCylinder(radius: 0.15, height: 0.04))
        lid.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        lid.position = p + SCNVector3(-0.9, 1.2, 0.6)
        root.addChildNode(lid)
    }

    /// Soft Mark scuba fin rack (B108 equipment densify)
    private static func addMarkScubaFinRack(to root: SCNNode, at p: SCNVector3) {
        let rack = SCNNode(geometry: SCNBox(width: 1.2, height: 1.1, length: 0.12, chamferRadius: 0.02))
        rack.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        rack.position = p + SCNVector3(-2.0, 0.7, -1.5)
        rack.castsShadow = true
        root.addChildNode(rack)
        for i in 0..<3 {
            let fin = SCNNode(geometry: SCNBox(width: 0.25, height: 0.55, length: 0.06, chamferRadius: 0.02))
            fin.geometry?.firstMaterial = Materials3D.satin(RanchPalette.skyHorizon, roughness: 0.5)
            fin.position = p + SCNVector3(-2.35 + Float(i) * 0.3, 0.75, -1.4)
            root.addChildNode(fin)
        }
    }

    /// Soft wash drain grate on dry dirt (care / B15)
    private static func addWashDrainGrate(to root: SCNNode, at p: SCNVector3) {
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.97
        let pad = SCNNode(geometry: SCNCylinder(radius: 0.9, height: 0.03))
        pad.geometry?.firstMaterial = dirt
        pad.position = p + SCNVector3(-1.2, 0.015, -0.8)
        root.addChildNode(pad)
        let grate = SCNNode(geometry: SCNBox(width: 0.55, height: 0.04, length: 0.55, chamferRadius: 0.01))
        grate.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.6)
        grate.position = p + SCNVector3(-1.2, 0.04, -0.8)
        root.addChildNode(grate)
        for i in 0..<4 {
            let slot = SCNNode(geometry: SCNBox(width: 0.45, height: 0.02, length: 0.04, chamferRadius: 0.005))
            slot.geometry?.firstMaterial = Materials3D.matte(RanchPalette.dirt, roughness: 0.95)
            slot.position = p + SCNVector3(-1.2, 0.055, -0.95 + Float(i) * 0.1)
            root.addChildNode(slot)
        }
    }

    /// Soft garden cold frame lid (Frank densify)
    private static func addGardenColdFrameLid(to root: SCNNode, at p: SCNVector3) {
        let frame = SCNNode(geometry: SCNBox(width: 1.4, height: 0.35, length: 0.9, chamferRadius: 0.02))
        frame.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        frame.position = p + SCNVector3(2.0, 0.2, 1.5)
        frame.castsShadow = true
        root.addChildNode(frame)
        let lid = SCNNode(geometry: SCNBox(width: 1.35, height: 0.04, length: 0.85, chamferRadius: 0.01))
        lid.geometry?.firstMaterial = Materials3D.satin(RanchPalette.skyHorizon, roughness: 0.3)
        lid.position = p + SCNVector3(2.0, 0.45, 1.5)
        lid.eulerAngles.x = -0.35
        root.addChildNode(lid)
    }

    /// Soft lawn stepping stone ring — non-blocky (B14)
    private static func addLawnSteppingRing(to root: SCNNode, at p: SCNVector3) {
        let stone = Materials3D.matte(RanchPalette.stone, roughness: 0.93)
        for i in 0..<7 {
            let a = Float(i) / 7 * .pi * 2
            let rock = SCNNode(geometry: SCNCylinder(radius: CGFloat(0.28 + Float(i % 2) * 0.06), height: 0.08))
            rock.geometry?.firstMaterial = stone
            rock.position = p + SCNVector3(cos(a) * 1.6, 0.04, sin(a) * 1.6)
            rock.scale = SCNVector3(1.2, 1, 0.9)
            rock.castsShadow = true
            root.addChildNode(rock)
        }
    }

    /// Soft stall Dutch bottom leaf — hinged (B11)
    private static func addStallDutchBottomLeaf(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        let bark = Materials3D.wood(RanchPalette.bark)
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.55)
        for x in [-0.9, 0.9] as [Float] {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.09, height: 1.3))
            post.geometry?.firstMaterial = bark
            post.position = p + SCNVector3(x + 3.5, 0.65, -2.5)
            post.castsShadow = true
            root.addChildNode(post)
        }
        let leaf = SCNNode()
        let panel = SCNNode(geometry: SCNBox(width: 1.7, height: 0.75, length: 0.08, chamferRadius: 0.02))
        panel.geometry?.firstMaterial = wood
        panel.position = SCNVector3(0.85, 0.4, 0)
        leaf.addChildNode(panel)
        for hy: Float in [0.15, 0.4, 0.7] {
            let hinge = SCNNode(geometry: SCNCylinder(radius: 0.025, height: 0.1))
            hinge.geometry?.firstMaterial = metal
            hinge.eulerAngles.z = .pi / 2
            hinge.position = SCNVector3(0.04, hy, 0)
            leaf.addChildNode(hinge)
        }
        leaf.position = p + SCNVector3(2.6, 0, -2.5)
        leaf.eulerAngles.y = 0.6
        root.addChildNode(leaf)
    }

    /// Soft orchard fruit crate stack
    private static func addOrchardFruitCrate(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        for i in 0..<3 {
            let crate = SCNNode(geometry: SCNBox(width: 0.55, height: 0.35, length: 0.45, chamferRadius: 0.02))
            crate.geometry?.firstMaterial = wood
            crate.position = p + SCNVector3(-1.5, 0.2 + Float(i) * 0.38, -2.0)
            crate.eulerAngles.y = Float(i) * 0.1
            crate.castsShadow = true
            root.addChildNode(crate)
            let fruit = SCNNode(geometry: SCNSphere(radius: 0.08))
            fruit.geometry?.firstMaterial = Materials3D.satin(RanchPalette.terracotta, roughness: 0.6)
            fruit.position = crate.position + SCNVector3(0, 0.22, 0)
            root.addChildNode(fruit)
        }
    }

    /// Soft Bob starting gate hinged leaf (B11 / race densify)
    private static func addBobStartingGateLeaf(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        let bark = Materials3D.wood(RanchPalette.bark)
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.55)
        for x in [-1.2, 1.2] as [Float] {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.1, height: 1.8))
            post.geometry?.firstMaterial = bark
            post.position = p + SCNVector3(x, 0.9, 14.0)
            post.castsShadow = true
            root.addChildNode(post)
        }
        let leaf = SCNNode()
        let panel = SCNNode(geometry: SCNBox(width: 2.2, height: 1.1, length: 0.09, chamferRadius: 0.02))
        panel.geometry?.firstMaterial = wood
        panel.position = SCNVector3(1.1, 0.55, 0)
        leaf.addChildNode(panel)
        for hy: Float in [0.2, 0.55, 0.95] {
            let hinge = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 0.12))
            hinge.geometry?.firstMaterial = metal
            hinge.eulerAngles.z = .pi / 2
            hinge.position = SCNVector3(0.05, hy, 0)
            leaf.addChildNode(hinge)
        }
        leaf.position = p + SCNVector3(-1.2, 0, 14.0)
        leaf.eulerAngles.y = -0.7
        root.addChildNode(leaf)
    }

    /// Soft Abby dressage grit pads — dry (B15)
    private static func addAbbyArenaGritPads(to root: SCNNode, at p: SCNVector3) {
        let grit = Materials3D.dirt()
        grit.roughness.contents = 0.98
        for i in 0..<8 {
            let t = Float(i) / 7
            let pad = SCNNode(geometry: SCNCylinder(radius: 0.55, height: 0.03))
            pad.geometry?.firstMaterial = grit
            pad.position = p + SCNVector3(-5.0 + t * 10.0, 0.015, -3.8)
            pad.scale = SCNVector3(1.3, 1, 0.85)
            root.addChildNode(pad)
        }
    }

    /// Soft Olivia cloverleaf dirt lobes (B15)
    private static func addOliviaCloverleafDirt(to root: SCNNode, at p: SCNVector3) {
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.98
        for (x, z) in [(-3.5, 2.0), (3.5, 2.0), (0.0, -3.5)] as [(Float, Float)] {
            let pad = SCNNode(geometry: SCNCylinder(radius: 1.4, height: 0.03))
            pad.geometry?.firstMaterial = dirt
            pad.position = p + SCNVector3(x, 0.015, z)
            pad.scale = SCNVector3(1.2, 1, 1.0)
            root.addChildNode(pad)
        }
    }

    /// Soft Hilary jump wing standards
    private static func addHilaryWingStandards(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for side in [-1.0, 1.0] as [Float] {
            let upright = SCNNode(geometry: SCNBox(width: 0.12, height: 1.6, length: 0.12, chamferRadius: 0.015))
            upright.geometry?.firstMaterial = wood
            upright.position = p + SCNVector3(side * 2.2, 0.8, 1.0)
            upright.castsShadow = true
            root.addChildNode(upright)
            let wing = SCNNode(geometry: SCNBox(width: 0.7, height: 0.9, length: 0.08, chamferRadius: 0.02))
            wing.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
            wing.position = p + SCNVector3(side * 2.6, 0.7, 1.0)
            root.addChildNode(wing)
            for y: Float in [0.4, 0.8, 1.2] {
                let cup = SCNNode(geometry: SCNBox(width: 0.15, height: 0.06, length: 0.1, chamferRadius: 0.01))
                cup.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.5)
                cup.position = p + SCNVector3(side * 2.05, y, 1.0)
                root.addChildNode(cup)
            }
        }
        let rail = SCNNode(geometry: SCNCylinder(radius: 0.05, height: 4.0))
        rail.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        rail.eulerAngles.z = .pi / 2
        rail.position = p + SCNVector3(0, 0.8, 1.0)
        root.addChildNode(rail)
    }

    /// Soft Rosa halter rail (horse sales densify)
    private static func addRosaHaltersRail(to root: SCNNode, at p: SCNVector3) {
        let rail = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 1.6))
        rail.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        rail.eulerAngles.z = .pi / 2
        rail.position = p + SCNVector3(0, 1.5, 2.0)
        rail.castsShadow = true
        root.addChildNode(rail)
        for x in [-0.7, 0.7] as [Float] {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.06, height: 1.7))
            post.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            post.position = p + SCNVector3(x, 0.85, 2.0)
            root.addChildNode(post)
        }
        for i in 0..<4 {
            let loop = SCNNode(geometry: SCNTorus(ringRadius: 0.06, pipeRadius: 0.015))
            loop.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.6)
            loop.position = p + SCNVector3(-0.5 + Float(i) * 0.35, 1.45, 2.08)
            root.addChildNode(loop)
            let strap = SCNNode(geometry: SCNTorus(ringRadius: 0.12, pipeRadius: 0.02))
            strap.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.8)
            strap.position = loop.position + SCNVector3(0, -0.15, 0.02)
            root.addChildNode(strap)
        }
    }

    /// Soft Juan teasing rail (breeding densify)
    private static func addJuanTeasingRail(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for x in [-2.0, 2.0] as [Float] {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.1, height: 1.5))
            post.geometry?.firstMaterial = wood
            post.position = p + SCNVector3(x, 0.75, 2.5)
            post.castsShadow = true
            root.addChildNode(post)
        }
        for y: Float in [0.5, 1.0] {
            let rail = SCNNode(geometry: SCNBox(width: 4.1, height: 0.1, length: 0.1, chamferRadius: 0.02))
            rail.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
            rail.position = p + SCNVector3(0, y, 2.5)
            root.addChildNode(rail)
        }
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.97
        let pad = SCNNode(geometry: SCNCylinder(radius: 2.2, height: 0.03))
        pad.geometry?.firstMaterial = dirt
        pad.position = p + SCNVector3(0, 0.015, 2.5)
        pad.scale = SCNVector3(1.3, 1, 0.7)
        root.addChildNode(pad)
    }

    /// Soft beach dune grass clumps (non-rect / B14)
    private static func addBeachDuneGrassClump(to root: SCNNode, at p: SCNVector3) {
        for i in 0..<6 {
            let base = SCNNode(geometry: SCNSphere(radius: 0.2))
            base.geometry?.firstMaterial = Materials3D.matte(RanchPalette.sand, roughness: 0.96)
            base.position = p + SCNVector3(1.5 + Float(i) * 0.7, 0.08, 2.0 + Float(i % 2) * 0.4)
            base.scale = SCNVector3(1.4, 0.5, 1.2)
            root.addChildNode(base)
            for j in 0..<5 {
                let blade = SCNNode(geometry: SCNCone(topRadius: 0.005, bottomRadius: 0.03, height: 0.45))
                blade.geometry?.firstMaterial = Materials3D.foliage(RanchPalette.sage)
                blade.position = base.position + SCNVector3(Float(j) * 0.06 - 0.12, 0.25, 0)
                blade.eulerAngles.z = Float(j) * 0.12 - 0.24
                root.addChildNode(blade)
            }
        }
    }

    /// Soft town lamp post base (plaza densify)
    private static func addTownLampPostBase(to root: SCNNode, at p: SCNVector3) {
        for (x, z) in [(-5.0, -5.0), (5.0, -5.0), (-5.0, 5.0), (5.0, 5.0)] as [(Float, Float)] {
            let base = SCNNode(geometry: SCNCylinder(radius: 0.25, height: 0.2))
            base.geometry?.firstMaterial = Materials3D.matte(RanchPalette.stone, roughness: 0.9)
            base.position = p + SCNVector3(x, 0.1, z)
            base.castsShadow = true
            root.addChildNode(base)
            let post = SCNNode(geometry: SCNCylinder(radius: 0.07, height: 3.2))
            post.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.5)
            post.position = p + SCNVector3(x, 1.7, z)
            root.addChildNode(post)
            let lamp = SCNNode(geometry: SCNSphere(radius: 0.18))
            lamp.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.35)
            lamp.position = p + SCNVector3(x, 3.4, z)
            root.addChildNode(lamp)
        }
    }

    /// Soft Mary counter scale (treat shop densify)
    private static func addMaryCounterScale(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.6)
        let base = SCNNode(geometry: SCNCylinder(radius: 0.18, height: 0.08))
        base.geometry?.firstMaterial = metal
        base.position = p + SCNVector3(0.8, 1.05, 0.3)
        base.castsShadow = true
        root.addChildNode(base)
        let column = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 0.25))
        column.geometry?.firstMaterial = metal
        column.position = p + SCNVector3(0.8, 1.2, 0.3)
        root.addChildNode(column)
        let pan = SCNNode(geometry: SCNCylinder(radius: 0.16, height: 0.03))
        pan.geometry?.firstMaterial = metal
        pan.position = p + SCNVector3(0.8, 1.35, 0.3)
        root.addChildNode(pan)
    }

    /// Soft Gary bridle tree (tack densify)
    private static func addGaryBridleTree(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let post = SCNNode(geometry: SCNCylinder(radius: 0.07, height: 1.6))
        post.geometry?.firstMaterial = wood
        post.position = p + SCNVector3(2.2, 0.8, 0.5)
        post.castsShadow = true
        root.addChildNode(post)
        for y: Float in [1.2, 1.45] {
            let arm = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 0.5))
            arm.geometry?.firstMaterial = wood
            arm.eulerAngles.z = .pi / 2
            arm.position = p + SCNVector3(2.2, y, 0.5)
            root.addChildNode(arm)
            let loop = SCNNode(geometry: SCNTorus(ringRadius: 0.1, pipeRadius: 0.02))
            loop.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.75)
            loop.position = p + SCNVector3(2.45, y - 0.15, 0.5)
            root.addChildNode(loop)
        }
    }

    /// Soft Mark jump cup storage bin (equipment densify)
    private static func addMarkJumpCupBin(to root: SCNNode, at p: SCNVector3) {
        let bin = SCNNode(geometry: SCNBox(width: 0.8, height: 0.5, length: 0.55, chamferRadius: 0.03))
        bin.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        bin.position = p + SCNVector3(1.5, 0.28, -2.0)
        bin.castsShadow = true
        root.addChildNode(bin)
        for i in 0..<6 {
            let cup = SCNNode(geometry: SCNBox(width: 0.12, height: 0.08, length: 0.1, chamferRadius: 0.01))
            cup.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.5)
            cup.position = p + SCNVector3(1.25 + Float(i % 3) * 0.15, 0.55, -2.1 + Float(i / 3) * 0.15)
            root.addChildNode(cup)
        }
    }

    /// Soft barn aisle dirt — dry matte (B15)
    private static func addBarnAisleDirt(to root: SCNNode, at p: SCNVector3) {
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.98
        for i in 0..<7 {
            let pad = SCNNode(geometry: SCNCylinder(radius: 0.7, height: 0.03))
            pad.geometry?.firstMaterial = dirt
            pad.position = p + SCNVector3(0, 0.015, Float(i) * 1.4 - 4.0)
            pad.scale = SCNVector3(1.1, 1, 1.2)
            root.addChildNode(pad)
        }
    }

    /// Soft Frank seed flat tray (garden densify)
    private static func addFrankSeedFlat(to root: SCNNode, at p: SCNVector3) {
        let tray = SCNNode(geometry: SCNBox(width: 0.9, height: 0.08, length: 0.55, chamferRadius: 0.02))
        tray.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.7)
        tray.position = p + SCNVector3(0.5, 0.95, -0.8)
        tray.castsShadow = true
        root.addChildNode(tray)
        for row in 0..<3 {
            for col in 0..<5 {
                let cell = SCNNode(geometry: SCNBox(width: 0.12, height: 0.05, length: 0.12, chamferRadius: 0.01))
                cell.geometry?.firstMaterial = Materials3D.matte(RanchPalette.dirt, roughness: 0.95)
                cell.position = p + SCNVector3(0.2 + Float(col) * 0.15, 1.0, -0.95 + Float(row) * 0.15)
                root.addChildNode(cell)
            }
        }
    }

    /// Soft forest log bench (trail densify / B13)
    private static func addForestLogBench(to root: SCNNode, at p: SCNVector3) {
        let log = SCNNode(geometry: SCNCylinder(radius: 0.28, height: 2.0))
        log.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        log.eulerAngles.z = .pi / 2
        log.position = p + SCNVector3(-2.5, 0.28, 0.5)
        log.castsShadow = true
        root.addChildNode(log)
        for x in [-0.7, 0.7] as [Float] {
            let stump = SCNNode(geometry: SCNCylinder(radius: 0.22, height: 0.35))
            stump.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
            stump.position = p + SCNVector3(-2.5 + x, 0.18, 0.5)
            root.addChildNode(stump)
        }
    }

    /// Soft pasture gate stop block (B11 hardware)
    private static func addPastureGateStop(to root: SCNNode, at p: SCNVector3) {
        let stop = SCNNode(geometry: SCNBox(width: 0.25, height: 0.35, length: 0.25, chamferRadius: 0.03))
        stop.geometry?.firstMaterial = Materials3D.matte(RanchPalette.stone, roughness: 0.9)
        stop.position = p + SCNVector3(-3.6, 0.2, 3.7)
        stop.castsShadow = true
        root.addChildNode(stop)
        let pin = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 0.5))
        pin.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.65)
        pin.position = p + SCNVector3(-3.6, 0.5, 3.7)
        root.addChildNode(pin)
    }

    /// Soft race winner podium (Bob densify)
    private static func addRaceWinnerPodium(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        let heights: [Float] = [0.45, 0.7, 0.35]
        let xs: [Float] = [-0.7, 0, 0.7]
        for i in 0..<3 {
            let step = SCNNode(geometry: SCNBox(width: 0.65, height: CGFloat(heights[i]), length: 0.55, chamferRadius: 0.02))
            step.geometry?.firstMaterial = wood
            step.position = p + SCNVector3(xs[i] + 7.0, heights[i] / 2, -8.0)
            step.castsShadow = true
            root.addChildNode(step)
        }
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.97
        let pad = SCNNode(geometry: SCNCylinder(radius: 1.6, height: 0.03))
        pad.geometry?.firstMaterial = dirt
        pad.position = p + SCNVector3(7.0, 0.015, -8.0)
        root.addChildNode(pad)
    }

    /// Soft well stone curb — non-blocky (B14)
    private static func addWellStoneCurb(to root: SCNNode, at p: SCNVector3) {
        let stone = Materials3D.matte(RanchPalette.stone, roughness: 0.92)
        for i in 0..<10 {
            let a = Float(i) / 10 * .pi * 2
            let rock = SCNNode(geometry: SCNSphere(radius: CGFloat(0.22 + Float(i % 3) * 0.04)))
            rock.geometry?.firstMaterial = stone
            rock.position = p + SCNVector3(cos(a) * 1.1, 0.15, sin(a) * 1.1)
            rock.scale = SCNVector3(1.2, 0.7, 1.0)
            rock.castsShadow = true
            root.addChildNode(rock)
        }
    }

    /// Soft Abby dressage boots rack
    private static func addDressageBootsRack(to root: SCNNode, at p: SCNVector3) {
        let shelf = SCNNode(geometry: SCNBox(width: 0.9, height: 0.08, length: 0.4, chamferRadius: 0.015))
        shelf.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        shelf.position = p + SCNVector3(5.5, 0.35, 5.5)
        shelf.castsShadow = true
        root.addChildNode(shelf)
        for i in 0..<3 {
            let boot = SCNNode(geometry: SCNBox(width: 0.16, height: 0.35, length: 0.28, chamferRadius: 0.03))
            boot.geometry?.firstMaterial = Materials3D.satin(RanchPalette.bark, roughness: 0.7)
            boot.position = p + SCNVector3(5.25 + Float(i) * 0.25, 0.55, 5.5)
            root.addChildNode(boot)
        }
    }

    /// Soft Hilary jump ground line pole
    private static func addJumpGroundLine(to root: SCNNode, at p: SCNVector3) {
        let pole = SCNNode(geometry: SCNCylinder(radius: 0.06, height: 3.6))
        pole.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        pole.eulerAngles.z = .pi / 2
        pole.position = p + SCNVector3(0, 0.08, 0.3)
        pole.castsShadow = true
        root.addChildNode(pole)
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.98
        for i in 0..<4 {
            let pad = SCNNode(geometry: SCNCylinder(radius: 0.5, height: 0.03))
            pad.geometry?.firstMaterial = dirt
            pad.position = p + SCNVector3(Float(i) * 1.0 - 1.5, 0.015, 0.3)
            root.addChildNode(pad)
        }
    }

    /// Soft Ray scarves rail (boutique densify)
    private static func addRayScarvesRail(to root: SCNNode, at p: SCNVector3) {
        let rail = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 1.2))
        rail.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.55)
        rail.eulerAngles.z = .pi / 2
        rail.position = p + SCNVector3(0, 1.6, -1.2)
        rail.castsShadow = true
        root.addChildNode(rail)
        for i in 0..<4 {
            let scarf = SCNNode(geometry: SCNBox(width: 0.2, height: 0.55, length: 0.04, chamferRadius: 0.015))
            scarf.geometry?.firstMaterial = Materials3D.satin(
                [RanchPalette.terracotta, RanchPalette.sage, RanchPalette.ochre, RanchPalette.cream][i],
                roughness: 0.7
            )
            scarf.position = p + SCNVector3(-0.4 + Float(i) * 0.28, 1.3, -1.2)
            root.addChildNode(scarf)
        }
    }

    /// Soft orchard irrigation rill — dry dirt channel (B15)
    private static func addOrchardIrrigationRill(to root: SCNNode, at p: SCNVector3) {
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.98
        for i in 0..<8 {
            let pad = SCNNode(geometry: SCNCylinder(radius: 0.35, height: 0.04))
            pad.geometry?.firstMaterial = dirt
            pad.position = p + SCNVector3(-2.5 + Float(i) * 0.7, 0.02, 0.8)
            pad.scale = SCNVector3(1.0, 1, 0.6)
            root.addChildNode(pad)
        }
    }

    /// Soft lawn hose bib (house yard densify)
    private static func addLawnHoseBib(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.6)
        let post = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 0.7))
        post.geometry?.firstMaterial = metal
        post.position = p + SCNVector3(-1.5, 0.35, 0.8)
        post.castsShadow = true
        root.addChildNode(post)
        let spout = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 0.2))
        spout.geometry?.firstMaterial = metal
        spout.eulerAngles.z = .pi / 2
        spout.position = p + SCNVector3(-1.35, 0.55, 0.8)
        root.addChildNode(spout)
        let coil = SCNNode(geometry: SCNTorus(ringRadius: 0.25, pipeRadius: 0.035))
        coil.geometry?.firstMaterial = Materials3D.satin(RanchPalette.sageDeep, roughness: 0.7)
        coil.position = p + SCNVector3(-1.5, 0.15, 1.0)
        coil.eulerAngles.x = .pi / 2
        root.addChildNode(coil)
    }

    /// Soft cave entrance rubble (B111 / B13)
    private static func addCaveEntranceRubble(to root: SCNNode, at p: SCNVector3) {
        let stone = Materials3D.matte(RanchPalette.stone, roughness: 0.93)
        for i in 0..<7 {
            let rock = SCNNode(geometry: SCNSphere(radius: CGFloat(0.15 + Float(i % 3) * 0.08)))
            rock.geometry?.firstMaterial = stone
            rock.position = p + SCNVector3(4.0 + Float(i) * 0.35, 0.12, -3.5 + Float(i % 2) * 0.4)
            rock.scale = SCNVector3(1.3, 0.7, 1.1)
            rock.castsShadow = true
            root.addChildNode(rock)
        }
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.97
        let pad = SCNNode(geometry: SCNCylinder(radius: 1.5, height: 0.03))
        pad.geometry?.firstMaterial = dirt
        pad.position = p + SCNVector3(5.0, 0.015, -3.3)
        root.addChildNode(pad)
    }

    /// Soft Olivia alley guide cones
    private static func addOliviaAlleyCones(to root: SCNNode, at p: SCNVector3) {
        for i in 0..<5 {
            let cone = SCNNode(geometry: SCNCone(topRadius: 0.02, bottomRadius: 0.14, height: 0.38))
            cone.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.55)
            cone.position = p + SCNVector3(-2.2, 0.19, 3.0 - Float(i) * 1.5)
            cone.castsShadow = true
            root.addChildNode(cone)
        }
    }

    /// Soft stall latch bar — connected hardware (B11)
    private static func addStallLatchBar(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.65)
        let wood = Materials3D.wood(RanchPalette.bark)
        let post = SCNNode(geometry: SCNCylinder(radius: 0.1, height: 1.4))
        post.geometry?.firstMaterial = wood
        post.position = p + SCNVector3(-3.2, 0.7, 1.5)
        post.castsShadow = true
        root.addChildNode(post)
        let bar = SCNNode(geometry: SCNBox(width: 0.9, height: 0.08, length: 0.08, chamferRadius: 0.015))
        bar.geometry?.firstMaterial = metal
        bar.position = p + SCNVector3(-2.7, 1.0, 1.5)
        root.addChildNode(bar)
        let catchPlate = SCNNode(geometry: SCNBox(width: 0.15, height: 0.2, length: 0.06, chamferRadius: 0.01))
        catchPlate.geometry?.firstMaterial = metal
        catchPlate.position = p + SCNVector3(-2.2, 1.0, 1.5)
        root.addChildNode(catchPlate)
    }

    /// Soft Bob race rail end caps
    private static func addBobRailCap(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for (x, z) in [(-12.0, 5.0), (12.0, 5.0), (-12.0, -5.0), (12.0, -5.0)] as [(Float, Float)] {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.1, height: 1.2))
            post.geometry?.firstMaterial = wood
            post.position = p + SCNVector3(x, 0.6, z)
            post.castsShadow = true
            root.addChildNode(post)
            let cap = SCNNode(geometry: SCNSphere(radius: 0.14))
            cap.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
            cap.position = post.position + SCNVector3(0, 0.65, 0)
            root.addChildNode(cap)
        }
    }

    /// Soft Abby dressage mirror stand
    private static func addAbbyMirrorStand(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let frame = SCNNode(geometry: SCNBox(width: 1.4, height: 1.8, length: 0.1, chamferRadius: 0.02))
        frame.geometry?.firstMaterial = wood
        frame.position = p + SCNVector3(-7.5, 1.0, 0)
        frame.castsShadow = true
        root.addChildNode(frame)
        let glass = SCNNode(geometry: SCNBox(width: 1.2, height: 1.55, length: 0.03, chamferRadius: 0.01))
        glass.geometry?.firstMaterial = Materials3D.satin(RanchPalette.skyHorizon, roughness: 0.15, metalness: 0.3)
        glass.position = p + SCNVector3(-7.5, 1.0, 0.05)
        root.addChildNode(glass)
    }

    /// Soft Hilary jump brush fill extra
    private static func addHilaryBrushFill(to root: SCNNode, at p: SCNVector3) {
        let box = SCNNode(geometry: SCNBox(width: 1.4, height: 0.45, length: 0.5, chamferRadius: 0.03))
        box.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        box.position = p + SCNVector3(-3.0, 0.25, 2.5)
        box.castsShadow = true
        root.addChildNode(box)
        for i in 0..<5 {
            let frond = SCNNode(geometry: SCNCone(topRadius: 0.02, bottomRadius: 0.07, height: 0.5))
            frond.geometry?.firstMaterial = Materials3D.foliage(RanchPalette.sage)
            frond.position = p + SCNVector3(-3.4 + Float(i) * 0.2, 0.65, 2.5)
            frond.eulerAngles.z = Float(i) * 0.08 - 0.16
            root.addChildNode(frond)
        }
    }

    /// Soft Rosa water bucket pair
    private static func addRosaWaterBucket(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.55)
        for i in 0..<2 {
            let bucket = SCNNode(geometry: SCNCylinder(radius: 0.2, height: 0.35))
            bucket.geometry?.firstMaterial = metal
            bucket.position = p + SCNVector3(-0.5 + Float(i) * 0.55, 0.2, -2.0)
            bucket.castsShadow = true
            root.addChildNode(bucket)
            let bail = SCNNode(geometry: SCNTorus(ringRadius: 0.18, pipeRadius: 0.015))
            bail.geometry?.firstMaterial = metal
            bail.eulerAngles.x = .pi / 2
            bail.position = bucket.position + SCNVector3(0, 0.2, 0)
            root.addChildNode(bail)
        }
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.97
        let pad = SCNNode(geometry: SCNCylinder(radius: 0.9, height: 0.03))
        pad.geometry?.firstMaterial = dirt
        pad.position = p + SCNVector3(-0.2, 0.015, -2.0)
        root.addChildNode(pad)
    }

    /// Soft Juan muck fork lean
    private static func addJuanMuckFork(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.55)
        let handle = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 1.5))
        handle.geometry?.firstMaterial = wood
        handle.position = p + SCNVector3(2.2, 0.75, 0.8)
        handle.eulerAngles.z = 0.3
        handle.castsShadow = true
        root.addChildNode(handle)
        let head = SCNNode(geometry: SCNBox(width: 0.4, height: 0.08, length: 0.15, chamferRadius: 0.01))
        head.geometry?.firstMaterial = metal
        head.position = p + SCNVector3(2.45, 0.15, 0.8)
        head.eulerAngles.z = 0.3
        root.addChildNode(head)
        for i in 0..<5 {
            let tine = SCNNode(geometry: SCNCylinder(radius: 0.012, height: 0.3))
            tine.geometry?.firstMaterial = metal
            tine.position = p + SCNVector3(2.3 + Float(i) * 0.07, 0.05, 0.8)
            tine.eulerAngles.z = 0.3
            root.addChildNode(tine)
        }
    }

    /// Soft town cobble seam — rounded stones not blocks (B14/B15)
    private static func addTownCobbleSeam(to root: SCNNode, at p: SCNVector3) {
        let stone = Materials3D.matte(RanchPalette.stone, roughness: 0.93)
        for i in 0..<12 {
            let rock = SCNNode(geometry: SCNSphere(radius: CGFloat(0.18 + Float(i % 3) * 0.04)))
            rock.geometry?.firstMaterial = stone
            rock.position = p + SCNVector3(-3.0 + Float(i) * 0.55, 0.08, 0.5 + Float(i % 2) * 0.25)
            rock.scale = SCNVector3(1.3, 0.45, 1.1)
            rock.castsShadow = true
            root.addChildNode(rock)
        }
    }

    /// Soft beach picnic crate
    private static func addBeachPicnicCrate(to root: SCNNode, at p: SCNVector3) {
        let crate = SCNNode(geometry: SCNBox(width: 0.7, height: 0.35, length: 0.5, chamferRadius: 0.03))
        crate.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        crate.position = p + SCNVector3(2.0, 0.2, 1.5)
        crate.castsShadow = true
        root.addChildNode(crate)
        let cloth = SCNNode(geometry: SCNBox(width: 1.2, height: 0.03, length: 0.9, chamferRadius: 0.01))
        cloth.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.85)
        cloth.position = p + SCNVector3(2.0, 0.04, 1.5)
        root.addChildNode(cloth)
    }

    /// Soft pasture mineral feeder (turnout densify)
    private static func addPastureMineralFeeder(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let bin = SCNNode(geometry: SCNBox(width: 0.7, height: 0.4, length: 0.5, chamferRadius: 0.04))
        bin.geometry?.firstMaterial = wood
        bin.position = p + SCNVector3(2.0, 0.35, 2.5)
        bin.castsShadow = true
        root.addChildNode(bin)
        let post = SCNNode(geometry: SCNCylinder(radius: 0.08, height: 1.0))
        post.geometry?.firstMaterial = wood
        post.position = p + SCNVector3(2.0, 0.85, 2.5)
        root.addChildNode(post)
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.97
        let pad = SCNNode(geometry: SCNCylinder(radius: 1.0, height: 0.03))
        pad.geometry?.firstMaterial = dirt
        pad.position = p + SCNVector3(2.0, 0.015, 2.5)
        root.addChildNode(pad)
    }

    /// Soft wash saddle pad drying rail (care densify)
    private static func addWashSaddlePadRail(to root: SCNNode, at p: SCNVector3) {
        let rail = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 1.5))
        rail.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        rail.eulerAngles.z = .pi / 2
        rail.position = p + SCNVector3(0, 1.3, -1.5)
        rail.castsShadow = true
        root.addChildNode(rail)
        for x in [-0.6, 0.6] as [Float] {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.06, height: 1.4))
            post.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            post.position = p + SCNVector3(x, 0.7, -1.5)
            root.addChildNode(post)
        }
        for i in 0..<3 {
            let pad = SCNNode(geometry: SCNBox(width: 0.4, height: 0.5, length: 0.08, chamferRadius: 0.02))
            pad.geometry?.firstMaterial = Materials3D.satin(
                [RanchPalette.sage, RanchPalette.cream, RanchPalette.ochre][i],
                roughness: 0.75
            )
            pad.position = p + SCNVector3(-0.4 + Float(i) * 0.4, 1.05, -1.5)
            root.addChildNode(pad)
        }
    }

    /// Soft meadow bee skep (nature densify)
    private static func addMeadowBeeSkep(to root: SCNNode, at p: SCNVector3) {
        let skep = SCNNode(geometry: SCNCone(topRadius: 0.08, bottomRadius: 0.35, height: 0.55))
        skep.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.85)
        skep.position = p + SCNVector3(-2.5, 0.3, -1.5)
        skep.castsShadow = true
        root.addChildNode(skep)
        let base = SCNNode(geometry: SCNCylinder(radius: 0.38, height: 0.08))
        base.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        base.position = p + SCNVector3(-2.5, 0.05, -1.5)
        root.addChildNode(base)
    }

    /// Soft Gary lead shank hooks (tack densify)
    private static func addGaryLeadShankHooks(to root: SCNNode, at p: SCNVector3) {
        let board = SCNNode(geometry: SCNBox(width: 0.8, height: 0.3, length: 0.06, chamferRadius: 0.015))
        board.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        board.position = p + SCNVector3(-2.0, 1.4, 0.8)
        board.castsShadow = true
        root.addChildNode(board)
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.6)
        for i in 0..<3 {
            let hook = SCNNode(geometry: SCNTorus(ringRadius: 0.05, pipeRadius: 0.012))
            hook.geometry?.firstMaterial = metal
            hook.position = p + SCNVector3(-2.25 + Float(i) * 0.25, 1.35, 0.88)
            root.addChildNode(hook)
            let rope = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 0.45))
            rope.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.8)
            rope.position = hook.position + SCNVector3(0, -0.3, 0)
            root.addChildNode(rope)
        }
    }

    /// Soft Olivia spare barrel lids stack
    private static func addOliviaBarrelLids(to root: SCNNode, at p: SCNVector3) {
        for i in 0..<3 {
            let lid = SCNNode(geometry: SCNCylinder(radius: 0.45, height: 0.06))
            lid.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
            lid.position = p + SCNVector3(4.5, 0.08 + Float(i) * 0.08, -4.0)
            lid.castsShadow = true
            root.addChildNode(lid)
        }
    }

    /// Soft Frank garden trellis arch
    private static func addFrankTrellisArch(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for x in [-0.8, 0.8] as [Float] {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.06, height: 2.2))
            post.geometry?.firstMaterial = wood
            post.position = p + SCNVector3(x - 2.5, 1.1, 2.0)
            post.castsShadow = true
            root.addChildNode(post)
        }
        let arch = SCNNode(geometry: SCNTorus(ringRadius: 0.85, pipeRadius: 0.05))
        arch.geometry?.firstMaterial = wood
        arch.eulerAngles.x = .pi / 2
        arch.position = p + SCNVector3(-2.5, 2.0, 2.0)
        root.addChildNode(arch)
        for i in 0..<6 {
            let vine = SCNNode(geometry: SCNCone(topRadius: 0.02, bottomRadius: 0.06, height: 0.4))
            vine.geometry?.firstMaterial = Materials3D.foliage(RanchPalette.sageDeep)
            vine.position = p + SCNVector3(-3.1 + Float(i) * 0.2, 1.8 + Float(i % 2) * 0.2, 2.0)
            root.addChildNode(vine)
        }
    }

    /// Soft Mark trailer tongue jack
    private static func addMarkTrailerJack(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.6)
        let post = SCNNode(geometry: SCNCylinder(radius: 0.05, height: 0.9))
        post.geometry?.firstMaterial = metal
        post.position = p + SCNVector3(0, 0.5, 3.5)
        post.castsShadow = true
        root.addChildNode(post)
        let foot = SCNNode(geometry: SCNCylinder(radius: 0.18, height: 0.06))
        foot.geometry?.firstMaterial = metal
        foot.position = p + SCNVector3(0, 0.05, 3.5)
        root.addChildNode(foot)
        let crank = SCNNode(geometry: SCNBox(width: 0.25, height: 0.04, length: 0.04, chamferRadius: 0.005))
        crank.geometry?.firstMaterial = metal
        crank.position = p + SCNVector3(0.15, 0.85, 3.5)
        root.addChildNode(crank)
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.97
        let pad = SCNNode(geometry: SCNCylinder(radius: 0.7, height: 0.03))
        pad.geometry?.firstMaterial = dirt
        pad.position = p + SCNVector3(0, 0.015, 3.5)
        root.addChildNode(pad)
    }

    /// Soft Abby dressage letter block
    private static func addDressageLetterBlock(to root: SCNNode, at p: SCNVector3) {
        for (x, z) in [(-4.5, -3.5), (4.5, -3.5), (-4.5, 3.5), (4.5, 3.5)] as [(Float, Float)] {
            let block = SCNNode(geometry: SCNBox(width: 0.4, height: 0.55, length: 0.25, chamferRadius: 0.03))
            block.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
            block.position = p + SCNVector3(x, 0.3, z)
            block.castsShadow = true
            root.addChildNode(block)
            let plate = SCNNode(geometry: SCNBox(width: 0.28, height: 0.28, length: 0.03, chamferRadius: 0.01))
            plate.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.55)
            plate.position = block.position + SCNVector3(0, 0.1, 0.14)
            root.addChildNode(plate)
        }
    }

    /// Soft forest pine needle pads — dry matte (B15/B13)
    private static func addForestPineNeedlePad(to root: SCNNode, at p: SCNVector3) {
        let needle = Materials3D.matte(RanchPalette.dirt, roughness: 0.97)
        for i in 0..<8 {
            let a = Float(i) / 8 * .pi * 2
            let pad = SCNNode(geometry: SCNCylinder(radius: CGFloat(0.5 + Float(i % 2) * 0.15), height: 0.03))
            pad.geometry?.firstMaterial = needle
            pad.position = p + SCNVector3(cos(a) * 2.0 - 1.0, 0.015, sin(a) * 2.0 + 1.0)
            pad.scale = SCNVector3(1.3, 1, 0.9)
            root.addChildNode(pad)
        }
    }

    /// Soft barn Dutch hinge set detail (B11)
    private static func addBarnDutchHingeSet(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.65)
        let wood = Materials3D.wood(RanchPalette.woodLight)
        let leaf = SCNNode()
        let panel = SCNNode(geometry: SCNBox(width: 1.5, height: 0.85, length: 0.08, chamferRadius: 0.02))
        panel.geometry?.firstMaterial = wood
        panel.position = SCNVector3(0.75, 0.45, 0)
        leaf.addChildNode(panel)
        for hy: Float in [0.15, 0.45, 0.8] {
            let hinge = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 0.14))
            hinge.geometry?.firstMaterial = metal
            hinge.eulerAngles.z = .pi / 2
            hinge.position = SCNVector3(0.05, hy, 0)
            leaf.addChildNode(hinge)
            let strap = SCNNode(geometry: SCNBox(width: 0.35, height: 0.06, length: 0.04, chamferRadius: 0.005))
            strap.geometry?.firstMaterial = metal
            strap.position = SCNVector3(0.25, hy, 0.05)
            leaf.addChildNode(strap)
        }
        leaf.position = p + SCNVector3(4.0, 0.2, 3.5)
        leaf.eulerAngles.y = -0.5
        root.addChildNode(leaf)
    }

    /// Soft town planter ring — rounded (B14)
    private static func addTownPlanterRing(to root: SCNNode, at p: SCNVector3) {
        let stone = Materials3D.matte(RanchPalette.stone, roughness: 0.9)
        let ring = SCNNode(geometry: SCNTorus(ringRadius: 1.2, pipeRadius: 0.12))
        ring.geometry?.firstMaterial = stone
        ring.position = p + SCNVector3(0, 0.12, -3.5)
        ring.castsShadow = true
        root.addChildNode(ring)
        for i in 0..<8 {
            let a = Float(i) / 8 * .pi * 2
            let bloom = SCNNode(geometry: SCNSphere(radius: 0.1))
            bloom.geometry?.firstMaterial = Materials3D.satin(
                [RanchPalette.terracotta, RanchPalette.cream, RanchPalette.sage][i % 3],
                roughness: 0.7
            )
            bloom.position = p + SCNVector3(cos(a) * 0.7, 0.35, -3.5 + sin(a) * 0.7)
            root.addChildNode(bloom)
        }
    }

    /// Soft Hilary jump landing flags
    private static func addJumpLandingFlags(to root: SCNNode, at p: SCNVector3) {
        for x in [-2.5, 2.5] as [Float] {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 1.3))
            post.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            post.position = p + SCNVector3(x, 0.65, -4.5)
            post.castsShadow = true
            root.addChildNode(post)
            let flag = SCNNode(geometry: SCNBox(width: 0.35, height: 0.25, length: 0.02, chamferRadius: 0.005))
            flag.geometry?.firstMaterial = Materials3D.satin(RanchPalette.terracotta, roughness: 0.65)
            flag.position = post.position + SCNVector3(0.2, 0.45, 0)
            root.addChildNode(flag)
        }
    }

    /// Soft Mary treat scoop bin
    private static func addMaryTreatScoopBin(to root: SCNNode, at p: SCNVector3) {
        let bin = SCNNode(geometry: SCNBox(width: 0.5, height: 0.4, length: 0.4, chamferRadius: 0.03))
        bin.geometry?.firstMaterial = Materials3D.wood(RanchPalette.ochre)
        bin.position = p + SCNVector3(1.0, 0.25, 1.2)
        bin.castsShadow = true
        root.addChildNode(bin)
        let scoop = SCNNode(geometry: SCNCylinder(radius: 0.08, height: 0.2))
        scoop.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.5)
        scoop.eulerAngles.z = 0.6
        scoop.position = p + SCNVector3(1.15, 0.5, 1.2)
        root.addChildNode(scoop)
    }

    /// Soft Ray boot brush stand
    private static func addRayBootBrush(to root: SCNNode, at p: SCNVector3) {
        let stand = SCNNode(geometry: SCNBox(width: 0.35, height: 0.5, length: 0.3, chamferRadius: 0.02))
        stand.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        stand.position = p + SCNVector3(-1.5, 0.3, 1.0)
        stand.castsShadow = true
        root.addChildNode(stand)
        let brush = SCNNode(geometry: SCNCylinder(radius: 0.06, height: 0.2))
        brush.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        brush.position = p + SCNVector3(-1.5, 0.65, 1.0)
        root.addChildNode(brush)
        let bristle = SCNNode(geometry: SCNCylinder(radius: 0.08, height: 0.08))
        bristle.geometry?.firstMaterial = Materials3D.matte(RanchPalette.cream, roughness: 0.95)
        bristle.position = p + SCNVector3(-1.5, 0.78, 1.0)
        root.addChildNode(bristle)
    }

    /// Soft well winch handle
    private static func addWellWinchHandle(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let axle = SCNNode(geometry: SCNCylinder(radius: 0.05, height: 0.8))
        axle.geometry?.firstMaterial = wood
        axle.eulerAngles.z = .pi / 2
        axle.position = p + SCNVector3(0, 1.6, 0.6)
        axle.castsShadow = true
        root.addChildNode(axle)
        let handle = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 0.35))
        handle.geometry?.firstMaterial = wood
        handle.position = p + SCNVector3(0.5, 1.45, 0.6)
        root.addChildNode(handle)
        let grip = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 0.15))
        grip.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        grip.eulerAngles.z = .pi / 2
        grip.position = p + SCNVector3(0.5, 1.3, 0.6)
        root.addChildNode(grip)
    }

    /// Soft race paddock hitch rail (B11 family)
    private static func addRacePaddockHitch(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for x in [-1.5, 1.5] as [Float] {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.09, height: 1.3))
            post.geometry?.firstMaterial = wood
            post.position = p + SCNVector3(x - 6.0, 0.65, 2.5)
            post.castsShadow = true
            root.addChildNode(post)
        }
        let rail = SCNNode(geometry: SCNBox(width: 3.1, height: 0.1, length: 0.1, chamferRadius: 0.02))
        rail.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        rail.position = p + SCNVector3(-6.0, 1.0, 2.5)
        root.addChildNode(rail)
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.97
        let pad = SCNNode(geometry: SCNCylinder(radius: 1.8, height: 0.03))
        pad.geometry?.firstMaterial = dirt
        pad.position = p + SCNVector3(-6.0, 0.015, 2.5)
        pad.scale = SCNVector3(1.2, 1, 0.8)
        root.addChildNode(pad)
    }

    /// Soft pasture hay ring feeder
    private static func addPastureHayRing(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.55)
        let ring = SCNNode(geometry: SCNTorus(ringRadius: 1.0, pipeRadius: 0.06))
        ring.geometry?.firstMaterial = metal
        ring.position = p + SCNVector3(-2.5, 0.55, -1.5)
        ring.castsShadow = true
        root.addChildNode(ring)
        let hay = SCNNode(geometry: SCNCylinder(radius: 0.7, height: 0.5))
        hay.geometry?.firstMaterial = Materials3D.hay()
        hay.position = p + SCNVector3(-2.5, 0.3, -1.5)
        root.addChildNode(hay)
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.97
        let pad = SCNNode(geometry: SCNCylinder(radius: 1.5, height: 0.03))
        pad.geometry?.firstMaterial = dirt
        pad.position = p + SCNVector3(-2.5, 0.015, -1.5)
        root.addChildNode(pad)
    }

    /// Soft wash soap dish (care densify)
    private static func addWashSoapDish(to root: SCNNode, at p: SCNVector3) {
        let dish = SCNNode(geometry: SCNCylinder(radius: 0.15, height: 0.05))
        dish.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.5)
        dish.position = p + SCNVector3(-0.8, 0.9, 0.6)
        dish.castsShadow = true
        root.addChildNode(dish)
        let soap = SCNNode(geometry: SCNBox(width: 0.12, height: 0.06, length: 0.08, chamferRadius: 0.02))
        soap.geometry?.firstMaterial = Materials3D.satin(RanchPalette.sage, roughness: 0.6)
        soap.position = p + SCNVector3(-0.8, 0.96, 0.6)
        root.addChildNode(soap)
    }

    /// Soft orchard ladder rest pegs
    private static func addOrchardLadderRest(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for i in 0..<2 {
            let peg = SCNNode(geometry: SCNCylinder(radius: 0.05, height: 0.35))
            peg.geometry?.firstMaterial = wood
            peg.eulerAngles.x = .pi / 2
            peg.position = p + SCNVector3(1.5, 0.4 + Float(i) * 0.5, -0.5)
            peg.castsShadow = true
            root.addChildNode(peg)
        }
        let board = SCNNode(geometry: SCNBox(width: 0.15, height: 1.2, length: 0.08, chamferRadius: 0.01))
        board.geometry?.firstMaterial = wood
        board.position = p + SCNVector3(1.5, 0.7, -0.55)
        root.addChildNode(board)
    }

    /// Soft Bob judge clipboard stand
    private static func addBobJudgeClipboard(to root: SCNNode, at p: SCNVector3) {
        let stand = SCNNode(geometry: SCNBox(width: 0.45, height: 1.1, length: 0.35, chamferRadius: 0.02))
        stand.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        stand.position = p + SCNVector3(9.0, 0.6, 3.5)
        stand.castsShadow = true
        root.addChildNode(stand)
        let board = SCNNode(geometry: SCNBox(width: 0.3, height: 0.4, length: 0.03, chamferRadius: 0.01))
        board.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        board.position = p + SCNVector3(9.0, 1.3, 3.5)
        root.addChildNode(board)
        let clip = SCNNode(geometry: SCNBox(width: 0.28, height: 0.05, length: 0.04, chamferRadius: 0.005))
        clip.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.6)
        clip.position = p + SCNVector3(9.0, 1.48, 3.52)
        root.addChildNode(clip)
    }

    /// Soft lawn bird bath (house yard densify)
    private static func addLawnBirdBath(to root: SCNNode, at p: SCNVector3) {
        let stone = Materials3D.matte(RanchPalette.stone, roughness: 0.9)
        let pedestal = SCNNode(geometry: SCNCylinder(radius: 0.12, height: 0.7))
        pedestal.geometry?.firstMaterial = stone
        pedestal.position = p + SCNVector3(1.2, 0.35, -1.0)
        pedestal.castsShadow = true
        root.addChildNode(pedestal)
        let bowl = SCNNode(geometry: SCNCylinder(radius: 0.4, height: 0.1))
        bowl.geometry?.firstMaterial = stone
        bowl.position = p + SCNVector3(1.2, 0.75, -1.0)
        root.addChildNode(bowl)
        let water = SCNNode(geometry: SCNCylinder(radius: 0.32, height: 0.04))
        water.geometry?.firstMaterial = Materials3D.water()
        water.position = p + SCNVector3(1.2, 0.8, -1.0)
        root.addChildNode(water)
    }

    /// Soft Rosa blanket bar
    private static func addRosaBlanketBar(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for x in [-0.7, 0.7] as [Float] {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.06, height: 1.5))
            post.geometry?.firstMaterial = wood
            post.position = p + SCNVector3(x + 1.5, 0.75, 0.5)
            post.castsShadow = true
            root.addChildNode(post)
        }
        let bar = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 1.5))
        bar.geometry?.firstMaterial = wood
        bar.eulerAngles.z = .pi / 2
        bar.position = p + SCNVector3(1.5, 1.3, 0.5)
        root.addChildNode(bar)
        for i in 0..<3 {
            let blanket = SCNNode(geometry: SCNBox(width: 0.35, height: 0.7, length: 0.08, chamferRadius: 0.02))
            blanket.geometry?.firstMaterial = Materials3D.satin(
                [RanchPalette.terracotta, RanchPalette.sage, RanchPalette.ochre][i],
                roughness: 0.75
            )
            blanket.position = p + SCNVector3(1.1 + Float(i) * 0.35, 0.95, 0.5)
            root.addChildNode(blanket)
        }
    }

    /// Soft Juan water yoke stand
    private static func addJuanWaterYoke(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let yoke = SCNNode(geometry: SCNBox(width: 1.4, height: 0.1, length: 0.12, chamferRadius: 0.02))
        yoke.geometry?.firstMaterial = wood
        yoke.position = p + SCNVector3(-1.0, 1.2, -0.8)
        yoke.castsShadow = true
        root.addChildNode(yoke)
        let post = SCNNode(geometry: SCNCylinder(radius: 0.07, height: 1.3))
        post.geometry?.firstMaterial = wood
        post.position = p + SCNVector3(-1.0, 0.65, -0.8)
        root.addChildNode(post)
        for x in [-0.55, 0.55] as [Float] {
            let bucket = SCNNode(geometry: SCNCylinder(radius: 0.18, height: 0.3))
            bucket.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.5)
            bucket.position = p + SCNVector3(-1.0 + x, 0.9, -0.8)
            root.addChildNode(bucket)
        }
    }

    /// Soft Abby corner cone pair
    private static func addAbbyCornerConePair(to root: SCNNode, at p: SCNVector3) {
        for (x, z) in [(-5.5, -4.0), (5.5, 4.0)] as [(Float, Float)] {
            let cone = SCNNode(geometry: SCNCone(topRadius: 0.02, bottomRadius: 0.16, height: 0.45))
            cone.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.55)
            cone.position = p + SCNVector3(x, 0.25, z)
            cone.castsShadow = true
            root.addChildNode(cone)
        }
    }

    /// Soft Hilary spare standard cups pile
    private static func addHilaryStandardCups(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.55)
        for i in 0..<6 {
            let cup = SCNNode(geometry: SCNBox(width: 0.14, height: 0.08, length: 0.12, chamferRadius: 0.01))
            cup.geometry?.firstMaterial = metal
            cup.position = p + SCNVector3(4.0 + Float(i % 3) * 0.18, 0.1 + Float(i / 3) * 0.1, 3.5)
            cup.castsShadow = true
            root.addChildNode(cup)
        }
        let crate = SCNNode(geometry: SCNBox(width: 0.7, height: 0.25, length: 0.45, chamferRadius: 0.02))
        crate.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        crate.position = p + SCNVector3(4.2, 0.05, 3.5)
        root.addChildNode(crate)
    }

    /// Soft Olivia timer cone marker
    private static func addOliviaTimerCone(to root: SCNNode, at p: SCNVector3) {
        let cone = SCNNode(geometry: SCNCone(topRadius: 0.02, bottomRadius: 0.18, height: 0.5))
        cone.geometry?.firstMaterial = Materials3D.satin(RanchPalette.terracotta, roughness: 0.55)
        cone.position = p + SCNVector3(5.2, 0.25, 1.5)
        cone.castsShadow = true
        root.addChildNode(cone)
        let band = SCNNode(geometry: SCNTorus(ringRadius: 0.12, pipeRadius: 0.02))
        band.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.5)
        band.position = cone.position + SCNVector3(0, 0.05, 0)
        root.addChildNode(band)
    }

    /// Soft town notice board pin row
    private static func addTownNoticePin(to root: SCNNode, at p: SCNVector3) {
        let board = SCNNode(geometry: SCNBox(width: 1.0, height: 0.7, length: 0.06, chamferRadius: 0.015))
        board.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        board.position = p + SCNVector3(2.5, 1.4, 3.0)
        board.castsShadow = true
        root.addChildNode(board)
        for i in 0..<4 {
            let paper = SCNNode(geometry: SCNBox(width: 0.18, height: 0.22, length: 0.015, chamferRadius: 0.005))
            paper.geometry?.firstMaterial = Materials3D.matte(RanchPalette.cream, roughness: 0.9)
            paper.position = p + SCNVector3(2.2 + Float(i) * 0.22, 1.45, 3.05)
            root.addChildNode(paper)
            let pin = SCNNode(geometry: SCNSphere(radius: 0.02))
            pin.geometry?.firstMaterial = Materials3D.satin(RanchPalette.terracotta, roughness: 0.4)
            pin.position = paper.position + SCNVector3(0, 0.08, 0.02)
            root.addChildNode(pin)
        }
    }

    /// Soft barn stall nameplate (B11 stall densify)
    private static func addBarnStallNameplate(to root: SCNNode, at p: SCNVector3) {
        for i in 0..<4 {
            let plate = SCNNode(geometry: SCNBox(width: 0.45, height: 0.18, length: 0.04, chamferRadius: 0.01))
            plate.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
            plate.position = p + SCNVector3(-2.5, 1.6, Float(i) * 2.5 - 3.5)
            plate.castsShadow = true
            root.addChildNode(plate)
            let screwL = SCNNode(geometry: SCNSphere(radius: 0.02))
            screwL.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.6)
            screwL.position = plate.position + SCNVector3(-0.18, 0, 0.03)
            root.addChildNode(screwL)
            let screwR = SCNNode(geometry: SCNSphere(radius: 0.02))
            screwR.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.6)
            screwR.position = plate.position + SCNVector3(0.18, 0, 0.03)
            root.addChildNode(screwR)
        }
    }

    /// Soft Gary curry comb cup (tack densify)
    private static func addGaryCurryCombCup(to root: SCNNode, at p: SCNVector3) {
        let cup = SCNNode(geometry: SCNCylinder(radius: 0.12, height: 0.15))
        cup.geometry?.firstMaterial = Materials3D.satin(RanchPalette.terracotta, roughness: 0.65)
        cup.position = p + SCNVector3(0.8, 1.1, -0.6)
        cup.castsShadow = true
        root.addChildNode(cup)
        for i in 0..<3 {
            let comb = SCNNode(geometry: SCNCylinder(radius: 0.05, height: 0.08))
            comb.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.4)
            comb.position = p + SCNVector3(0.75 + Float(i) * 0.05, 1.22, -0.6)
            root.addChildNode(comb)
        }
    }

    /// Soft Mark jump pole cart
    private static func addMarkJumpPoleCart(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let bed = SCNNode(geometry: SCNBox(width: 1.6, height: 0.15, length: 0.7, chamferRadius: 0.02))
        bed.geometry?.firstMaterial = wood
        bed.position = p + SCNVector3(-1.5, 0.45, 1.0)
        bed.castsShadow = true
        root.addChildNode(bed)
        for x in [-0.6, 0.6] as [Float] {
            let wheel = SCNNode(geometry: SCNTorus(ringRadius: 0.22, pipeRadius: 0.04))
            wheel.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.5)
            wheel.eulerAngles.y = .pi / 2
            wheel.position = p + SCNVector3(-1.5 + x, 0.25, 1.0)
            root.addChildNode(wheel)
        }
        for i in 0..<4 {
            let pole = SCNNode(geometry: SCNCylinder(radius: 0.045, height: 1.5))
            pole.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
            pole.eulerAngles.z = .pi / 2
            pole.position = p + SCNVector3(-1.5, 0.6 + Float(i) * 0.1, 1.0)
            root.addChildNode(pole)
        }
    }

    /// Soft Frank wheel hoe
    private static func addFrankWheelHoe(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.55)
        let handle = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 1.2))
        handle.geometry?.firstMaterial = wood
        handle.position = p + SCNVector3(1.8, 0.7, 0.5)
        handle.eulerAngles.z = 0.4
        handle.castsShadow = true
        root.addChildNode(handle)
        let wheel = SCNNode(geometry: SCNTorus(ringRadius: 0.2, pipeRadius: 0.03))
        wheel.geometry?.firstMaterial = metal
        wheel.eulerAngles.y = .pi / 2
        wheel.position = p + SCNVector3(2.1, 0.25, 0.5)
        root.addChildNode(wheel)
        let blade = SCNNode(geometry: SCNBox(width: 0.25, height: 0.08, length: 0.15, chamferRadius: 0.01))
        blade.geometry?.firstMaterial = metal
        blade.position = p + SCNVector3(1.95, 0.12, 0.5)
        root.addChildNode(blade)
    }

    /// Soft beach umbrella pole + canopy
    private static func addBeachUmbrellaPole(to root: SCNNode, at p: SCNVector3) {
        let pole = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 2.4))
        pole.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        pole.position = p + SCNVector3(-1.5, 1.2, 0.5)
        pole.castsShadow = true
        root.addChildNode(pole)
        let canopy = SCNNode(geometry: SCNCone(topRadius: 0.05, bottomRadius: 1.2, height: 0.4))
        canopy.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.7)
        canopy.position = p + SCNVector3(-1.5, 2.5, 0.5)
        root.addChildNode(canopy)
        let sand = Materials3D.matte(RanchPalette.sand, roughness: 0.96)
        let base = SCNNode(geometry: SCNCylinder(radius: 0.35, height: 0.12))
        base.geometry?.firstMaterial = sand
        base.position = p + SCNVector3(-1.5, 0.06, 0.5)
        root.addChildNode(base)
    }

    /// Soft meadow zigzag fence section (B13/B14 — posts not blocks)
    private static func addMeadowFenceZigzag(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for i in 0..<5 {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.08, height: 1.2))
            post.geometry?.firstMaterial = wood
            let x = Float(i) * 1.4 - 2.5
            let z = Float(i % 2) * 0.6 - 0.3
            post.position = p + SCNVector3(x, 0.6, z + 3.0)
            post.castsShadow = true
            root.addChildNode(post)
            if i < 4 {
                let rail = SCNNode(geometry: SCNBox(width: 1.5, height: 0.08, length: 0.07, chamferRadius: 0.01))
                rail.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
                rail.position = p + SCNVector3(x + 0.7, 0.85, z + 3.0 + (Float((i + 1) % 2) * 0.6 - 0.3 - z) * 0.5)
                rail.eulerAngles.y = (Float((i + 1) % 2) - 0.5) * 0.4
                root.addChildNode(rail)
            }
        }
    }

    /// Soft Abby dressage sand rake
    private static func addDressageSandRake(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let handle = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 1.5))
        handle.geometry?.firstMaterial = wood
        handle.position = p + SCNVector3(6.5, 0.75, -5.0)
        handle.eulerAngles.z = 0.35
        handle.castsShadow = true
        root.addChildNode(handle)
        let head = SCNNode(geometry: SCNBox(width: 0.7, height: 0.06, length: 0.12, chamferRadius: 0.01))
        head.geometry?.firstMaterial = wood
        head.position = p + SCNVector3(6.8, 0.12, -5.0)
        head.eulerAngles.z = 0.35
        root.addChildNode(head)
        let grit = Materials3D.dirt()
        grit.roughness.contents = 0.98
        let pad = SCNNode(geometry: SCNCylinder(radius: 0.8, height: 0.03))
        pad.geometry?.firstMaterial = grit
        pad.position = p + SCNVector3(6.5, 0.015, -5.0)
        root.addChildNode(pad)
    }

    /// Soft forest moss patches — dry matte green not pond (B15)
    private static func addForestMossPatch(to root: SCNNode, at p: SCNVector3) {
        let moss = Materials3D.matte(RanchPalette.sageDeep, roughness: 0.96)
        for i in 0..<6 {
            let patch = SCNNode(geometry: SCNCylinder(radius: CGFloat(0.4 + Float(i % 3) * 0.1), height: 0.04))
            patch.geometry?.firstMaterial = moss
            patch.position = p + SCNVector3(Float(i) * 0.9 - 2.0, 0.02, 3.5 + Float(i % 2) * 0.5)
            patch.scale = SCNVector3(1.3, 1, 0.9)
            root.addChildNode(patch)
        }
    }

    /// Soft pasture gate diagonal brace (B11)
    private static func addPastureGateBrace(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        let brace = SCNNode(geometry: SCNBox(width: 1.8, height: 0.08, length: 0.08, chamferRadius: 0.015))
        brace.geometry?.firstMaterial = wood
        brace.position = p + SCNVector3(-3.5, 0.7, 3.6)
        brace.eulerAngles.z = 0.55
        brace.castsShadow = true
        root.addChildNode(brace)
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.6)
        for t in [0.0, 1.0] as [Float] {
            let bolt = SCNNode(geometry: SCNSphere(radius: 0.035))
            bolt.geometry?.firstMaterial = metal
            bolt.position = p + SCNVector3(-4.2 + t * 1.4, 0.4 + t * 0.6, 3.6)
            root.addChildNode(bolt)
        }
    }

    /// Soft Olivia barrel pattern chalk marks — dry grit (B15)
    private static func addOliviaBarrelChalk(to root: SCNNode, at p: SCNVector3) {
        let chalk = Materials3D.matte(RanchPalette.cream, roughness: 0.95)
        for (x, z) in [(-3.5, 2.0), (3.5, 2.0), (0.0, -3.5)] as [(Float, Float)] {
            let mark = SCNNode(geometry: SCNTorus(ringRadius: 0.9, pipeRadius: 0.04))
            mark.geometry?.firstMaterial = chalk
            mark.position = p + SCNVector3(x, 0.02, z)
            root.addChildNode(mark)
        }
    }

    /// Soft Hilary warmup rail pair
    private static func addHilaryWarmupRail(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        for z in [-0.4, 0.4] as [Float] {
            let rail = SCNNode(geometry: SCNCylinder(radius: 0.05, height: 3.0))
            rail.geometry?.firstMaterial = wood
            rail.eulerAngles.z = .pi / 2
            rail.position = p + SCNVector3(-5.5, 0.45, z - 3.0)
            rail.castsShadow = true
            root.addChildNode(rail)
        }
        for x in [-1.4, 1.4] as [Float] {
            let block = SCNNode(geometry: SCNBox(width: 0.35, height: 0.35, length: 0.35, chamferRadius: 0.04))
            block.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            block.position = p + SCNVector3(-5.5 + x, 0.2, -3.0)
            root.addChildNode(block)
        }
    }

    /// Soft town fountain rim stones (B14 rounded)
    private static func addTownFountainRim(to root: SCNNode, at p: SCNVector3) {
        let stone = Materials3D.matte(RanchPalette.stone, roughness: 0.92)
        for i in 0..<12 {
            let a = Float(i) / 12 * .pi * 2
            let rock = SCNNode(geometry: SCNSphere(radius: CGFloat(0.2 + Float(i % 2) * 0.05)))
            rock.geometry?.firstMaterial = stone
            rock.position = p + SCNVector3(cos(a) * 1.8, 0.15, sin(a) * 1.8)
            rock.scale = SCNVector3(1.2, 0.65, 1.0)
            rock.castsShadow = true
            root.addChildNode(rock)
        }
    }

    /// Soft wash lead tie ring
    private static func addWashLeadTieRing(to root: SCNNode, at p: SCNVector3) {
        let post = SCNNode(geometry: SCNCylinder(radius: 0.1, height: 1.4))
        post.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        post.position = p + SCNVector3(1.8, 0.7, -1.2)
        post.castsShadow = true
        root.addChildNode(post)
        let ring = SCNNode(geometry: SCNTorus(ringRadius: 0.08, pipeRadius: 0.02))
        ring.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.65)
        ring.position = p + SCNVector3(1.8, 1.2, -1.05)
        root.addChildNode(ring)
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.97
        let pad = SCNNode(geometry: SCNCylinder(radius: 0.7, height: 0.03))
        pad.geometry?.firstMaterial = dirt
        pad.position = p + SCNVector3(1.8, 0.015, -1.2)
        root.addChildNode(pad)
    }

    /// Soft Mary jar shelf (treat shop densify)
    private static func addMaryJarShelf(to root: SCNNode, at p: SCNVector3) {
        let shelf = SCNNode(geometry: SCNBox(width: 1.2, height: 0.08, length: 0.35, chamferRadius: 0.015))
        shelf.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        shelf.position = p + SCNVector3(-0.5, 1.35, -0.8)
        shelf.castsShadow = true
        root.addChildNode(shelf)
        for i in 0..<4 {
            let jar = SCNNode(geometry: SCNCylinder(radius: 0.09, height: 0.22))
            jar.geometry?.firstMaterial = Materials3D.satin(
                [RanchPalette.cream, RanchPalette.sage, RanchPalette.ochre, RanchPalette.terracotta][i],
                roughness: 0.4
            )
            jar.position = p + SCNVector3(-0.9 + Float(i) * 0.28, 1.52, -0.8)
            root.addChildNode(jar)
        }
    }

    /// Soft Ray mannequin base (boutique densify)
    private static func addRayMannequinBase(to root: SCNNode, at p: SCNVector3) {
        let base = SCNNode(geometry: SCNCylinder(radius: 0.3, height: 0.1))
        base.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        base.position = p + SCNVector3(1.2, 0.08, 0.5)
        base.castsShadow = true
        root.addChildNode(base)
        let stand = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 1.4))
        stand.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.5)
        stand.position = p + SCNVector3(1.2, 0.8, 0.5)
        root.addChildNode(stand)
        let torso = SCNNode(geometry: SCNCapsule(capRadius: 0.18, height: 0.7))
        torso.geometry?.firstMaterial = Materials3D.matte(RanchPalette.cream, roughness: 0.85)
        torso.position = p + SCNVector3(1.2, 1.5, 0.5)
        root.addChildNode(torso)
    }

    /// Soft well moss ring — dry matte not pond (B15)
    private static func addWellMossRing(to root: SCNNode, at p: SCNVector3) {
        let moss = Materials3D.matte(RanchPalette.sageDeep, roughness: 0.96)
        for i in 0..<8 {
            let a = Float(i) / 8 * .pi * 2
            let patch = SCNNode(geometry: SCNCylinder(radius: 0.25, height: 0.04))
            patch.geometry?.firstMaterial = moss
            patch.position = p + SCNVector3(cos(a) * 1.4, 0.02, sin(a) * 1.4)
            patch.scale = SCNVector3(1.2, 1, 0.9)
            root.addChildNode(patch)
        }
    }

    /// Soft Bob finish rail short section
    private static func addBobFinishRail(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for x in [-2.0, 2.0] as [Float] {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.09, height: 1.3))
            post.geometry?.firstMaterial = wood
            post.position = p + SCNVector3(x, 0.65, -10.0)
            post.castsShadow = true
            root.addChildNode(post)
        }
        for y: Float in [0.45, 0.95] {
            let rail = SCNNode(geometry: SCNBox(width: 4.1, height: 0.09, length: 0.09, chamferRadius: 0.015))
            rail.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
            rail.position = p + SCNVector3(0, y, -10.0)
            root.addChildNode(rail)
        }
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.97
        let pad = SCNNode(geometry: SCNCylinder(radius: 2.0, height: 0.03))
        pad.geometry?.firstMaterial = dirt
        pad.position = p + SCNVector3(0, 0.015, -10.0)
        pad.scale = SCNVector3(1.4, 1, 0.7)
        root.addChildNode(pad)
    }

    /// Soft Rosa lead rope bucket
    private static func addRosaLeadBucket(to root: SCNNode, at p: SCNVector3) {
        let bucket = SCNNode(geometry: SCNCylinder(radius: 0.22, height: 0.35))
        bucket.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.45, metalness: 0.5)
        bucket.position = p + SCNVector3(0.5, 0.2, 1.8)
        bucket.castsShadow = true
        root.addChildNode(bucket)
        for i in 0..<3 {
            let coil = SCNNode(geometry: SCNTorus(ringRadius: 0.12, pipeRadius: 0.025))
            coil.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.8)
            coil.position = p + SCNVector3(0.5, 0.4 + Float(i) * 0.05, 1.8)
            root.addChildNode(coil)
        }
    }

    /// Soft Juan brush hook rail
    private static func addJuanBrushHook(to root: SCNNode, at p: SCNVector3) {
        let board = SCNNode(geometry: SCNBox(width: 0.7, height: 0.25, length: 0.06, chamferRadius: 0.015))
        board.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        board.position = p + SCNVector3(1.5, 1.3, 1.0)
        board.castsShadow = true
        root.addChildNode(board)
        for i in 0..<3 {
            let hook = SCNNode(geometry: SCNTorus(ringRadius: 0.04, pipeRadius: 0.012))
            hook.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.6)
            hook.position = p + SCNVector3(1.3 + Float(i) * 0.2, 1.25, 1.08)
            root.addChildNode(hook)
            let brush = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 0.22))
            brush.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            brush.position = hook.position + SCNVector3(0, -0.2, 0)
            root.addChildNode(brush)
        }
    }

    /// Soft lawn stepping stone arc (B14)
    private static func addLawnSteppingArc(to root: SCNNode, at p: SCNVector3) {
        let stone = Materials3D.matte(RanchPalette.stone, roughness: 0.93)
        for i in 0..<6 {
            let t = Float(i) / 5
            let a = -0.6 + t * 1.2
            let rock = SCNNode(geometry: SCNCylinder(radius: CGFloat(0.28 + Float(i % 2) * 0.06), height: 0.08))
            rock.geometry?.firstMaterial = stone
            rock.position = p + SCNVector3(sin(a) * 2.0, 0.04, -1.5 + t * 3.0)
            rock.scale = SCNVector3(1.2, 1, 0.9)
            rock.castsShadow = true
            root.addChildNode(rock)
        }
    }

    /// Soft cave drip stalagmite cluster (B111)
    private static func addCaveDripStalagmite(to root: SCNNode, at p: SCNVector3) {
        let stone = Materials3D.matte(RanchPalette.stone, roughness: 0.92)
        for i in 0..<5 {
            let spike = SCNNode(geometry: SCNCone(topRadius: 0.02, bottomRadius: CGFloat(0.12 + Float(i % 2) * 0.04), height: CGFloat(0.5 + Float(i) * 0.12)))
            spike.geometry?.firstMaterial = stone
            spike.position = p + SCNVector3(5.5 + Float(i) * 0.35, 0.3 + Float(i) * 0.05, -4.0)
            spike.castsShadow = true
            root.addChildNode(spike)
        }
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.97
        let pad = SCNNode(geometry: SCNCylinder(radius: 1.2, height: 0.03))
        pad.geometry?.firstMaterial = dirt
        pad.position = p + SCNVector3(6.2, 0.015, -4.0)
        root.addChildNode(pad)
    }

    /// Soft Abby mounting rail assist
    private static func addAbbyMountingRail(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for x in [-0.5, 0.5] as [Float] {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.07, height: 1.1))
            post.geometry?.firstMaterial = wood
            post.position = p + SCNVector3(x - 5.5, 0.55, 4.2)
            post.castsShadow = true
            root.addChildNode(post)
        }
        let rail = SCNNode(geometry: SCNBox(width: 1.1, height: 0.08, length: 0.08, chamferRadius: 0.015))
        rail.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        rail.position = p + SCNVector3(-5.5, 1.0, 4.2)
        root.addChildNode(rail)
    }

    /// Soft Olivia barrel pad ring — dry dirt (B15)
    private static func addOliviaBarrelPadRing(to root: SCNNode, at p: SCNVector3) {
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.98
        for i in 0..<10 {
            let a = Float(i) / 10 * .pi * 2
            let pad = SCNNode(geometry: SCNCylinder(radius: 0.45, height: 0.03))
            pad.geometry?.firstMaterial = dirt
            pad.position = p + SCNVector3(cos(a) * 4.0, 0.015, sin(a) * 4.0)
            pad.scale = SCNVector3(1.2, 1, 0.85)
            root.addChildNode(pad)
        }
    }

    /// Soft barn Dutch catch plate (B11)
    private static func addBarnDutchCatchPlate(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.65)
        let plate = SCNNode(geometry: SCNBox(width: 0.2, height: 0.3, length: 0.05, chamferRadius: 0.01))
        plate.geometry?.firstMaterial = metal
        plate.position = p + SCNVector3(5.2, 1.1, 4.5)
        plate.castsShadow = true
        root.addChildNode(plate)
        let bar = SCNNode(geometry: SCNBox(width: 0.35, height: 0.05, length: 0.05, chamferRadius: 0.01))
        bar.geometry?.firstMaterial = metal
        bar.position = p + SCNVector3(5.0, 1.15, 4.55)
        root.addChildNode(bar)
        let knob = SCNNode(geometry: SCNSphere(radius: 0.04))
        knob.geometry?.firstMaterial = metal
        knob.position = p + SCNVector3(4.85, 1.15, 4.55)
        root.addChildNode(knob)
    }

    /// Soft orchard bee box
    private static func addOrchardBeeBox(to root: SCNNode, at p: SCNVector3) {
        let box = SCNNode(geometry: SCNBox(width: 0.55, height: 0.45, length: 0.45, chamferRadius: 0.02))
        box.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        box.position = p + SCNVector3(2.5, 0.35, 1.5)
        box.castsShadow = true
        root.addChildNode(box)
        let lid = SCNNode(geometry: SCNBox(width: 0.6, height: 0.08, length: 0.5, chamferRadius: 0.015))
        lid.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        lid.position = p + SCNVector3(2.5, 0.6, 1.5)
        root.addChildNode(lid)
        let slot = SCNNode(geometry: SCNBox(width: 0.3, height: 0.04, length: 0.02, chamferRadius: 0.005))
        slot.geometry?.firstMaterial = Materials3D.matte(RanchPalette.dirt, roughness: 0.95)
        slot.position = p + SCNVector3(2.5, 0.25, 1.73)
        root.addChildNode(slot)
    }

    /// Soft Gary saddle soap tin
    private static func addGarySaddleSoap(to root: SCNNode, at p: SCNVector3) {
        let tin = SCNNode(geometry: SCNCylinder(radius: 0.1, height: 0.08))
        tin.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.55)
        tin.position = p + SCNVector3(-0.6, 1.05, 0.4)
        tin.castsShadow = true
        root.addChildNode(tin)
        let lid = SCNNode(geometry: SCNCylinder(radius: 0.11, height: 0.02))
        lid.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.5)
        lid.position = p + SCNVector3(-0.6, 1.1, 0.4)
        root.addChildNode(lid)
        let rag = SCNNode(geometry: SCNBox(width: 0.2, height: 0.04, length: 0.15, chamferRadius: 0.02))
        rag.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.85)
        rag.position = p + SCNVector3(-0.4, 1.02, 0.4)
        root.addChildNode(rag)
    }

    /// Soft Mark jump standard base plates
    private static func addMarkStandardBase(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.55)
        for i in 0..<3 {
            let base = SCNNode(geometry: SCNBox(width: 0.5, height: 0.08, length: 0.5, chamferRadius: 0.02))
            base.geometry?.firstMaterial = metal
            base.position = p + SCNVector3(2.0 + Float(i) * 0.7, 0.06, -1.0)
            base.castsShadow = true
            root.addChildNode(base)
            let pin = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 0.25))
            pin.geometry?.firstMaterial = metal
            pin.position = base.position + SCNVector3(0, 0.15, 0)
            root.addChildNode(pin)
        }
    }

    /// Soft Frank mulch pile — dry dirt not wet (B15)
    private static func addFrankMulchPile(to root: SCNNode, at p: SCNVector3) {
        let mulch = Materials3D.dirt()
        mulch.roughness.contents = 0.97
        for i in 0..<4 {
            let mound = SCNNode(geometry: SCNSphere(radius: CGFloat(0.35 + Float(i % 2) * 0.1)))
            mound.geometry?.firstMaterial = mulch
            mound.position = p + SCNVector3(-0.5 + Float(i) * 0.4, 0.15, 2.0)
            mound.scale = SCNVector3(1.3, 0.55, 1.1)
            mound.castsShadow = true
            root.addChildNode(mound)
        }
    }

    /// Soft meadow wild rose clump (B14 non-block)
    private static func addMeadowWildRose(to root: SCNNode, at p: SCNVector3) {
        for i in 0..<5 {
            let stem = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 0.5))
            stem.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            stem.position = p + SCNVector3(1.5 + Float(i) * 0.2, 0.3, -2.5)
            stem.eulerAngles.z = Float(i) * 0.1 - 0.2
            root.addChildNode(stem)
            let bloom = SCNNode(geometry: SCNSphere(radius: 0.08))
            bloom.geometry?.firstMaterial = Materials3D.satin(RanchPalette.terracotta, roughness: 0.65)
            bloom.position = stem.position + SCNVector3(0, 0.3, 0)
            bloom.castsShadow = true
            root.addChildNode(bloom)
        }
        for i in 0..<4 {
            let leaf = SCNNode(geometry: SCNCone(topRadius: 0.01, bottomRadius: 0.06, height: 0.2))
            leaf.geometry?.firstMaterial = Materials3D.foliage(RanchPalette.sage)
            leaf.position = p + SCNVector3(1.6 + Float(i) * 0.2, 0.25, -2.5)
            root.addChildNode(leaf)
        }
    }

    /// Soft Abby dressage boots mat — dry (B15)
    private static func addDressageBootsMat(to root: SCNNode, at p: SCNVector3) {
        let mat = Materials3D.matte(RanchPalette.dirt, roughness: 0.97)
        let pad = SCNNode(geometry: SCNBox(width: 0.9, height: 0.04, length: 0.6, chamferRadius: 0.02))
        pad.geometry?.firstMaterial = mat
        pad.position = p + SCNVector3(5.5, 0.03, 5.2)
        root.addChildNode(pad)
        for i in 0..<2 {
            let boot = SCNNode(geometry: SCNBox(width: 0.14, height: 0.3, length: 0.25, chamferRadius: 0.03))
            boot.geometry?.firstMaterial = Materials3D.satin(RanchPalette.bark, roughness: 0.7)
            boot.position = p + SCNVector3(5.35 + Float(i) * 0.3, 0.2, 5.2)
            boot.castsShadow = true
            root.addChildNode(boot)
        }
    }

    /// Soft forest fern fronds (B13)
    private static func addForestFernFrond(to root: SCNNode, at p: SCNVector3) {
        for i in 0..<7 {
            let frond = SCNNode(geometry: SCNCone(topRadius: 0.01, bottomRadius: 0.12, height: 0.55))
            frond.geometry?.firstMaterial = Materials3D.foliage(RanchPalette.sageDeep)
            frond.position = p + SCNVector3(-3.0 + Float(i) * 0.35, 0.3, 0.5 + Float(i % 2) * 0.3)
            frond.eulerAngles.z = Float(i) * 0.15 - 0.45
            frond.castsShadow = true
            root.addChildNode(frond)
        }
    }

    /// Soft beach sand toy bin
    private static func addBeachSandToyBin(to root: SCNNode, at p: SCNVector3) {
        let bin = SCNNode(geometry: SCNBox(width: 0.6, height: 0.35, length: 0.45, chamferRadius: 0.03))
        bin.geometry?.firstMaterial = Materials3D.satin(RanchPalette.terracotta, roughness: 0.7)
        bin.position = p + SCNVector3(0.5, 0.2, -2.5)
        bin.castsShadow = true
        root.addChildNode(bin)
        let shovel = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 0.4))
        shovel.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        shovel.position = p + SCNVector3(0.5, 0.45, -2.5)
        shovel.eulerAngles.z = 0.4
        root.addChildNode(shovel)
    }

    /// Soft Hilary jump number block
    private static func addHilaryNumberBlock(to root: SCNNode, at p: SCNVector3) {
        for i in 0..<3 {
            let block = SCNNode(geometry: SCNBox(width: 0.35, height: 0.45, length: 0.2, chamferRadius: 0.03))
            block.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
            block.position = p + SCNVector3(Float(i) * 3.5 - 3.5, 0.25, 2.0)
            block.castsShadow = true
            root.addChildNode(block)
            let plate = SCNNode(geometry: SCNBox(width: 0.22, height: 0.22, length: 0.03, chamferRadius: 0.01))
            plate.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.55)
            plate.position = block.position + SCNVector3(0, 0.05, 0.12)
            root.addChildNode(plate)
        }
    }

    /// Soft stall kickboard panel — hinged family (B11)
    private static func addStallKickboard(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let board = SCNNode(geometry: SCNBox(width: 1.6, height: 0.55, length: 0.08, chamferRadius: 0.02))
        board.geometry?.firstMaterial = wood
        board.position = p + SCNVector3(-1.5, 0.35, -1.5)
        board.castsShadow = true
        root.addChildNode(board)
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.6)
        for x in [-0.7, 0.7] as [Float] {
            let bolt = SCNNode(geometry: SCNSphere(radius: 0.03))
            bolt.geometry?.firstMaterial = metal
            bolt.position = p + SCNVector3(-1.5 + x, 0.5, -1.45)
            root.addChildNode(bolt)
        }
    }

    /// Soft town market crate stack
    private static func addTownMarketCrate(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        for i in 0..<3 {
            let crate = SCNNode(geometry: SCNBox(width: 0.55, height: 0.35, length: 0.45, chamferRadius: 0.02))
            crate.geometry?.firstMaterial = wood
            crate.position = p + SCNVector3(-2.0, 0.2 + Float(i) * 0.38, 4.0)
            crate.eulerAngles.y = Float(i) * 0.08
            crate.castsShadow = true
            root.addChildNode(crate)
        }
    }

    /// Soft Olivia practice pole on ground
    private static func addOliviaPracticePole(to root: SCNNode, at p: SCNVector3) {
        let pole = SCNNode(geometry: SCNCylinder(radius: 0.06, height: 2.8))
        pole.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        pole.eulerAngles.z = .pi / 2
        pole.position = p + SCNVector3(0, 0.08, 5.5)
        pole.castsShadow = true
        root.addChildNode(pole)
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.98
        for i in 0..<3 {
            let pad = SCNNode(geometry: SCNCylinder(radius: 0.5, height: 0.03))
            pad.geometry?.firstMaterial = dirt
            pad.position = p + SCNVector3(Float(i) * 1.0 - 1.0, 0.015, 5.5)
            root.addChildNode(pad)
        }
    }

    /// Soft wash sponge rack
    private static func addWashSpongeRack(to root: SCNNode, at p: SCNVector3) {
        let rack = SCNNode(geometry: SCNBox(width: 0.5, height: 0.4, length: 0.12, chamferRadius: 0.02))
        rack.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        rack.position = p + SCNVector3(-1.5, 1.0, 0.5)
        rack.castsShadow = true
        root.addChildNode(rack)
        for i in 0..<3 {
            let sponge = SCNNode(geometry: SCNBox(width: 0.12, height: 0.08, length: 0.1, chamferRadius: 0.02))
            sponge.geometry?.firstMaterial = Materials3D.satin(
                [RanchPalette.cream, RanchPalette.sage, RanchPalette.ochre][i],
                roughness: 0.85
            )
            sponge.position = p + SCNVector3(-1.65 + Float(i) * 0.15, 1.05, 0.55)
            root.addChildNode(sponge)
        }
    }

    /// Soft Mary candy scoop + jar
    private static func addMaryCandyScoop(to root: SCNNode, at p: SCNVector3) {
        let jar = SCNNode(geometry: SCNCylinder(radius: 0.16, height: 0.3))
        jar.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.35)
        jar.position = p + SCNVector3(0.6, 1.15, -0.4)
        jar.castsShadow = true
        root.addChildNode(jar)
        let scoop = SCNNode(geometry: SCNCylinder(radius: 0.05, height: 0.22))
        scoop.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        scoop.eulerAngles.z = 0.7
        scoop.position = p + SCNVector3(0.75, 1.3, -0.4)
        root.addChildNode(scoop)
        for i in 0..<5 {
            let candy = SCNNode(geometry: SCNSphere(radius: 0.035))
            candy.geometry?.firstMaterial = Materials3D.satin(
                [RanchPalette.terracotta, RanchPalette.sage, RanchPalette.ochre][i % 3],
                roughness: 0.55
            )
            candy.position = p + SCNVector3(0.55 + Float(i % 3) * 0.05, 1.28, -0.4 + Float(i / 3) * 0.05)
            root.addChildNode(candy)
        }
    }

    /// Soft Ray hat peg rail
    private static func addRayHatPeg(to root: SCNNode, at p: SCNVector3) {
        let rail = SCNNode(geometry: SCNBox(width: 1.0, height: 0.1, length: 0.08, chamferRadius: 0.015))
        rail.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        rail.position = p + SCNVector3(-0.8, 1.6, -0.5)
        rail.castsShadow = true
        root.addChildNode(rail)
        for i in 0..<3 {
            let peg = SCNNode(geometry: SCNCylinder(radius: 0.025, height: 0.12))
            peg.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
            peg.eulerAngles.x = .pi / 2
            peg.position = p + SCNVector3(-1.1 + Float(i) * 0.3, 1.55, -0.42)
            root.addChildNode(peg)
            let brim = SCNNode(geometry: SCNCylinder(radius: 0.16, height: 0.03))
            brim.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.7)
            brim.position = peg.position + SCNVector3(0, -0.12, 0.05)
            root.addChildNode(brim)
            let crown = SCNNode(geometry: SCNCylinder(radius: 0.08, height: 0.1))
            crown.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.7)
            crown.position = brim.position + SCNVector3(0, 0.06, 0)
            root.addChildNode(crown)
        }
    }

    /// Soft well rope coil
    private static func addWellRopeCoil(to root: SCNNode, at p: SCNVector3) {
        let coil = SCNNode(geometry: SCNTorus(ringRadius: 0.28, pipeRadius: 0.05))
        coil.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.85)
        coil.position = p + SCNVector3(-0.9, 0.12, 0.8)
        coil.eulerAngles.x = .pi / 2
        coil.castsShadow = true
        root.addChildNode(coil)
        let coil2 = SCNNode(geometry: SCNTorus(ringRadius: 0.22, pipeRadius: 0.04))
        coil2.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.85)
        coil2.position = p + SCNVector3(-0.9, 0.18, 0.8)
        coil2.eulerAngles.x = .pi / 2
        root.addChildNode(coil2)
    }

    /// Soft Bob rail reflectors
    private static func addBobRailReflector(to root: SCNNode, at p: SCNVector3) {
        for (x, z) in [(-11.0, 3.0), (11.0, 3.0), (-11.0, -3.0), (11.0, -3.0)] as [(Float, Float)] {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.05, height: 0.9))
            post.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            post.position = p + SCNVector3(x, 0.45, z)
            post.castsShadow = true
            root.addChildNode(post)
            let disc = SCNNode(geometry: SCNCylinder(radius: 0.1, height: 0.03))
            disc.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.35)
            disc.eulerAngles.x = .pi / 2
            disc.position = post.position + SCNVector3(0, 0.35, 0.06)
            root.addChildNode(disc)
        }
    }

    /// Soft Rosa halter peg board
    private static func addRosaHaltersPeg(to root: SCNNode, at p: SCNVector3) {
        let board = SCNNode(geometry: SCNBox(width: 0.9, height: 0.5, length: 0.06, chamferRadius: 0.015))
        board.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        board.position = p + SCNVector3(-2.0, 1.4, 0.8)
        board.castsShadow = true
        root.addChildNode(board)
        for i in 0..<4 {
            let peg = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 0.1))
            peg.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.55)
            peg.eulerAngles.x = .pi / 2
            peg.position = p + SCNVector3(-2.25 + Float(i) * 0.2, 1.45, 0.88)
            root.addChildNode(peg)
            let loop = SCNNode(geometry: SCNTorus(ringRadius: 0.08, pipeRadius: 0.015))
            loop.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.75)
            loop.position = peg.position + SCNVector3(0, -0.15, 0.02)
            root.addChildNode(loop)
        }
    }

    /// Soft Juan foal blanket fold
    private static func addJuanFoalBlanket(to root: SCNNode, at p: SCNVector3) {
        for i in 0..<3 {
            let fold = SCNNode(geometry: SCNBox(width: 0.7, height: 0.08, length: 0.5, chamferRadius: 0.03))
            fold.geometry?.firstMaterial = Materials3D.satin(
                [RanchPalette.cream, RanchPalette.sage, RanchPalette.ochre][i],
                roughness: 0.8
            )
            fold.position = p + SCNVector3(0.8, 0.15 + Float(i) * 0.1, -2.0)
            fold.eulerAngles.y = Float(i) * 0.08
            fold.castsShadow = true
            root.addChildNode(fold)
        }
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.97
        let pad = SCNNode(geometry: SCNCylinder(radius: 0.9, height: 0.03))
        pad.geometry?.firstMaterial = dirt
        pad.position = p + SCNVector3(0.8, 0.015, -2.0)
        root.addChildNode(pad)
    }

    /// Soft lawn wheelbarrow
    private static func addLawnWheelbarrow(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        let tub = SCNNode(geometry: SCNBox(width: 0.85, height: 0.32, length: 0.5, chamferRadius: 0.04))
        tub.geometry?.firstMaterial = wood
        tub.position = p + SCNVector3(-1.0, 0.35, -0.5)
        tub.eulerAngles.x = -0.12
        tub.castsShadow = true
        root.addChildNode(tub)
        let wheel = SCNNode(geometry: SCNTorus(ringRadius: 0.2, pipeRadius: 0.035))
        wheel.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.5)
        wheel.eulerAngles.y = .pi / 2
        wheel.position = p + SCNVector3(-1.5, 0.22, -0.5)
        root.addChildNode(wheel)
        let handle = SCNNode(geometry: SCNCylinder(radius: 0.025, height: 0.85))
        handle.geometry?.firstMaterial = wood
        handle.eulerAngles.z = .pi / 2
        handle.position = p + SCNVector3(-0.45, 0.5, -0.5)
        root.addChildNode(handle)
    }

    /// Soft cave glow fungus (B111 densify)
    private static func addCaveGlowFungus(to root: SCNNode, at p: SCNVector3) {
        for i in 0..<6 {
            let stem = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 0.12))
            stem.geometry?.firstMaterial = Materials3D.matte(RanchPalette.cream, roughness: 0.9)
            stem.position = p + SCNVector3(4.8 + Float(i) * 0.25, 0.08, -2.8 + Float(i % 2) * 0.3)
            root.addChildNode(stem)
            let cap = SCNNode(geometry: SCNSphere(radius: 0.09))
            cap.geometry?.firstMaterial = Materials3D.satin(RanchPalette.sage, roughness: 0.45)
            cap.position = stem.position + SCNVector3(0, 0.1, 0)
            cap.scale = SCNVector3(1.4, 0.55, 1.4)
            cap.castsShadow = true
            root.addChildNode(cap)
        }
    }

    /// Soft Abby dressage center X marker
    private static func addAbbyCenterMarker(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        for ang in [0.0, Float.pi / 2] as [Float] {
            let bar = SCNNode(geometry: SCNBox(width: 1.2, height: 0.06, length: 0.12, chamferRadius: 0.02))
            bar.geometry?.firstMaterial = wood
            bar.position = p + SCNVector3(0, 0.05, 0)
            bar.eulerAngles.y = ang
            bar.castsShadow = true
            root.addChildNode(bar)
        }
        let grit = Materials3D.dirt()
        grit.roughness.contents = 0.98
        let pad = SCNNode(geometry: SCNCylinder(radius: 1.0, height: 0.03))
        pad.geometry?.firstMaterial = grit
        pad.position = p + SCNVector3(0, 0.015, 0)
        root.addChildNode(pad)
    }

    /// Soft Olivia alley guide rail
    private static func addOliviaAlleyRail(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for x in [-2.8, 2.8] as [Float] {
            for i in 0..<4 {
                let post = SCNNode(geometry: SCNCylinder(radius: 0.07, height: 0.9))
                post.geometry?.firstMaterial = wood
                post.position = p + SCNVector3(x, 0.45, 3.0 - Float(i) * 1.8)
                post.castsShadow = true
                root.addChildNode(post)
            }
            let rail = SCNNode(geometry: SCNBox(width: 0.08, height: 0.08, length: 5.5, chamferRadius: 0.015))
            rail.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
            rail.position = p + SCNVector3(x, 0.75, 0.3)
            root.addChildNode(rail)
        }
    }

    /// Soft pasture Dutch gate stop pin (B11)
    private static func addPastureDutchStop(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.65)
        let block = SCNNode(geometry: SCNBox(width: 0.22, height: 0.3, length: 0.22, chamferRadius: 0.03))
        block.geometry?.firstMaterial = Materials3D.matte(RanchPalette.stone, roughness: 0.9)
        block.position = p + SCNVector3(-4.0, 0.18, 3.4)
        block.castsShadow = true
        root.addChildNode(block)
        let pin = SCNNode(geometry: SCNCylinder(radius: 0.025, height: 0.55))
        pin.geometry?.firstMaterial = metal
        pin.position = p + SCNVector3(-4.0, 0.5, 3.4)
        root.addChildNode(pin)
        let ring = SCNNode(geometry: SCNTorus(ringRadius: 0.05, pipeRadius: 0.015))
        ring.geometry?.firstMaterial = metal
        ring.position = p + SCNVector3(-4.0, 0.75, 3.4)
        root.addChildNode(ring)
    }

    /// Soft Gary extra bit hooks
    private static func addGaryBitHookExtra(to root: SCNNode, at p: SCNVector3) {
        let board = SCNNode(geometry: SCNBox(width: 0.6, height: 0.35, length: 0.05, chamferRadius: 0.01))
        board.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        board.position = p + SCNVector3(0.5, 1.5, 1.2)
        board.castsShadow = true
        root.addChildNode(board)
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.3, metalness: 0.7)
        for i in 0..<3 {
            let hook = SCNNode(geometry: SCNTorus(ringRadius: 0.045, pipeRadius: 0.012))
            hook.geometry?.firstMaterial = metal
            hook.position = p + SCNVector3(0.35 + Float(i) * 0.15, 1.45, 1.28)
            root.addChildNode(hook)
            let bit = SCNNode(geometry: SCNTorus(ringRadius: 0.07, pipeRadius: 0.012))
            bit.geometry?.firstMaterial = metal
            bit.position = hook.position + SCNVector3(0, -0.12, 0.02)
            root.addChildNode(bit)
        }
    }

    /// Soft Mark pole cup crate
    private static func addMarkPoleCupCrate(to root: SCNNode, at p: SCNVector3) {
        let crate = SCNNode(geometry: SCNBox(width: 0.75, height: 0.4, length: 0.55, chamferRadius: 0.03))
        crate.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        crate.position = p + SCNVector3(0.5, 0.25, -2.5)
        crate.castsShadow = true
        root.addChildNode(crate)
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.55)
        for i in 0..<5 {
            let cup = SCNNode(geometry: SCNBox(width: 0.1, height: 0.07, length: 0.1, chamferRadius: 0.01))
            cup.geometry?.firstMaterial = metal
            cup.position = p + SCNVector3(0.25 + Float(i) * 0.12, 0.5, -2.5)
            root.addChildNode(cup)
        }
    }

    /// Soft Frank seed dibber lean
    private static func addFrankSeedDibber(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let handle = SCNNode(geometry: SCNCylinder(radius: 0.025, height: 0.9))
        handle.geometry?.firstMaterial = wood
        handle.position = p + SCNVector3(0.8, 0.5, 1.2)
        handle.eulerAngles.z = 0.35
        handle.castsShadow = true
        root.addChildNode(handle)
        let tip = SCNNode(geometry: SCNCone(topRadius: 0.01, bottomRadius: 0.04, height: 0.2))
        tip.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.5)
        tip.position = p + SCNVector3(1.0, 0.12, 1.2)
        tip.eulerAngles.z = 0.35
        root.addChildNode(tip)
    }

    /// Soft beach tide rope line
    private static func addBeachTideRope(to root: SCNNode, at p: SCNVector3) {
        for i in 0..<5 {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.06, height: 0.9))
            post.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            post.position = p + SCNVector3(-4.0 + Float(i) * 1.5, 0.45, 4.0)
            post.eulerAngles.z = Float(i % 2) * 0.06 - 0.03
            post.castsShadow = true
            root.addChildNode(post)
            if i < 4 {
                let rope = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 1.4))
                rope.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.85)
                rope.eulerAngles.z = .pi / 2
                rope.position = p + SCNVector3(-3.25 + Float(i) * 1.5, 0.65, 4.0)
                root.addChildNode(rope)
            }
        }
    }

    /// Soft meadow log seat (B13/B14)
    private static func addMeadowLogSeat(to root: SCNNode, at p: SCNVector3) {
        let log = SCNNode(geometry: SCNCylinder(radius: 0.3, height: 1.8))
        log.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        log.eulerAngles.z = .pi / 2
        log.position = p + SCNVector3(-1.5, 0.3, 2.5)
        log.castsShadow = true
        root.addChildNode(log)
        for x in [-0.6, 0.6] as [Float] {
            let stump = SCNNode(geometry: SCNCylinder(radius: 0.25, height: 0.4))
            stump.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
            stump.position = p + SCNVector3(-1.5 + x, 0.2, 2.5)
            root.addChildNode(stump)
        }
    }

    /// Soft forest pine cone pile
    private static func addForestPineConePile(to root: SCNNode, at p: SCNVector3) {
        for i in 0..<8 {
            let cone = SCNNode(geometry: SCNCone(topRadius: 0.02, bottomRadius: 0.08, height: 0.15))
            cone.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            cone.position = p + SCNVector3(-0.5 + Float(i % 4) * 0.2, 0.08, 1.0 + Float(i / 4) * 0.25)
            cone.eulerAngles.z = Float(i) * 0.2
            cone.castsShadow = true
            root.addChildNode(cone)
        }
        let needle = Materials3D.matte(RanchPalette.dirt, roughness: 0.97)
        let pad = SCNNode(geometry: SCNCylinder(radius: 0.7, height: 0.03))
        pad.geometry?.firstMaterial = needle
        pad.position = p + SCNVector3(-0.2, 0.015, 1.1)
        root.addChildNode(pad)
    }

    /// Soft barn aisle broom lean
    private static func addBarnAisleBroom(to root: SCNNode, at p: SCNVector3) {
        let handle = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 1.4))
        handle.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        handle.position = p + SCNVector3(1.8, 0.75, 0.5)
        handle.eulerAngles.z = 0.2
        handle.castsShadow = true
        root.addChildNode(handle)
        let head = SCNNode(geometry: SCNBox(width: 0.4, height: 0.12, length: 0.08, chamferRadius: 0.02))
        head.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.85)
        head.position = p + SCNVector3(1.95, 0.12, 0.5)
        head.eulerAngles.z = 0.2
        root.addChildNode(head)
    }

    /// Soft town cobble patch — rounded stones (B14)
    private static func addTownCobblePatch(to root: SCNNode, at p: SCNVector3) {
        let stone = Materials3D.matte(RanchPalette.stone, roughness: 0.93)
        for i in 0..<10 {
            let rock = SCNNode(geometry: SCNSphere(radius: CGFloat(0.16 + Float(i % 3) * 0.04)))
            rock.geometry?.firstMaterial = stone
            rock.position = p + SCNVector3(1.5 + Float(i % 5) * 0.4, 0.07, -1.5 + Float(i / 5) * 0.45)
            rock.scale = SCNVector3(1.3, 0.4, 1.1)
            rock.castsShadow = true
            root.addChildNode(rock)
        }
    }

    /// Soft Hilary ground line block pair
    private static func addHilaryGroundLineBlock(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for x in [-1.6, 1.6] as [Float] {
            let block = SCNNode(geometry: SCNBox(width: 0.4, height: 0.35, length: 0.4, chamferRadius: 0.04))
            block.geometry?.firstMaterial = wood
            block.position = p + SCNVector3(x, 0.2, -0.5)
            block.castsShadow = true
            root.addChildNode(block)
        }
        let pole = SCNNode(geometry: SCNCylinder(radius: 0.05, height: 3.2))
        pole.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        pole.eulerAngles.z = .pi / 2
        pole.position = p + SCNVector3(0, 0.08, -0.5)
        root.addChildNode(pole)
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.98
        let pad = SCNNode(geometry: SCNCylinder(radius: 1.5, height: 0.03))
        pad.geometry?.firstMaterial = dirt
        pad.position = p + SCNVector3(0, 0.015, -0.5)
        pad.scale = SCNVector3(1.4, 1, 0.8)
        root.addChildNode(pad)
    }

    /// Soft Olivia barrel chock wedges
    private static func addOliviaBarrelChock(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for (x, z) in [(-3.5, 2.0), (3.5, 2.0), (0.0, -3.5)] as [(Float, Float)] {
            for side in [-1.0, 1.0] as [Float] {
                let chock = SCNNode(geometry: SCNBox(width: 0.25, height: 0.18, length: 0.35, chamferRadius: 0.03))
                chock.geometry?.firstMaterial = wood
                chock.position = p + SCNVector3(x + side * 0.55, 0.1, z)
                chock.eulerAngles.z = side * 0.35
                chock.castsShadow = true
                root.addChildNode(chock)
            }
        }
    }

    /// Soft Abby rail flower boxes
    private static func addAbbyRailFlowerBox(to root: SCNNode, at p: SCNVector3) {
        for x in [-5.5, 5.5] as [Float] {
            let box = SCNNode(geometry: SCNBox(width: 0.8, height: 0.3, length: 0.35, chamferRadius: 0.03))
            box.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
            box.position = p + SCNVector3(x, 0.9, 0)
            box.castsShadow = true
            root.addChildNode(box)
            for i in 0..<3 {
                let bloom = SCNNode(geometry: SCNSphere(radius: 0.07))
                bloom.geometry?.firstMaterial = Materials3D.satin(
                    [RanchPalette.terracotta, RanchPalette.cream, RanchPalette.sage][i],
                    roughness: 0.65
                )
                bloom.position = p + SCNVector3(x - 0.2 + Float(i) * 0.2, 1.15, 0)
                root.addChildNode(bloom)
            }
        }
    }

    /// Soft stall hinge strap (B11)
    private static func addStallHingeStrap(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.65)
        for hy: Float in [0.4, 0.9, 1.35] {
            let strap = SCNNode(geometry: SCNBox(width: 0.4, height: 0.07, length: 0.04, chamferRadius: 0.005))
            strap.geometry?.firstMaterial = metal
            strap.position = p + SCNVector3(3.2, hy, -2.4)
            strap.castsShadow = true
            root.addChildNode(strap)
            let pin = SCNNode(geometry: SCNCylinder(radius: 0.025, height: 0.1))
            pin.geometry?.firstMaterial = metal
            pin.eulerAngles.z = .pi / 2
            pin.position = p + SCNVector3(3.0, hy, -2.4)
            root.addChildNode(pin)
        }
    }

    /// Soft wash drain dirt pad (B15)
    private static func addWashDrainPad(to root: SCNNode, at p: SCNVector3) {
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.98
        for i in 0..<5 {
            let pad = SCNNode(geometry: SCNCylinder(radius: CGFloat(0.6 + Float(i % 2) * 0.1), height: 0.03))
            pad.geometry?.firstMaterial = dirt
            pad.position = p + SCNVector3(Float(i) * 0.5 - 1.0, 0.015, 0.5)
            pad.scale = SCNVector3(1.2, 1, 0.9)
            root.addChildNode(pad)
        }
    }

    /// Soft Mary hanging treat bag
    private static func addMaryTreatBag(to root: SCNNode, at p: SCNVector3) {
        let hook = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 0.25))
        hook.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.55)
        hook.position = p + SCNVector3(-1.2, 1.7, 0.3)
        root.addChildNode(hook)
        let bag = SCNNode(geometry: SCNCone(topRadius: 0.05, bottomRadius: 0.18, height: 0.4))
        bag.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.8)
        bag.position = p + SCNVector3(-1.2, 1.4, 0.3)
        bag.castsShadow = true
        root.addChildNode(bag)
        let cinch = SCNNode(geometry: SCNTorus(ringRadius: 0.08, pipeRadius: 0.015))
        cinch.geometry?.firstMaterial = Materials3D.satin(RanchPalette.bark, roughness: 0.7)
        cinch.position = p + SCNVector3(-1.2, 1.55, 0.3)
        root.addChildNode(cinch)
    }

    /// Soft Ray small fitting mirror
    private static func addRayMirrorStandSmall(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let stand = SCNNode(geometry: SCNCylinder(radius: 0.05, height: 1.2))
        stand.geometry?.firstMaterial = wood
        stand.position = p + SCNVector3(0.8, 0.7, 1.2)
        stand.castsShadow = true
        root.addChildNode(stand)
        let base = SCNNode(geometry: SCNCylinder(radius: 0.25, height: 0.08))
        base.geometry?.firstMaterial = wood
        base.position = p + SCNVector3(0.8, 0.06, 1.2)
        root.addChildNode(base)
        let frame = SCNNode(geometry: SCNBox(width: 0.45, height: 0.7, length: 0.06, chamferRadius: 0.015))
        frame.geometry?.firstMaterial = wood
        frame.position = p + SCNVector3(0.8, 1.4, 1.2)
        root.addChildNode(frame)
        let glass = SCNNode(geometry: SCNBox(width: 0.35, height: 0.55, length: 0.02, chamferRadius: 0.01))
        glass.geometry?.firstMaterial = Materials3D.satin(RanchPalette.skyHorizon, roughness: 0.15, metalness: 0.25)
        glass.position = p + SCNVector3(0.8, 1.4, 1.25)
        root.addChildNode(glass)
    }

    /// Soft well cap stones (B14 rounded)
    private static func addWellCapStone(to root: SCNNode, at p: SCNVector3) {
        let stone = Materials3D.matte(RanchPalette.stone, roughness: 0.92)
        for i in 0..<6 {
            let a = Float(i) / 6 * .pi * 2
            let rock = SCNNode(geometry: SCNSphere(radius: CGFloat(0.18 + Float(i % 2) * 0.05)))
            rock.geometry?.firstMaterial = stone
            rock.position = p + SCNVector3(cos(a) * 0.7, 0.9, sin(a) * 0.7)
            rock.scale = SCNVector3(1.2, 0.6, 1.0)
            rock.castsShadow = true
            root.addChildNode(rock)
        }
    }

    /// Soft Bob winner circle flag
    private static func addBobWinnerFlag(to root: SCNNode, at p: SCNVector3) {
        let post = SCNNode(geometry: SCNCylinder(radius: 0.05, height: 2.4))
        post.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        post.position = p + SCNVector3(7.5, 1.2, -6.5)
        post.castsShadow = true
        root.addChildNode(post)
        let flag = SCNNode(geometry: SCNBox(width: 0.7, height: 0.4, length: 0.03, chamferRadius: 0.005))
        flag.geometry?.firstMaterial = Materials3D.satin(RanchPalette.terracotta, roughness: 0.65)
        flag.position = p + SCNVector3(7.9, 2.2, -6.5)
        root.addChildNode(flag)
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.97
        let pad = SCNNode(geometry: SCNCylinder(radius: 0.8, height: 0.03))
        pad.geometry?.firstMaterial = dirt
        pad.position = p + SCNVector3(7.5, 0.015, -6.5)
        root.addChildNode(pad)
    }

    /// Soft Rosa grain scoop bin
    private static func addRosaGrainScoop(to root: SCNNode, at p: SCNVector3) {
        let bin = SCNNode(geometry: SCNBox(width: 0.6, height: 0.4, length: 0.45, chamferRadius: 0.03))
        bin.geometry?.firstMaterial = Materials3D.wood(RanchPalette.ochre)
        bin.position = p + SCNVector3(1.2, 0.25, -0.8)
        bin.castsShadow = true
        root.addChildNode(bin)
        let grain = SCNNode(geometry: SCNBox(width: 0.5, height: 0.1, length: 0.35, chamferRadius: 0.02))
        grain.geometry?.firstMaterial = Materials3D.hay()
        grain.position = p + SCNVector3(1.2, 0.48, -0.8)
        root.addChildNode(grain)
        let scoop = SCNNode(geometry: SCNCylinder(radius: 0.07, height: 0.25))
        scoop.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.5)
        scoop.eulerAngles.z = 0.5
        scoop.position = p + SCNVector3(1.4, 0.55, -0.8)
        root.addChildNode(scoop)
    }

    /// Soft Juan teasing gate leaf (B11)
    private static func addJuanTeasingGate(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        let bark = Materials3D.wood(RanchPalette.bark)
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.55)
        for x in [-1.0, 1.0] as [Float] {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.1, height: 1.5))
            post.geometry?.firstMaterial = bark
            post.position = p + SCNVector3(x + 2.5, 0.75, 3.0)
            post.castsShadow = true
            root.addChildNode(post)
        }
        let leaf = SCNNode()
        let panel = SCNNode(geometry: SCNBox(width: 1.9, height: 1.0, length: 0.08, chamferRadius: 0.02))
        panel.geometry?.firstMaterial = wood
        panel.position = SCNVector3(0.95, 0.55, 0)
        leaf.addChildNode(panel)
        for hy: Float in [0.2, 0.55, 0.95] {
            let hinge = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 0.12))
            hinge.geometry?.firstMaterial = metal
            hinge.eulerAngles.z = .pi / 2
            hinge.position = SCNVector3(0.05, hy, 0)
            leaf.addChildNode(hinge)
        }
        leaf.position = p + SCNVector3(1.5, 0, 3.0)
        leaf.eulerAngles.y = 0.55
        root.addChildNode(leaf)
    }

    /// Soft lawn stepping oval (B14)
    private static func addLawnSteppingOval(to root: SCNNode, at p: SCNVector3) {
        let stone = Materials3D.matte(RanchPalette.stone, roughness: 0.93)
        for i in 0..<8 {
            let a = Float(i) / 8 * .pi * 2
            let rock = SCNNode(geometry: SCNCylinder(radius: CGFloat(0.25 + Float(i % 2) * 0.06), height: 0.08))
            rock.geometry?.firstMaterial = stone
            rock.position = p + SCNVector3(cos(a) * 1.8, 0.04, sin(a) * 1.2 - 0.5)
            rock.scale = SCNVector3(1.3, 1, 0.85)
            rock.castsShadow = true
            root.addChildNode(rock)
        }
    }

    /// Soft orchard prop ladder short
    private static func addOrchardPropLadder(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        for x in [0.0, 0.45] as [Float] {
            let rail = SCNNode(geometry: SCNBox(width: 0.06, height: 1.8, length: 0.06, chamferRadius: 0.01))
            rail.geometry?.firstMaterial = wood
            rail.position = p + SCNVector3(-2.5 + x, 0.85, 0.5)
            rail.eulerAngles.z = -0.25
            rail.castsShadow = true
            root.addChildNode(rail)
        }
        for i in 0..<5 {
            let rung = SCNNode(geometry: SCNBox(width: 0.5, height: 0.05, length: 0.05, chamferRadius: 0.01))
            rung.geometry?.firstMaterial = wood
            rung.position = p + SCNVector3(-2.25, 0.25 + Float(i) * 0.3, 0.5)
            rung.eulerAngles.z = -0.25
            root.addChildNode(rung)
        }
    }

    /// Soft Gary leather roll stack
    private static func addGaryLeatherRoll(to root: SCNNode, at p: SCNVector3) {
        for i in 0..<3 {
            let roll = SCNNode(geometry: SCNCylinder(radius: 0.1, height: 0.45))
            roll.geometry?.firstMaterial = Materials3D.satin(RanchPalette.bark, roughness: 0.7)
            roll.eulerAngles.z = .pi / 2
            roll.position = p + SCNVector3(-0.8, 0.2 + Float(i) * 0.18, -1.2)
            roll.castsShadow = true
            root.addChildNode(roll)
        }
    }

    /// Soft Mark spare standard uprights
    private static func addMarkStandardUpright(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for i in 0..<3 {
            let upright = SCNNode(geometry: SCNBox(width: 0.1, height: 1.5, length: 0.1, chamferRadius: 0.015))
            upright.geometry?.firstMaterial = wood
            upright.position = p + SCNVector3(-2.5 + Float(i) * 0.35, 0.8, 0.5)
            upright.castsShadow = true
            root.addChildNode(upright)
        }
        let rack = SCNNode(geometry: SCNBox(width: 1.2, height: 0.1, length: 0.4, chamferRadius: 0.02))
        rack.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        rack.position = p + SCNVector3(-2.15, 0.1, 0.5)
        root.addChildNode(rack)
    }

    /// Soft Frank hose reel stake
    private static func addFrankHoseReelStake(to root: SCNNode, at p: SCNVector3) {
        let stake = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 0.8))
        stake.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.5)
        stake.position = p + SCNVector3(-1.8, 0.4, 0.5)
        stake.castsShadow = true
        root.addChildNode(stake)
        let reel = SCNNode(geometry: SCNTorus(ringRadius: 0.22, pipeRadius: 0.04))
        reel.geometry?.firstMaterial = Materials3D.satin(RanchPalette.sageDeep, roughness: 0.7)
        reel.eulerAngles.y = .pi / 2
        reel.position = p + SCNVector3(-1.8, 0.55, 0.5)
        root.addChildNode(reel)
    }

    /// Soft cave mouth dirt fan — dry (B15/B111)
    private static func addCaveMouthDirtFan(to root: SCNNode, at p: SCNVector3) {
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.98
        for i in 0..<7 {
            let t = Float(i) / 6
            let pad = SCNNode(geometry: SCNCylinder(radius: CGFloat(0.7 - t * 0.25), height: 0.03))
            pad.geometry?.firstMaterial = dirt
            pad.position = p + SCNVector3(5.0 + t * 1.5, 0.015, -3.0 - t * 0.8)
            pad.scale = SCNVector3(1.3, 1, 0.9)
            root.addChildNode(pad)
        }
    }

    /// Soft Hilary jump wing corner flags
    private static func addHilaryWingFlag(to root: SCNNode, at p: SCNVector3) {
        for x in [-2.8, 2.8] as [Float] {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 1.2))
            post.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            post.position = p + SCNVector3(x, 0.6, 1.5)
            post.castsShadow = true
            root.addChildNode(post)
            let flag = SCNNode(geometry: SCNBox(width: 0.3, height: 0.22, length: 0.02, chamferRadius: 0.005))
            flag.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.65)
            flag.position = post.position + SCNVector3(x > 0 ? 0.18 : -0.18, 0.4, 0)
            root.addChildNode(flag)
        }
    }

    /// Soft Olivia spare cone caddy
    private static func addOliviaConeCaddy(to root: SCNNode, at p: SCNVector3) {
        let caddy = SCNNode(geometry: SCNBox(width: 0.65, height: 0.3, length: 0.45, chamferRadius: 0.03))
        caddy.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        caddy.position = p + SCNVector3(-5.0, 0.18, -4.5)
        caddy.castsShadow = true
        root.addChildNode(caddy)
        for i in 0..<4 {
            let cone = SCNNode(geometry: SCNCone(topRadius: 0.02, bottomRadius: 0.11, height: 0.32))
            cone.geometry?.firstMaterial = Materials3D.satin(RanchPalette.terracotta, roughness: 0.55)
            cone.position = p + SCNVector3(-5.2 + Float(i) * 0.14, 0.45, -4.5)
            root.addChildNode(cone)
        }
    }

    /// Soft pasture shade rail under awning
    private static func addPastureShadeRail(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for x in [-1.2, 1.2] as [Float] {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.08, height: 2.0))
            post.geometry?.firstMaterial = wood
            post.position = p + SCNVector3(x + 3.5, 1.0, -2.0)
            post.castsShadow = true
            root.addChildNode(post)
        }
        let rail = SCNNode(geometry: SCNBox(width: 2.5, height: 0.1, length: 0.1, chamferRadius: 0.02))
        rail.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        rail.position = p + SCNVector3(3.5, 1.9, -2.0)
        root.addChildNode(rail)
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.97
        let pad = SCNNode(geometry: SCNCylinder(radius: 1.6, height: 0.03))
        pad.geometry?.firstMaterial = dirt
        pad.position = p + SCNVector3(3.5, 0.015, -2.0)
        root.addChildNode(pad)
    }

    /// Soft beach kelp treat bucket (B109)
    private static func addBeachKelpBucket(to root: SCNNode, at p: SCNVector3) {
        let bucket = SCNNode(geometry: SCNCylinder(radius: 0.2, height: 0.35))
        bucket.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.45, metalness: 0.5)
        bucket.position = p + SCNVector3(-3.0, 0.2, -1.0)
        bucket.castsShadow = true
        root.addChildNode(bucket)
        for i in 0..<4 {
            let kelp = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 0.3))
            kelp.geometry?.firstMaterial = Materials3D.satin(RanchPalette.sageDeep, roughness: 0.85)
            kelp.position = p + SCNVector3(-3.1 + Float(i) * 0.06, 0.4, -1.0)
            kelp.eulerAngles.z = Float(i) * 0.12 - 0.18
            root.addChildNode(kelp)
        }
    }

    /// Soft town bench armrests
    private static func addTownBenchArm(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        for side in [-1.0, 1.0] as [Float] {
            let arm = SCNNode(geometry: SCNBox(width: 0.1, height: 0.35, length: 0.45, chamferRadius: 0.02))
            arm.geometry?.firstMaterial = wood
            arm.position = p + SCNVector3(side * 4.0 + side * 0.7, 0.65, -2.5)
            arm.castsShadow = true
            root.addChildNode(arm)
        }
    }

    /// Soft Abby dressage judge umbrella
    private static func addDressageJudgeUmbrella(to root: SCNNode, at p: SCNVector3) {
        let pole = SCNNode(geometry: SCNCylinder(radius: 0.035, height: 2.2))
        pole.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.5)
        pole.position = p + SCNVector3(0.5, 1.15, 7.0)
        pole.castsShadow = true
        root.addChildNode(pole)
        let canopy = SCNNode(geometry: SCNCone(topRadius: 0.05, bottomRadius: 1.0, height: 0.3))
        canopy.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.65)
        canopy.position = p + SCNVector3(0.5, 2.35, 7.0)
        root.addChildNode(canopy)
    }

    /// Soft barn Dutch bolt latch (B11)
    private static func addBarnDutchBolt(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.65)
        let plate = SCNNode(geometry: SCNBox(width: 0.18, height: 0.25, length: 0.05, chamferRadius: 0.01))
        plate.geometry?.firstMaterial = metal
        plate.position = p + SCNVector3(-3.0, 1.0, 1.6)
        plate.castsShadow = true
        root.addChildNode(plate)
        let bolt = SCNNode(geometry: SCNCylinder(radius: 0.025, height: 0.35))
        bolt.geometry?.firstMaterial = metal
        bolt.eulerAngles.z = .pi / 2
        bolt.position = p + SCNVector3(-2.85, 1.05, 1.65)
        root.addChildNode(bolt)
        let knob = SCNNode(geometry: SCNSphere(radius: 0.04))
        knob.geometry?.firstMaterial = metal
        knob.position = p + SCNVector3(-2.7, 1.05, 1.65)
        root.addChildNode(knob)
    }

    /// Soft meadow thistle clump (B14 non-block)
    private static func addMeadowThistleClump(to root: SCNNode, at p: SCNVector3) {
        for i in 0..<6 {
            let stem = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 0.55))
            stem.geometry?.firstMaterial = Materials3D.foliage(RanchPalette.sage)
            stem.position = p + SCNVector3(2.0 + Float(i) * 0.2, 0.3, 0.5)
            stem.eulerAngles.z = Float(i) * 0.1 - 0.25
            root.addChildNode(stem)
            let head = SCNNode(geometry: SCNSphere(radius: 0.07))
            head.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.7)
            head.position = stem.position + SCNVector3(0, 0.3, 0)
            head.castsShadow = true
            root.addChildNode(head)
        }
    }

    /// Soft wash saddle soap shelf
    private static func addWashSaddleSoapShelf(to root: SCNNode, at p: SCNVector3) {
        let shelf = SCNNode(geometry: SCNBox(width: 0.55, height: 0.06, length: 0.3, chamferRadius: 0.015))
        shelf.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        shelf.position = p + SCNVector3(1.0, 1.1, 0.3)
        shelf.castsShadow = true
        root.addChildNode(shelf)
        for i in 0..<2 {
            let tin = SCNNode(geometry: SCNCylinder(radius: 0.08, height: 0.07))
            tin.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.5)
            tin.position = p + SCNVector3(0.85 + Float(i) * 0.25, 1.18, 0.3)
            root.addChildNode(tin)
        }
    }

    /// Soft Bob inner rail posts
    private static func addBobInnerRailPost(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for i in 0..<6 {
            let a = Float(i) / 6 * .pi * 2
            let post = SCNNode(geometry: SCNCylinder(radius: 0.08, height: 1.1))
            post.geometry?.firstMaterial = wood
            post.position = p + SCNVector3(cos(a) * 6.5, 0.55, sin(a) * 12.0)
            post.castsShadow = true
            root.addChildNode(post)
        }
    }

    /// Soft forest root knobs (B13/B14)
    private static func addForestRootKnob(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for i in 0..<5 {
            let rootN = SCNNode(geometry: SCNSphere(radius: CGFloat(0.2 + Float(i % 2) * 0.08)))
            rootN.geometry?.firstMaterial = wood
            rootN.position = p + SCNVector3(-2.0 + Float(i) * 0.6, 0.1, -1.0)
            rootN.scale = SCNVector3(1.4, 0.5, 1.0)
            rootN.castsShadow = true
            root.addChildNode(rootN)
        }
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.97
        let pad = SCNNode(geometry: SCNCylinder(radius: 1.5, height: 0.03))
        pad.geometry?.firstMaterial = dirt
        pad.position = p + SCNVector3(-0.8, 0.015, -1.0)
        root.addChildNode(pad)
    }

    /// Soft house porch doormat
    private static func addHousePorchMat(to root: SCNNode, at p: SCNVector3) {
        let mat = SCNNode(geometry: SCNBox(width: 0.9, height: 0.04, length: 0.55, chamferRadius: 0.02))
        mat.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.9)
        mat.position = p + SCNVector3(0, 0.03, 2.8)
        mat.castsShadow = true
        root.addChildNode(mat)
        let border = SCNNode(geometry: SCNBox(width: 0.95, height: 0.02, length: 0.6, chamferRadius: 0.01))
        border.geometry?.firstMaterial = Materials3D.matte(RanchPalette.dirt, roughness: 0.95)
        border.position = p + SCNVector3(0, 0.02, 2.8)
        root.addChildNode(border)
    }

    /// Soft Mary counter jar cluster
    private static func addMaryCounterJar(to root: SCNNode, at p: SCNVector3) {
        for i in 0..<3 {
            let jar = SCNNode(geometry: SCNCylinder(radius: CGFloat(0.08 + Float(i) * 0.02), height: CGFloat(0.2 + Float(i) * 0.05)))
            jar.geometry?.firstMaterial = Materials3D.satin(
                [RanchPalette.cream, RanchPalette.sage, RanchPalette.terracotta][i],
                roughness: 0.4
            )
            jar.position = p + SCNVector3(0.3 + Float(i) * 0.22, 1.15, 0.5)
            jar.castsShadow = true
            root.addChildNode(jar)
        }
    }

    /// Soft Ray boot tray
    private static func addRayBootTray(to root: SCNNode, at p: SCNVector3) {
        let tray = SCNNode(geometry: SCNBox(width: 0.7, height: 0.08, length: 0.45, chamferRadius: 0.02))
        tray.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        tray.position = p + SCNVector3(-1.2, 0.08, 0.8)
        tray.castsShadow = true
        root.addChildNode(tray)
        for i in 0..<2 {
            let boot = SCNNode(geometry: SCNBox(width: 0.18, height: 0.28, length: 0.3, chamferRadius: 0.03))
            boot.geometry?.firstMaterial = Materials3D.satin(RanchPalette.bark, roughness: 0.7)
            boot.position = p + SCNVector3(-1.35 + Float(i) * 0.3, 0.28, 0.8)
            root.addChildNode(boot)
        }
    }

    /// Soft well bucket rest pad — dry (B15)
    private static func addWellBucketRest(to root: SCNNode, at p: SCNVector3) {
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.97
        let pad = SCNNode(geometry: SCNCylinder(radius: 0.7, height: 0.04))
        pad.geometry?.firstMaterial = dirt
        pad.position = p + SCNVector3(1.0, 0.02, 0.5)
        root.addChildNode(pad)
        let block = SCNNode(geometry: SCNBox(width: 0.35, height: 0.2, length: 0.35, chamferRadius: 0.03))
        block.geometry?.firstMaterial = Materials3D.matte(RanchPalette.stone, roughness: 0.9)
        block.position = p + SCNVector3(1.0, 0.15, 0.5)
        block.castsShadow = true
        root.addChildNode(block)
    }

    /// Soft Rosa saddle pad bar
    private static func addRosaSaddlePadBar(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for x in [-0.6, 0.6] as [Float] {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.06, height: 1.3))
            post.geometry?.firstMaterial = wood
            post.position = p + SCNVector3(x - 0.5, 0.65, -1.5)
            post.castsShadow = true
            root.addChildNode(post)
        }
        let bar = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 1.3))
        bar.geometry?.firstMaterial = wood
        bar.eulerAngles.z = .pi / 2
        bar.position = p + SCNVector3(-0.5, 1.2, -1.5)
        root.addChildNode(bar)
        for i in 0..<3 {
            let pad = SCNNode(geometry: SCNBox(width: 0.35, height: 0.55, length: 0.08, chamferRadius: 0.02))
            pad.geometry?.firstMaterial = Materials3D.satin(
                [RanchPalette.sage, RanchPalette.cream, RanchPalette.ochre][i],
                roughness: 0.75
            )
            pad.position = p + SCNVector3(-0.9 + Float(i) * 0.35, 0.9, -1.5)
            root.addChildNode(pad)
        }
    }

    /// Soft Juan stall fan blade
    private static func addJuanStallFan(to root: SCNNode, at p: SCNVector3) {
        let hub = SCNNode(geometry: SCNCylinder(radius: 0.08, height: 0.1))
        hub.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.55)
        hub.position = p + SCNVector3(-1.5, 2.2, 0.5)
        hub.castsShadow = true
        root.addChildNode(hub)
        for i in 0..<4 {
            let a = Float(i) * (.pi / 2)
            let blade = SCNNode(geometry: SCNBox(width: 0.7, height: 0.08, length: 0.15, chamferRadius: 0.02))
            blade.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
            blade.position = p + SCNVector3(-1.5 + cos(a) * 0.35, 2.2, 0.5 + sin(a) * 0.35)
            blade.eulerAngles.y = a
            blade.castsShadow = true
            root.addChildNode(blade)
        }
        let stem = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 0.6))
        stem.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.5)
        stem.position = p + SCNVector3(-1.5, 1.85, 0.5)
        root.addChildNode(stem)
    }

    /// Soft orchard crate lid lean
    private static func addOrchardCrateLid(to root: SCNNode, at p: SCNVector3) {
        let lid = SCNNode(geometry: SCNBox(width: 0.6, height: 0.05, length: 0.5, chamferRadius: 0.015))
        lid.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        lid.position = p + SCNVector3(1.0, 0.35, -1.5)
        lid.eulerAngles.x = -0.5
        lid.castsShadow = true
        root.addChildNode(lid)
        let crate = SCNNode(geometry: SCNBox(width: 0.55, height: 0.35, length: 0.45, chamferRadius: 0.02))
        crate.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        crate.position = p + SCNVector3(1.0, 0.2, -1.5)
        root.addChildNode(crate)
    }

    /// Soft cave torch wall bracket (B111)
    private static func addCaveTorchBracket(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.55)
        let bracket = SCNNode(geometry: SCNBox(width: 0.15, height: 0.25, length: 0.08, chamferRadius: 0.01))
        bracket.geometry?.firstMaterial = metal
        bracket.position = p + SCNVector3(4.2, 1.4, -3.5)
        bracket.castsShadow = true
        root.addChildNode(bracket)
        let torch = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 0.5))
        torch.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        torch.position = p + SCNVector3(4.2, 1.7, -3.35)
        root.addChildNode(torch)
        let flame = SCNNode(geometry: SCNCone(topRadius: 0.015, bottomRadius: 0.07, height: 0.2))
        flame.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.4)
        flame.position = p + SCNVector3(4.2, 2.05, -3.35)
        root.addChildNode(flame)
    }

    /// Soft Abby rail mount block
    private static func addAbbyRailMountBlock(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let block = SCNNode(geometry: SCNBox(width: 0.7, height: 0.5, length: 0.5, chamferRadius: 0.03))
        block.geometry?.firstMaterial = wood
        block.position = p + SCNVector3(-6.0, 0.3, 4.5)
        block.castsShadow = true
        root.addChildNode(block)
        let step = SCNNode(geometry: SCNBox(width: 0.55, height: 0.2, length: 0.4, chamferRadius: 0.02))
        step.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        step.position = p + SCNVector3(-6.0, 0.6, 4.5)
        root.addChildNode(step)
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.97
        let pad = SCNNode(geometry: SCNCylinder(radius: 0.9, height: 0.03))
        pad.geometry?.firstMaterial = dirt
        pad.position = p + SCNVector3(-6.0, 0.015, 4.5)
        root.addChildNode(pad)
    }

    /// Soft Olivia barrel number plates
    private static func addOliviaBarrelNumber(to root: SCNNode, at p: SCNVector3) {
        let marks: [(Float, Float)] = [(-3.5, 2.0), (3.5, 2.0), (0.0, -3.5)]
        for xz in marks {
            let plate = SCNNode(geometry: SCNBox(width: 0.25, height: 0.25, length: 0.04, chamferRadius: 0.01))
            plate.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.55)
            plate.position = p + SCNVector3(xz.0, 0.9, xz.1)
            plate.castsShadow = true
            root.addChildNode(plate)
        }
    }

    /// Soft Hilary brush box stake
    private static func addHilaryBrushStake(to root: SCNNode, at p: SCNVector3) {
        let stake = SCNNode(geometry: SCNCylinder(radius: 0.05, height: 1.0))
        stake.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        stake.position = p + SCNVector3(-3.5, 0.5, 2.5)
        stake.castsShadow = true
        root.addChildNode(stake)
        let tag = SCNNode(geometry: SCNBox(width: 0.2, height: 0.15, length: 0.03, chamferRadius: 0.005))
        tag.geometry?.firstMaterial = Materials3D.matte(RanchPalette.cream, roughness: 0.9)
        tag.position = p + SCNVector3(-3.5, 0.9, 2.55)
        root.addChildNode(tag)
    }

    /// Soft pasture gate drop pin (B11)
    private static func addPastureGatePin(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.65)
        let sleeve = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 0.35))
        sleeve.geometry?.firstMaterial = metal
        sleeve.position = p + SCNVector3(-4.3, 0.9, 3.5)
        sleeve.castsShadow = true
        root.addChildNode(sleeve)
        let pin = SCNNode(geometry: SCNCylinder(radius: 0.025, height: 0.55))
        pin.geometry?.firstMaterial = metal
        pin.position = p + SCNVector3(-4.3, 1.15, 3.5)
        root.addChildNode(pin)
        let ring = SCNNode(geometry: SCNTorus(ringRadius: 0.05, pipeRadius: 0.012))
        ring.geometry?.firstMaterial = metal
        ring.position = p + SCNVector3(-4.3, 1.4, 3.5)
        root.addChildNode(ring)
    }

    /// Soft town planter soil — dry matte (B15)
    private static func addTownPlanterSoil(to root: SCNNode, at p: SCNVector3) {
        let soil = Materials3D.dirt()
        soil.roughness.contents = 0.97
        let pad = SCNNode(geometry: SCNCylinder(radius: 1.0, height: 0.08))
        pad.geometry?.firstMaterial = soil
        pad.position = p + SCNVector3(0, 0.2, -3.5)
        root.addChildNode(pad)
        for i in 0..<5 {
            let a = Float(i) / 5 * .pi * 2
            let bloom = SCNNode(geometry: SCNSphere(radius: 0.08))
            bloom.geometry?.firstMaterial = Materials3D.satin(
                [RanchPalette.terracotta, RanchPalette.cream, RanchPalette.sage][i % 3],
                roughness: 0.65
            )
            bloom.position = p + SCNVector3(cos(a) * 0.5, 0.35, -3.5 + sin(a) * 0.5)
            bloom.castsShadow = true
            root.addChildNode(bloom)
        }
    }

    /// Soft Gary bridle oil bottle
    private static func addGaryBridleOil(to root: SCNNode, at p: SCNVector3) {
        let bottle = SCNNode(geometry: SCNCylinder(radius: 0.06, height: 0.22))
        bottle.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.4)
        bottle.position = p + SCNVector3(1.0, 1.15, -0.3)
        bottle.castsShadow = true
        root.addChildNode(bottle)
        let cork = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 0.04))
        cork.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        cork.position = bottle.position + SCNVector3(0, 0.13, 0)
        root.addChildNode(cork)
        let rag = SCNNode(geometry: SCNBox(width: 0.15, height: 0.04, length: 0.12, chamferRadius: 0.015))
        rag.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.85)
        rag.position = p + SCNVector3(1.2, 1.05, -0.3)
        root.addChildNode(rag)
    }

    /// Soft Mark jump flag bag
    private static func addMarkJumpFlagBag(to root: SCNNode, at p: SCNVector3) {
        let bag = SCNNode(geometry: SCNBox(width: 0.5, height: 0.4, length: 0.35, chamferRadius: 0.03))
        bag.geometry?.firstMaterial = Materials3D.satin(RanchPalette.sage, roughness: 0.75)
        bag.position = p + SCNVector3(1.8, 0.25, 1.2)
        bag.castsShadow = true
        root.addChildNode(bag)
        for i in 0..<3 {
            let stick = SCNNode(geometry: SCNCylinder(radius: 0.015, height: 0.5))
            stick.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            stick.position = p + SCNVector3(1.7 + Float(i) * 0.08, 0.55, 1.2)
            root.addChildNode(stick)
            let flag = SCNNode(geometry: SCNBox(width: 0.12, height: 0.1, length: 0.02, chamferRadius: 0.005))
            flag.geometry?.firstMaterial = Materials3D.satin(RanchPalette.terracotta, roughness: 0.65)
            flag.position = stick.position + SCNVector3(0.08, 0.15, 0)
            root.addChildNode(flag)
        }
    }

    /// Soft Frank cold frame prop stick
    private static func addFrankColdFrameProp(to root: SCNNode, at p: SCNVector3) {
        let prop = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 0.7))
        prop.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        prop.position = p + SCNVector3(2.3, 0.5, 1.5)
        prop.eulerAngles.z = 0.4
        prop.castsShadow = true
        root.addChildNode(prop)
        let notch = SCNNode(geometry: SCNBox(width: 0.12, height: 0.04, length: 0.04, chamferRadius: 0.005))
        notch.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        notch.position = p + SCNVector3(2.5, 0.75, 1.5)
        root.addChildNode(notch)
    }

    /// Soft beach sand bag stack (B15 dry)
    private static func addBeachSandBag(to root: SCNNode, at p: SCNVector3) {
        let sand = Materials3D.matte(RanchPalette.sand, roughness: 0.96)
        for i in 0..<4 {
            let bag = SCNNode(geometry: SCNBox(width: 0.45, height: 0.22, length: 0.3, chamferRadius: 0.05))
            bag.geometry?.firstMaterial = sand
            bag.position = p + SCNVector3(1.5 + Float(i % 2) * 0.4, 0.15 + Float(i / 2) * 0.22, 2.5)
            bag.eulerAngles.y = Float(i) * 0.1
            bag.castsShadow = true
            root.addChildNode(bag)
        }
    }

    /// Soft meadow fence stile steps
    private static func addMeadowFenceStile(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for x in [-0.6, 0.6] as [Float] {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.08, height: 1.4))
            post.geometry?.firstMaterial = wood
            post.position = p + SCNVector3(x + 4.0, 0.7, -1.0)
            post.castsShadow = true
            root.addChildNode(post)
        }
        let ys: [Float] = [0.3, 0.65, 1.0]
        for i in 0..<ys.count {
            let step = SCNNode(geometry: SCNBox(width: CGFloat(1.3 - Float(i) * 0.1), height: 0.08, length: 0.3, chamferRadius: 0.015))
            step.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
            step.position = p + SCNVector3(4.0, ys[i], -1.0 + Float(i) * 0.12)
            root.addChildNode(step)
        }
    }

    /// Soft Abby dressage letter rail mount
    private static func addDressageLetterRail(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for x in [-1.0, 1.0] as [Float] {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.06, height: 0.9))
            post.geometry?.firstMaterial = wood
            post.position = p + SCNVector3(x - 6.5, 0.45, -4.5)
            post.castsShadow = true
            root.addChildNode(post)
        }
        let rail = SCNNode(geometry: SCNBox(width: 2.1, height: 0.08, length: 0.08, chamferRadius: 0.015))
        rail.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        rail.position = p + SCNVector3(-6.5, 0.8, -4.5)
        root.addChildNode(rail)
        let plate = SCNNode(geometry: SCNBox(width: 0.3, height: 0.3, length: 0.04, chamferRadius: 0.01))
        plate.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.55)
        plate.position = p + SCNVector3(-6.5, 0.55, -4.4)
        root.addChildNode(plate)
    }

    /// Soft barn Dutch top bolt (B11)
    private static func addBarnDutchTopBolt(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.65)
        let plate = SCNNode(geometry: SCNBox(width: 0.16, height: 0.2, length: 0.05, chamferRadius: 0.01))
        plate.geometry?.firstMaterial = metal
        plate.position = p + SCNVector3(4.8, 1.7, 4.5)
        plate.castsShadow = true
        root.addChildNode(plate)
        let bolt = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 0.28))
        bolt.geometry?.firstMaterial = metal
        bolt.eulerAngles.z = .pi / 2
        bolt.position = p + SCNVector3(4.65, 1.75, 4.55)
        root.addChildNode(bolt)
    }

    /// Soft forest trail cairn marker
    private static func addForestTrailMarker(to root: SCNNode, at p: SCNVector3) {
        let stone = Materials3D.matte(RanchPalette.stone, roughness: 0.92)
        var y: Float = 0.08
        for (i, r) in [0.22, 0.18, 0.12].enumerated() {
            let rock = SCNNode(geometry: SCNSphere(radius: CGFloat(r)))
            rock.geometry?.firstMaterial = stone
            rock.position = p + SCNVector3(1.5, y, 3.0)
            rock.scale = SCNVector3(1.2, 0.7, 1.0)
            rock.castsShadow = true
            root.addChildNode(rock)
            y += Float(r) * 0.95
        }
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.97
        let pad = SCNNode(geometry: SCNCylinder(radius: 0.7, height: 0.03))
        pad.geometry?.firstMaterial = dirt
        pad.position = p + SCNVector3(1.5, 0.015, 3.0)
        root.addChildNode(pad)
    }

    /// Soft Olivia timing stand cones
    private static func addOliviaTimingCone(to root: SCNNode, at p: SCNVector3) {
        for x in [-0.4, 0.4] as [Float] {
            let cone = SCNNode(geometry: SCNCone(topRadius: 0.02, bottomRadius: 0.12, height: 0.35))
            cone.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.55)
            cone.position = p + SCNVector3(5.0 + x, 0.2, 0.5)
            cone.castsShadow = true
            root.addChildNode(cone)
        }
    }

    /// Soft Hilary spare standard lean
    private static func addHilaryStandardLean(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for i in 0..<2 {
            let upright = SCNNode(geometry: SCNBox(width: 0.1, height: 1.6, length: 0.1, chamferRadius: 0.015))
            upright.geometry?.firstMaterial = wood
            upright.position = p + SCNVector3(5.0 + Float(i) * 0.3, 0.7, -4.0)
            upright.eulerAngles.z = 0.15 + Float(i) * 0.05
            upright.castsShadow = true
            root.addChildNode(upright)
        }
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.97
        let pad = SCNNode(geometry: SCNCylinder(radius: 0.8, height: 0.03))
        pad.geometry?.firstMaterial = dirt
        pad.position = p + SCNVector3(5.15, 0.015, -4.0)
        root.addChildNode(pad)
    }

    /// Soft wash bucket wall hook
    private static func addWashBucketHook(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.6)
        let hook = SCNNode(geometry: SCNTorus(ringRadius: 0.07, pipeRadius: 0.015))
        hook.geometry?.firstMaterial = metal
        hook.position = p + SCNVector3(-1.8, 1.3, 0.3)
        hook.castsShadow = true
        root.addChildNode(hook)
        let bucket = SCNNode(geometry: SCNCylinder(radius: 0.16, height: 0.28))
        bucket.geometry?.firstMaterial = metal
        bucket.position = p + SCNVector3(-1.8, 1.0, 0.3)
        root.addChildNode(bucket)
    }

    /// Soft house sill flower box
    private static func addHouseSillFlowerBox(to root: SCNNode, at p: SCNVector3) {
        let box = SCNNode(geometry: SCNBox(width: 1.0, height: 0.28, length: 0.3, chamferRadius: 0.03))
        box.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        box.position = p + SCNVector3(1.5, 1.4, 2.3)
        box.castsShadow = true
        root.addChildNode(box)
        for i in 0..<4 {
            let bloom = SCNNode(geometry: SCNSphere(radius: 0.07))
            bloom.geometry?.firstMaterial = Materials3D.satin(
                [RanchPalette.terracotta, RanchPalette.cream, RanchPalette.sage, RanchPalette.ochre][i],
                roughness: 0.65
            )
            bloom.position = p + SCNVector3(1.2 + Float(i) * 0.2, 1.6, 2.3)
            root.addChildNode(bloom)
        }
    }

    /// Soft Mary scoop tray
    private static func addMaryScoopTray(to root: SCNNode, at p: SCNVector3) {
        let tray = SCNNode(geometry: SCNBox(width: 0.5, height: 0.06, length: 0.35, chamferRadius: 0.015))
        tray.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        tray.position = p + SCNVector3(-0.8, 1.05, 0.8)
        tray.castsShadow = true
        root.addChildNode(tray)
        let scoop = SCNNode(geometry: SCNCylinder(radius: 0.06, height: 0.2))
        scoop.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.5)
        scoop.eulerAngles.z = 0.6
        scoop.position = p + SCNVector3(-0.7, 1.15, 0.8)
        root.addChildNode(scoop)
    }

    /// Soft Ray scarf wall hooks
    private static func addRayScarfHook(to root: SCNNode, at p: SCNVector3) {
        let board = SCNNode(geometry: SCNBox(width: 0.8, height: 0.2, length: 0.06, chamferRadius: 0.015))
        board.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        board.position = p + SCNVector3(1.5, 1.5, -0.8)
        board.castsShadow = true
        root.addChildNode(board)
        for i in 0..<3 {
            let peg = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 0.1))
            peg.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.55)
            peg.eulerAngles.x = .pi / 2
            peg.position = p + SCNVector3(1.3 + Float(i) * 0.2, 1.45, -0.72)
            root.addChildNode(peg)
            let scarf = SCNNode(geometry: SCNBox(width: 0.12, height: 0.4, length: 0.03, chamferRadius: 0.01))
            scarf.geometry?.firstMaterial = Materials3D.satin(
                [RanchPalette.terracotta, RanchPalette.sage, RanchPalette.ochre][i],
                roughness: 0.7
            )
            scarf.position = peg.position + SCNVector3(0, -0.25, 0.02)
            root.addChildNode(scarf)
        }
    }

    /// Soft well stone lip — rounded (B14)
    private static func addWellStoneLip(to root: SCNNode, at p: SCNVector3) {
        let stone = Materials3D.matte(RanchPalette.stone, roughness: 0.92)
        for i in 0..<8 {
            let a = Float(i) / 8 * .pi * 2
            let rock = SCNNode(geometry: SCNSphere(radius: CGFloat(0.2 + Float(i % 2) * 0.04)))
            rock.geometry?.firstMaterial = stone
            rock.position = p + SCNVector3(cos(a) * 0.95, 0.55, sin(a) * 0.95)
            rock.scale = SCNVector3(1.2, 0.55, 1.0)
            rock.castsShadow = true
            root.addChildNode(rock)
        }
    }

    /// Soft Bob rail tie wraps
    private static func addBobRailTie(to root: SCNNode, at p: SCNVector3) {
        for (x, z) in [(-10.0, 4.0), (10.0, 4.0)] as [(Float, Float)] {
            let wrap = SCNNode(geometry: SCNTorus(ringRadius: 0.12, pipeRadius: 0.03))
            wrap.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.85)
            wrap.position = p + SCNVector3(x, 0.9, z)
            wrap.castsShadow = true
            root.addChildNode(wrap)
        }
    }

    /// Soft Rosa hanging hay net
    private static func addRosaHayNet(to root: SCNNode, at p: SCNVector3) {
        let ring = SCNNode(geometry: SCNTorus(ringRadius: 0.35, pipeRadius: 0.03))
        ring.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.8)
        ring.position = p + SCNVector3(2.2, 1.4, 1.0)
        ring.castsShadow = true
        root.addChildNode(ring)
        let hay = SCNNode(geometry: SCNSphere(radius: 0.3))
        hay.geometry?.firstMaterial = Materials3D.hay()
        hay.position = p + SCNVector3(2.2, 1.2, 1.0)
        hay.scale = SCNVector3(1.0, 1.2, 1.0)
        root.addChildNode(hay)
        let hook = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 0.3))
        hook.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.55)
        hook.position = p + SCNVector3(2.2, 1.7, 1.0)
        root.addChildNode(hook)
    }

    /// Soft Juan water bucket pair
    private static func addJuanWaterBucket(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.55)
        for i in 0..<2 {
            let bucket = SCNNode(geometry: SCNCylinder(radius: 0.18, height: 0.32))
            bucket.geometry?.firstMaterial = metal
            bucket.position = p + SCNVector3(-0.5 + Float(i) * 0.5, 0.2, 1.2)
            bucket.castsShadow = true
            root.addChildNode(bucket)
        }
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.97
        let pad = SCNNode(geometry: SCNCylinder(radius: 0.8, height: 0.03))
        pad.geometry?.firstMaterial = dirt
        pad.position = p + SCNVector3(-0.25, 0.015, 1.2)
        root.addChildNode(pad)
    }

    /// Soft lawn hose coil
    private static func addLawnHoseCoil(to root: SCNNode, at p: SCNVector3) {
        let coil = SCNNode(geometry: SCNTorus(ringRadius: 0.3, pipeRadius: 0.04))
        coil.geometry?.firstMaterial = Materials3D.satin(RanchPalette.sageDeep, roughness: 0.7)
        coil.position = p + SCNVector3(-2.0, 0.12, 1.0)
        coil.eulerAngles.x = .pi / 2
        coil.castsShadow = true
        root.addChildNode(coil)
        let coil2 = SCNNode(geometry: SCNTorus(ringRadius: 0.22, pipeRadius: 0.035))
        coil2.geometry?.firstMaterial = Materials3D.satin(RanchPalette.sageDeep, roughness: 0.7)
        coil2.position = p + SCNVector3(-2.0, 0.18, 1.0)
        coil2.eulerAngles.x = .pi / 2
        root.addChildNode(coil2)
    }

    /// Soft cave rubble fan — dry dirt (B15/B111)
    private static func addCaveRubbleFan(to root: SCNNode, at p: SCNVector3) {
        let stone = Materials3D.matte(RanchPalette.stone, roughness: 0.93)
        for i in 0..<6 {
            let rock = SCNNode(geometry: SCNSphere(radius: CGFloat(0.12 + Float(i % 3) * 0.05)))
            rock.geometry?.firstMaterial = stone
            rock.position = p + SCNVector3(5.5 + Float(i) * 0.3, 0.1, -2.5 - Float(i) * 0.15)
            rock.scale = SCNVector3(1.3, 0.6, 1.1)
            rock.castsShadow = true
            root.addChildNode(rock)
        }
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.98
        let pad = SCNNode(geometry: SCNCylinder(radius: 1.2, height: 0.03))
        pad.geometry?.firstMaterial = dirt
        pad.position = p + SCNVector3(6.2, 0.015, -2.8)
        root.addChildNode(pad)
    }

    /// Soft Abby dressage corner flags
    private static func addAbbyCornerFlag(to root: SCNNode, at p: SCNVector3) {
        for (x, z) in [(-6.5, -4.5), (6.5, -4.5), (-6.5, 4.5), (6.5, 4.5)] as [(Float, Float)] {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 1.1))
            post.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            post.position = p + SCNVector3(x, 0.55, z)
            post.castsShadow = true
            root.addChildNode(post)
            let flag = SCNNode(geometry: SCNBox(width: 0.28, height: 0.2, length: 0.02, chamferRadius: 0.005))
            flag.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.6)
            flag.position = post.position + SCNVector3(0.16, 0.35, 0)
            root.addChildNode(flag)
        }
    }

    /// Soft Olivia alley end posts
    private static func addOliviaAlleyPost(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for x in [-2.8, 2.8] as [Float] {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.1, height: 1.2))
            post.geometry?.firstMaterial = wood
            post.position = p + SCNVector3(x, 0.6, 5.5)
            post.castsShadow = true
            root.addChildNode(post)
            let cap = SCNNode(geometry: SCNSphere(radius: 0.12))
            cap.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
            cap.position = post.position + SCNVector3(0, 0.65, 0)
            root.addChildNode(cap)
        }
    }

    /// Soft stall kickboard bolt (B11)
    private static func addStallKickBolt(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.65)
        for x in [-0.5, 0.5] as [Float] {
            let bolt = SCNNode(geometry: SCNCylinder(radius: 0.025, height: 0.08))
            bolt.geometry?.firstMaterial = metal
            bolt.eulerAngles.x = .pi / 2
            bolt.position = p + SCNVector3(-1.5 + x, 0.45, -1.45)
            bolt.castsShadow = true
            root.addChildNode(bolt)
            let washer = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 0.015))
            washer.geometry?.firstMaterial = metal
            washer.eulerAngles.x = .pi / 2
            washer.position = bolt.position + SCNVector3(0, 0, 0.03)
            root.addChildNode(washer)
        }
    }

    /// Soft Gary extra pad stack
    private static func addGaryPadStackExtra(to root: SCNNode, at p: SCNVector3) {
        for i in 0..<3 {
            let pad = SCNNode(geometry: SCNBox(width: 0.55, height: 0.07, length: 0.45, chamferRadius: 0.025))
            pad.geometry?.firstMaterial = Materials3D.satin(
                [RanchPalette.terracotta, RanchPalette.sage, RanchPalette.cream][i],
                roughness: 0.75
            )
            pad.position = p + SCNVector3(2.0, 0.15 + Float(i) * 0.09, 1.8)
            pad.eulerAngles.y = Float(i) * 0.06
            pad.castsShadow = true
            root.addChildNode(pad)
        }
    }

    /// Soft jump wing base plates
    private static func addJumpWingBase(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for x in [-3.2, 3.2] as [Float] {
            let base = SCNNode(geometry: SCNBox(width: 0.7, height: 0.1, length: 0.5, chamferRadius: 0.03))
            base.geometry?.firstMaterial = wood
            base.position = p + SCNVector3(x, 0.05, -1.0)
            base.castsShadow = true
            root.addChildNode(base)
            let peg = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 0.25))
            peg.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.5)
            peg.position = base.position + SCNVector3(0, 0.15, 0)
            root.addChildNode(peg)
        }
    }

    /// Soft beach sand rake
    private static func addBeachSandRake(to root: SCNNode, at p: SCNVector3) {
        let shaft = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 1.2))
        shaft.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        shaft.position = p + SCNVector3(3.5, 0.35, 1.5)
        shaft.eulerAngles.z = 0.9
        shaft.castsShadow = true
        root.addChildNode(shaft)
        let head = SCNNode(geometry: SCNBox(width: 0.45, height: 0.04, length: 0.08, chamferRadius: 0.01))
        head.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        head.position = shaft.position + SCNVector3(0.4, -0.35, 0)
        root.addChildNode(head)
        for i in 0..<5 {
            let tine = SCNNode(geometry: SCNCylinder(radius: 0.01, height: 0.12))
            tine.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.55)
            tine.position = head.position + SCNVector3(-0.16 + Float(i) * 0.08, -0.08, 0)
            root.addChildNode(tine)
        }
    }

    /// Soft plaza bench armrests
    private static func addPlazaBenchArm(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for x in [-0.7, 0.7] as [Float] {
            let arm = SCNNode(geometry: SCNBox(width: 0.08, height: 0.35, length: 0.45, chamferRadius: 0.02))
            arm.geometry?.firstMaterial = wood
            arm.position = p + SCNVector3(1.5 + x, 0.45, -1.2)
            arm.castsShadow = true
            root.addChildNode(arm)
        }
        let seat = SCNNode(geometry: SCNBox(width: 1.5, height: 0.08, length: 0.5, chamferRadius: 0.02))
        seat.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        seat.position = p + SCNVector3(1.5, 0.3, -1.2)
        root.addChildNode(seat)
    }

    /// Soft orchard auger bit rack
    private static func addOrchardAugerBit(to root: SCNNode, at p: SCNVector3) {
        let stand = SCNNode(geometry: SCNCylinder(radius: 0.05, height: 0.9))
        stand.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.5)
        stand.position = p + SCNVector3(-2.5, 0.45, 2.0)
        stand.castsShadow = true
        root.addChildNode(stand)
        for i in 0..<3 {
            let bit = SCNNode(geometry: SCNCylinder(radius: 0.025, height: 0.55))
            bit.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.65)
            bit.position = stand.position + SCNVector3(-0.15 + Float(i) * 0.15, 0.1, 0.08)
            bit.eulerAngles.x = 0.3
            root.addChildNode(bit)
        }
    }

    /// Soft pasture salt block
    private static func addPastureSaltBlock(to root: SCNNode, at p: SCNVector3) {
        let block = SCNNode(geometry: SCNBox(width: 0.35, height: 0.28, length: 0.35, chamferRadius: 0.04))
        block.geometry?.firstMaterial = Materials3D.matte(RanchPalette.cream, roughness: 0.92)
        block.position = p + SCNVector3(2.5, 0.2, -1.8)
        block.castsShadow = true
        root.addChildNode(block)
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.97
        let pad = SCNNode(geometry: SCNCylinder(radius: 0.5, height: 0.03))
        pad.geometry?.firstMaterial = dirt
        pad.position = p + SCNVector3(2.5, 0.015, -1.8)
        root.addChildNode(pad)
    }

    /// Soft town lamp base rings
    private static func addTownLampBase(to root: SCNNode, at p: SCNVector3) {
        let stone = Materials3D.matte(RanchPalette.stone, roughness: 0.9)
        for x in [-4.0, 4.0] as [Float] {
            let base = SCNNode(geometry: SCNCylinder(radius: 0.22, height: 0.18))
            base.geometry?.firstMaterial = stone
            base.position = p + SCNVector3(x, 0.09, 2.0)
            base.castsShadow = true
            root.addChildNode(base)
            let ring = SCNNode(geometry: SCNTorus(ringRadius: 0.2, pipeRadius: 0.025))
            ring.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.55)
            ring.position = base.position + SCNVector3(0, 0.12, 0)
            root.addChildNode(ring)
        }
    }

    /// Soft wash brush crate
    private static func addWashBrushCrate(to root: SCNNode, at p: SCNVector3) {
        let caddy = SCNNode(geometry: SCNBox(width: 0.4, height: 0.25, length: 0.3, chamferRadius: 0.03))
        caddy.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        caddy.position = p + SCNVector3(-1.2, 0.3, 0.8)
        caddy.castsShadow = true
        root.addChildNode(caddy)
        for i in 0..<3 {
            let brush = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 0.28))
            brush.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            brush.position = caddy.position + SCNVector3(-0.1 + Float(i) * 0.1, 0.2, 0)
            root.addChildNode(brush)
            let bristle = SCNNode(geometry: SCNSphere(radius: 0.045))
            bristle.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.85)
            bristle.position = brush.position + SCNVector3(0, 0.16, 0)
            bristle.scale = SCNVector3(1.0, 0.7, 1.0)
            root.addChildNode(bristle)
        }
    }

    /// Soft forest moss clumps (B15)
    private static func addForestMossClump(to root: SCNNode, at p: SCNVector3) {
        let moss = Materials3D.foliage(RanchPalette.sageDeep)
        moss.roughness.contents = 0.96
        for i in 0..<5 {
            let clump = SCNNode(geometry: SCNSphere(radius: CGFloat(0.15 + Float(i % 2) * 0.05)))
            clump.geometry?.firstMaterial = moss
            clump.position = p + SCNVector3(-3.0 + Float(i) * 0.4, 0.08, 3.5 + Float(i % 3) * 0.2)
            clump.scale = SCNVector3(1.4, 0.45, 1.2)
            clump.castsShadow = true
            root.addChildNode(clump)
        }
    }

    /// Soft race rail end knobs
    private static func addRaceRailEndKnob(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for z in [-8.0, 8.0] as [Float] {
            let cap = SCNNode(geometry: SCNSphere(radius: 0.12))
            cap.geometry?.firstMaterial = wood
            cap.position = p + SCNVector3(12.0, 0.95, z)
            cap.castsShadow = true
            root.addChildNode(cap)
            let post = SCNNode(geometry: SCNCylinder(radius: 0.06, height: 1.0))
            post.geometry?.firstMaterial = wood
            post.position = p + SCNVector3(12.0, 0.5, z)
            root.addChildNode(post)
        }
    }

    /// Soft meadow rose tufts
    private static func addMeadowRoseTuft(to root: SCNNode, at p: SCNVector3) {
        let foliage = Materials3D.foliage(RanchPalette.sage)
        for i in 0..<4 {
            let bush = SCNNode(geometry: SCNSphere(radius: 0.28))
            bush.geometry?.firstMaterial = foliage
            bush.position = p + SCNVector3(-2.0 + Float(i) * 0.9, 0.25, 3.0)
            bush.scale = SCNVector3(1.2, 0.9, 1.1)
            bush.castsShadow = true
            root.addChildNode(bush)
            let bloom = SCNNode(geometry: SCNSphere(radius: 0.06))
            bloom.geometry?.firstMaterial = Materials3D.satin(RanchPalette.terracotta, roughness: 0.7)
            bloom.position = bush.position + SCNVector3(0.12, 0.2, 0.05)
            root.addChildNode(bloom)
        }
    }

    /// Soft porch boot jack
    private static func addPorchBootJack(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let base = SCNNode(geometry: SCNBox(width: 0.35, height: 0.06, length: 0.55, chamferRadius: 0.02))
        base.geometry?.firstMaterial = wood
        base.position = p + SCNVector3(-1.5, 0.05, 1.8)
        base.castsShadow = true
        root.addChildNode(base)
        let wedge = SCNNode(geometry: SCNBox(width: 0.12, height: 0.18, length: 0.25, chamferRadius: 0.02))
        wedge.geometry?.firstMaterial = wood
        wedge.position = base.position + SCNVector3(0, 0.1, -0.1)
        wedge.eulerAngles.x = -0.25
        root.addChildNode(wedge)
    }

    /// Soft Mark dock rope coils
    private static func addMarkDockRope(to root: SCNNode, at p: SCNVector3) {
        for i in 0..<3 {
            let coil = SCNNode(geometry: SCNTorus(ringRadius: 0.22, pipeRadius: 0.035))
            coil.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.75)
            coil.position = p + SCNVector3(1.8, 0.12 + Float(i) * 0.08, -1.2)
            coil.eulerAngles.x = .pi / 2
            coil.castsShadow = true
            root.addChildNode(coil)
        }
    }

    /// Soft dressage letter pegs
    private static func addDressageLetterPeg(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        for (x, z) in [(-5.5, 0.0), (5.5, 0.0), (0.0, -3.8), (0.0, 3.8)] as [(Float, Float)] {
            let peg = SCNNode(geometry: SCNCylinder(radius: 0.05, height: 0.7))
            peg.geometry?.firstMaterial = wood
            peg.position = p + SCNVector3(x, 0.35, z)
            peg.castsShadow = true
            root.addChildNode(peg)
            let plate = SCNNode(geometry: SCNBox(width: 0.22, height: 0.22, length: 0.03, chamferRadius: 0.01))
            plate.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.65)
            plate.position = peg.position + SCNVector3(0, 0.25, 0)
            root.addChildNode(plate)
        }
    }

    /// Soft barrel cone pair
    private static func addBarrelConePair(to root: SCNNode, at p: SCNVector3) {
        for x in [-1.2, 1.2] as [Float] {
            let cone = SCNNode(geometry: SCNCone(topRadius: 0.02, bottomRadius: 0.12, height: 0.4))
            cone.geometry?.firstMaterial = Materials3D.satin(RanchPalette.terracotta, roughness: 0.7)
            cone.position = p + SCNVector3(x, 0.2, -4.5)
            cone.castsShadow = true
            root.addChildNode(cone)
        }
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.97
        let pad = SCNNode(geometry: SCNCylinder(radius: 1.5, height: 0.03))
        pad.geometry?.firstMaterial = dirt
        pad.position = p + SCNVector3(0, 0.015, -4.5)
        root.addChildNode(pad)
    }

    /// Soft barn grain scoop
    private static func addBarnGrainScoop(to root: SCNNode, at p: SCNVector3) {
        let scoop = SCNNode(geometry: SCNBox(width: 0.28, height: 0.08, length: 0.35, chamferRadius: 0.03))
        scoop.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.55)
        scoop.position = p + SCNVector3(1.8, 0.55, -0.8)
        scoop.eulerAngles.x = -0.35
        scoop.castsShadow = true
        root.addChildNode(scoop)
        let handle = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 0.35))
        handle.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        handle.position = scoop.position + SCNVector3(0, 0.05, -0.2)
        handle.eulerAngles.x = 1.0
        root.addChildNode(handle)
    }

    /// Soft beach drift post
    private static func addBeachDriftPost(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let post = SCNNode(geometry: SCNCylinder(radius: 0.1, height: 1.1))
        post.geometry?.firstMaterial = wood
        post.position = p + SCNVector3(-3.5, 0.4, 2.2)
        post.eulerAngles.z = 0.15
        post.castsShadow = true
        root.addChildNode(post)
        let rope = SCNNode(geometry: SCNTorus(ringRadius: 0.14, pipeRadius: 0.02))
        rope.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.8)
        rope.position = post.position + SCNVector3(0, 0.35, 0)
        root.addChildNode(rope)
    }

    /// Soft jump standard wedges
    private static func addJumpStandardWedge(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for x in [-2.8, 2.8] as [Float] {
            let wedge = SCNNode(geometry: SCNBox(width: 0.45, height: 0.18, length: 0.55, chamferRadius: 0.04))
            wedge.geometry?.firstMaterial = wood
            wedge.position = p + SCNVector3(x, 0.1, 1.5)
            wedge.castsShadow = true
            root.addChildNode(wedge)
        }
    }

    /// Soft Gary bridle pegs
    private static func addGaryBridlePeg(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        for i in 0..<4 {
            let peg = SCNNode(geometry: SCNCylinder(radius: 0.025, height: 0.18))
            peg.geometry?.firstMaterial = wood
            peg.eulerAngles.x = .pi / 2
            peg.position = p + SCNVector3(-1.5, 1.2 - Float(i) * 0.22, -0.9)
            peg.castsShadow = true
            root.addChildNode(peg)
        }
    }

    /// Soft plaza cobble fan (B14)
    private static func addPlazaCobbleFan(to root: SCNNode, at p: SCNVector3) {
        let stone = Materials3D.matte(RanchPalette.stone, roughness: 0.93)
        for i in 0..<7 {
            let rock = SCNNode(geometry: SCNSphere(radius: CGFloat(0.1 + Float(i % 3) * 0.04)))
            rock.geometry?.firstMaterial = stone
            rock.position = p + SCNVector3(-1.5 + Float(i) * 0.35, 0.06, 2.5)
            rock.scale = SCNVector3(1.3, 0.45, 1.1)
            rock.castsShadow = true
            root.addChildNode(rock)
        }
    }

    /// Soft Frank trellis stakes
    private static func addFrankTrellisStake(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for i in 0..<3 {
            let stake = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 1.3))
            stake.geometry?.firstMaterial = wood
            stake.position = p + SCNVector3(-1.0 + Float(i) * 0.7, 0.65, -1.5)
            stake.castsShadow = true
            root.addChildNode(stake)
        }
        let cross = SCNNode(geometry: SCNBox(width: 1.6, height: 0.04, length: 0.04, chamferRadius: 0.01))
        cross.geometry?.firstMaterial = wood
        cross.position = p + SCNVector3(-0.3, 1.0, -1.5)
        root.addChildNode(cross)
    }

    /// Soft wash soap tray
    private static func addWashSoapTray(to root: SCNNode, at p: SCNVector3) {
        let dish = SCNNode(geometry: SCNCylinder(radius: 0.12, height: 0.04))
        dish.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.55)
        dish.position = p + SCNVector3(0.8, 0.85, -0.5)
        dish.castsShadow = true
        root.addChildNode(dish)
        let soap = SCNNode(geometry: SCNBox(width: 0.1, height: 0.05, length: 0.07, chamferRadius: 0.015))
        soap.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.7)
        soap.position = dish.position + SCNVector3(0, 0.04, 0)
        root.addChildNode(soap)
    }

    /// Soft pasture rail wedges (B11)
    private static func addPastureRailWedge(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for x in [-4.0, 4.0] as [Float] {
            let wedge = SCNNode(geometry: SCNBox(width: 0.2, height: 0.25, length: 0.35, chamferRadius: 0.03))
            wedge.geometry?.firstMaterial = wood
            wedge.position = p + SCNVector3(x, 0.5, -3.5)
            wedge.castsShadow = true
            root.addChildNode(wedge)
            let bolt = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 0.08))
            bolt.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.6)
            bolt.eulerAngles.x = .pi / 2
            bolt.position = wedge.position + SCNVector3(0, 0, 0.15)
            root.addChildNode(bolt)
        }
    }

    /// Soft town notice board pegs
    private static func addTownNoticePeg(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        for i in 0..<3 {
            let peg = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 0.12))
            peg.geometry?.firstMaterial = wood
            peg.eulerAngles.x = .pi / 2
            peg.position = p + SCNVector3(-0.3 + Float(i) * 0.3, 1.4, 1.55)
            peg.castsShadow = true
            root.addChildNode(peg)
        }
        let board = SCNNode(geometry: SCNBox(width: 1.0, height: 0.7, length: 0.05, chamferRadius: 0.02))
        board.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        board.position = p + SCNVector3(0, 1.2, 1.5)
        root.addChildNode(board)
    }

    /// Soft cave ledge lip (B14/B111)
    private static func addCaveLedgeLip(to root: SCNNode, at p: SCNVector3) {
        let stone = Materials3D.matte(RanchPalette.stone, roughness: 0.94)
        for i in 0..<5 {
            let lip = SCNNode(geometry: SCNSphere(radius: CGFloat(0.18 + Float(i % 2) * 0.06)))
            lip.geometry?.firstMaterial = stone
            lip.position = p + SCNVector3(4.5 + Float(i) * 0.35, 0.7, -1.5)
            lip.scale = SCNVector3(1.4, 0.55, 1.0)
            lip.castsShadow = true
            root.addChildNode(lip)
        }
    }

    /// Soft Abby mount crate
    private static func addAbbyMountCrate(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let block = SCNNode(geometry: SCNBox(width: 0.7, height: 0.45, length: 0.45, chamferRadius: 0.04))
        block.geometry?.firstMaterial = wood
        block.position = p + SCNVector3(-4.5, 0.25, 2.5)
        block.castsShadow = true
        root.addChildNode(block)
        let step = SCNNode(geometry: SCNBox(width: 0.55, height: 0.2, length: 0.35, chamferRadius: 0.03))
        step.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        step.position = block.position + SCNVector3(0, -0.1, 0.35)
        root.addChildNode(step)
    }

    /// Soft Olivia gate cones
    private static func addOliviaGateCone(to root: SCNNode, at p: SCNVector3) {
        for x in [-1.8, 1.8] as [Float] {
            let cone = SCNNode(geometry: SCNCone(topRadius: 0.02, bottomRadius: 0.14, height: 0.45))
            cone.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.7)
            cone.position = p + SCNVector3(x, 0.22, 3.8)
            cone.castsShadow = true
            root.addChildNode(cone)
        }
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.97
        let pad = SCNNode(geometry: SCNCylinder(radius: 2.2, height: 0.03))
        pad.geometry?.firstMaterial = dirt
        pad.position = p + SCNVector3(0, 0.015, 3.8)
        root.addChildNode(pad)
    }

    /// Soft barn Dutch hinge pin pair (B11)
    private static func addBarnDutchPinPair(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.65)
        for y in [0.55, 1.15] as [Float] {
            let pin = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 0.12))
            pin.geometry?.firstMaterial = metal
            pin.position = p + SCNVector3(-2.05, y, -1.4)
            pin.castsShadow = true
            root.addChildNode(pin)
            let strap = SCNNode(geometry: SCNBox(width: 0.08, height: 0.14, length: 0.03, chamferRadius: 0.005))
            strap.geometry?.firstMaterial = metal
            strap.position = pin.position + SCNVector3(0.05, 0, 0)
            root.addChildNode(strap)
        }
    }

    /// Soft Mary spice jars
    private static func addMarySpiceJar(to root: SCNNode, at p: SCNVector3) {
        for i in 0..<3 {
            let jar = SCNNode(geometry: SCNCylinder(radius: 0.07, height: 0.18))
            jar.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.45)
            jar.position = p + SCNVector3(-0.4 + Float(i) * 0.25, 0.85, 0.6)
            jar.castsShadow = true
            root.addChildNode(jar)
            let lid = SCNNode(geometry: SCNCylinder(radius: 0.075, height: 0.03))
            lid.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            lid.position = jar.position + SCNVector3(0, 0.1, 0)
            root.addChildNode(lid)
        }
    }

    /// Soft Ray mirror stand
    private static func addRayMirrorStand(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let stand = SCNNode(geometry: SCNBox(width: 0.5, height: 1.1, length: 0.12, chamferRadius: 0.02))
        stand.geometry?.firstMaterial = wood
        stand.position = p + SCNVector3(1.5, 0.6, -0.8)
        stand.castsShadow = true
        root.addChildNode(stand)
        let glass = SCNNode(geometry: SCNBox(width: 0.38, height: 0.7, length: 0.02, chamferRadius: 0.005))
        glass.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.15, metalness: 0.4)
        glass.position = stand.position + SCNVector3(0, 0.1, 0.07)
        root.addChildNode(glass)
    }

    /// Soft lawn stone bird bath (B14)
    private static func addLawnStoneBath(to root: SCNNode, at p: SCNVector3) {
        let stone = Materials3D.matte(RanchPalette.stone, roughness: 0.92)
        let pedestal = SCNNode(geometry: SCNCylinder(radius: 0.12, height: 0.55))
        pedestal.geometry?.firstMaterial = stone
        pedestal.position = p + SCNVector3(2.2, 0.3, -1.5)
        pedestal.castsShadow = true
        root.addChildNode(pedestal)
        let bowl = SCNNode(geometry: SCNCylinder(radius: 0.35, height: 0.1))
        bowl.geometry?.firstMaterial = stone
        bowl.position = pedestal.position + SCNVector3(0, 0.32, 0)
        root.addChildNode(bowl)
        let water = SCNNode(geometry: SCNCylinder(radius: 0.28, height: 0.03))
        water.geometry?.firstMaterial = Materials3D.water()
        water.position = bowl.position + SCNVector3(0, 0.05, 0)
        root.addChildNode(water)
    }

    /// Soft orchard prop crate
    private static func addOrchardPropCrate(to root: SCNNode, at p: SCNVector3) {
        let crate = SCNNode(geometry: SCNBox(width: 0.55, height: 0.4, length: 0.45, chamferRadius: 0.03))
        crate.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        crate.position = p + SCNVector3(-1.8, 0.25, 1.5)
        crate.castsShadow = true
        root.addChildNode(crate)
        for i in 0..<4 {
            let fruit = SCNNode(geometry: SCNSphere(radius: 0.07))
            fruit.geometry?.firstMaterial = Materials3D.satin(RanchPalette.terracotta, roughness: 0.7)
            fruit.position = crate.position + SCNVector3(-0.12 + Float(i % 2) * 0.2, 0.25, -0.08 + Float(i / 2) * 0.16)
            root.addChildNode(fruit)
        }
    }

    /// Soft well bucket hook
    private static func addWellBucketHook(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.6)
        let arm = SCNNode(geometry: SCNCylinder(radius: 0.025, height: 0.55))
        arm.geometry?.firstMaterial = metal
        arm.eulerAngles.z = .pi / 2
        arm.position = p + SCNVector3(0.4, 1.2, 0)
        arm.castsShadow = true
        root.addChildNode(arm)
        let hook = SCNNode(geometry: SCNTorus(ringRadius: 0.06, pipeRadius: 0.015))
        hook.geometry?.firstMaterial = metal
        hook.position = arm.position + SCNVector3(0.25, -0.05, 0)
        root.addChildNode(hook)
        let bucket = SCNNode(geometry: SCNCylinder(radius: 0.14, height: 0.25))
        bucket.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        bucket.position = hook.position + SCNVector3(0, -0.25, 0)
        root.addChildNode(bucket)
    }

    /// Soft Rosa blanket rail
    private static func addRosaBlanketRail(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let rail = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 1.4))
        rail.geometry?.firstMaterial = wood
        rail.eulerAngles.z = .pi / 2
        rail.position = p + SCNVector3(1.5, 1.1, -0.8)
        rail.castsShadow = true
        root.addChildNode(rail)
        for i in 0..<2 {
            let blanket = SCNNode(geometry: SCNBox(width: 0.55, height: 0.7, length: 0.06, chamferRadius: 0.02))
            blanket.geometry?.firstMaterial = Materials3D.satin(
                [RanchPalette.terracotta, RanchPalette.sage][i], roughness: 0.8
            )
            blanket.position = rail.position + SCNVector3(-0.25 + Float(i) * 0.5, -0.25, 0.05)
            root.addChildNode(blanket)
        }
    }

    /// Soft Juan stall brush rack
    private static func addJuanStallBrush(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        let rack = SCNNode(geometry: SCNBox(width: 0.5, height: 0.08, length: 0.12, chamferRadius: 0.02))
        rack.geometry?.firstMaterial = wood
        rack.position = p + SCNVector3(-1.2, 1.0, 0.9)
        rack.castsShadow = true
        root.addChildNode(rack)
        for i in 0..<3 {
            let brush = SCNNode(geometry: SCNCylinder(radius: 0.025, height: 0.3))
            brush.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            brush.position = rack.position + SCNVector3(-0.15 + Float(i) * 0.15, 0.15, 0)
            root.addChildNode(brush)
        }
    }

    /// Soft porch doormat edge
    private static func addPorchDoormatEdge(to root: SCNNode, at p: SCNVector3) {
        let mat = SCNNode(geometry: SCNBox(width: 0.9, height: 0.03, length: 0.5, chamferRadius: 0.01))
        mat.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.9)
        mat.position = p + SCNVector3(0, 0.02, 2.0)
        mat.castsShadow = true
        root.addChildNode(mat)
        let border = SCNNode(geometry: SCNBox(width: 0.95, height: 0.02, length: 0.55, chamferRadius: 0.01))
        border.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.85)
        border.position = mat.position + SCNVector3(0, -0.005, 0)
        root.addChildNode(border)
    }

    /// Soft beach kelp crate (B108/B110)
    private static func addBeachKelpCrate(to root: SCNNode, at p: SCNVector3) {
        let crate = SCNNode(geometry: SCNBox(width: 0.6, height: 0.35, length: 0.45, chamferRadius: 0.03))
        crate.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        crate.position = p + SCNVector3(2.5, 0.2, -1.5)
        crate.castsShadow = true
        root.addChildNode(crate)
        for i in 0..<5 {
            let kelp = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 0.4))
            kelp.geometry?.firstMaterial = Materials3D.foliage(RanchPalette.sageDeep)
            kelp.position = crate.position + SCNVector3(-0.15 + Float(i) * 0.08, 0.3, 0)
            kelp.eulerAngles.z = Float(i) * 0.1 - 0.2
            root.addChildNode(kelp)
        }
    }

    /// Soft jump flower tubs
    private static func addJumpFlowerTub(to root: SCNNode, at p: SCNVector3) {
        for x in [-3.5, 3.5] as [Float] {
            let tub = SCNNode(geometry: SCNCylinder(radius: 0.28, height: 0.35))
            tub.geometry?.firstMaterial = Materials3D.satin(RanchPalette.terracotta, roughness: 0.75)
            tub.position = p + SCNVector3(x, 0.2, -2.0)
            tub.castsShadow = true
            root.addChildNode(tub)
            let blooms = SCNNode(geometry: SCNSphere(radius: 0.22))
            blooms.geometry?.firstMaterial = Materials3D.foliage(RanchPalette.sage)
            blooms.position = tub.position + SCNVector3(0, 0.28, 0)
            blooms.scale = SCNVector3(1.1, 0.7, 1.1)
            root.addChildNode(blooms)
        }
    }

    /// Soft race winner plaque post
    private static func addRaceWinnerPlaque(to root: SCNNode, at p: SCNVector3) {
        let post = SCNNode(geometry: SCNCylinder(radius: 0.06, height: 1.3))
        post.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        post.position = p + SCNVector3(-10.0, 0.65, 0)
        post.castsShadow = true
        root.addChildNode(post)
        let plaque = SCNNode(geometry: SCNBox(width: 0.45, height: 0.3, length: 0.04, chamferRadius: 0.01))
        plaque.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.45, metalness: 0.35)
        plaque.position = post.position + SCNVector3(0, 0.35, 0.05)
        root.addChildNode(plaque)
    }

    /// Soft Gary saddle soap tin
    private static func addGarySoapTin(to root: SCNNode, at p: SCNVector3) {
        let tin = SCNNode(geometry: SCNCylinder(radius: 0.08, height: 0.06))
        tin.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.55)
        tin.position = p + SCNVector3(0.8, 0.9, 0.5)
        tin.castsShadow = true
        root.addChildNode(tin)
        let lid = SCNNode(geometry: SCNCylinder(radius: 0.085, height: 0.02))
        lid.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.5, metalness: 0.4)
        lid.position = tin.position + SCNVector3(0, 0.04, 0)
        root.addChildNode(lid)
    }

    /// Soft plaza shade poles
    private static func addPlazaShadePole(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for x in [-2.5, 2.5] as [Float] {
            let pole = SCNNode(geometry: SCNCylinder(radius: 0.07, height: 2.4))
            pole.geometry?.firstMaterial = wood
            pole.position = p + SCNVector3(x, 1.2, -2.0)
            pole.castsShadow = true
            root.addChildNode(pole)
        }
        let beam = SCNNode(geometry: SCNBox(width: 5.2, height: 0.1, length: 0.12, chamferRadius: 0.02))
        beam.geometry?.firstMaterial = wood
        beam.position = p + SCNVector3(0, 2.3, -2.0)
        root.addChildNode(beam)
    }

    /// Soft forest pinecone fan (B14)
    private static func addForestPineConeFan(to root: SCNNode, at p: SCNVector3) {
        let bark = Materials3D.wood(RanchPalette.bark)
        for i in 0..<6 {
            let cone = SCNNode(geometry: SCNSphere(radius: 0.08))
            cone.geometry?.firstMaterial = bark
            cone.position = p + SCNVector3(-4.0 + Float(i) * 0.35, 0.08, 2.0 + Float(i % 2) * 0.2)
            cone.scale = SCNVector3(0.8, 1.2, 0.8)
            cone.castsShadow = true
            root.addChildNode(cone)
        }
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.97
        let pad = SCNNode(geometry: SCNCylinder(radius: 1.1, height: 0.03))
        pad.geometry?.firstMaterial = dirt
        pad.position = p + SCNVector3(-3.2, 0.015, 2.1)
        root.addChildNode(pad)
    }

    /// Soft wash scrape grid
    private static func addWashScrapeGrid(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.55)
        let grid = SCNNode(geometry: SCNBox(width: 0.55, height: 0.04, length: 0.4, chamferRadius: 0.01))
        grid.geometry?.firstMaterial = metal
        grid.position = p + SCNVector3(-0.8, 0.05, 1.2)
        grid.castsShadow = true
        root.addChildNode(grid)
        for i in 0..<4 {
            let bar = SCNNode(geometry: SCNBox(width: 0.5, height: 0.02, length: 0.03, chamferRadius: 0.005))
            bar.geometry?.firstMaterial = metal
            bar.position = grid.position + SCNVector3(0, 0.03, -0.12 + Float(i) * 0.08)
            root.addChildNode(bar)
        }
    }

    /// Soft pasture mineral tub
    private static func addPastureMineralTub(to root: SCNNode, at p: SCNVector3) {
        let tub = SCNNode(geometry: SCNCylinder(radius: 0.35, height: 0.3))
        tub.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.45, metalness: 0.4)
        tub.position = p + SCNVector3(-2.8, 0.2, 2.0)
        tub.castsShadow = true
        root.addChildNode(tub)
        let fill = SCNNode(geometry: SCNCylinder(radius: 0.28, height: 0.08))
        fill.geometry?.firstMaterial = Materials3D.matte(RanchPalette.cream, roughness: 0.92)
        fill.position = tub.position + SCNVector3(0, 0.12, 0)
        root.addChildNode(fill)
    }

    /// Soft town curb stones (B14)
    private static func addTownCurbStone(to root: SCNNode, at p: SCNVector3) {
        let stone = Materials3D.matte(RanchPalette.stone, roughness: 0.93)
        for i in 0..<6 {
            let curb = SCNNode(geometry: SCNSphere(radius: 0.14))
            curb.geometry?.firstMaterial = stone
            curb.position = p + SCNVector3(-3.0 + Float(i) * 0.55, 0.1, -2.2)
            curb.scale = SCNVector3(1.5, 0.55, 1.0)
            curb.castsShadow = true
            root.addChildNode(curb)
        }
    }

    /// Soft Abby letter stakes
    private static func addAbbyLetterStake(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        for (x, z) in [(-7.0, -2.0), (7.0, -2.0), (-7.0, 2.0), (7.0, 2.0)] as [(Float, Float)] {
            let stake = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 0.85))
            stake.geometry?.firstMaterial = wood
            stake.position = p + SCNVector3(x, 0.42, z)
            stake.castsShadow = true
            root.addChildNode(stake)
            let plate = SCNNode(geometry: SCNBox(width: 0.2, height: 0.2, length: 0.03, chamferRadius: 0.01))
            plate.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.65)
            plate.position = stake.position + SCNVector3(0, 0.3, 0)
            root.addChildNode(plate)
        }
    }

    /// Soft Olivia chute rails
    private static func addOliviaChuteRail(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for x in [-1.5, 1.5] as [Float] {
            let rail = SCNNode(geometry: SCNBox(width: 0.1, height: 0.9, length: 2.2, chamferRadius: 0.02))
            rail.geometry?.firstMaterial = wood
            rail.position = p + SCNVector3(x, 0.5, -5.5)
            rail.castsShadow = true
            root.addChildNode(rail)
        }
    }

    /// Soft barn hay twine spool
    private static func addBarnHayTwine(to root: SCNNode, at p: SCNVector3) {
        let spool = SCNNode(geometry: SCNTorus(ringRadius: 0.12, pipeRadius: 0.04))
        spool.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.8)
        spool.position = p + SCNVector3(2.0, 0.9, -1.0)
        spool.eulerAngles.x = .pi / 2
        spool.castsShadow = true
        root.addChildNode(spool)
        let peg = SCNNode(geometry: SCNCylinder(radius: 0.025, height: 0.2))
        peg.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        peg.eulerAngles.x = .pi / 2
        peg.position = spool.position
        root.addChildNode(peg)
    }

    /// Soft Mark scuba gear crate (B108)
    private static func addMarkScubaCrate(to root: SCNNode, at p: SCNVector3) {
        let crate = SCNNode(geometry: SCNBox(width: 0.7, height: 0.45, length: 0.5, chamferRadius: 0.03))
        crate.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        crate.position = p + SCNVector3(-1.5, 0.25, 1.2)
        crate.castsShadow = true
        root.addChildNode(crate)
        let tank = SCNNode(geometry: SCNCylinder(radius: 0.1, height: 0.55))
        tank.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.6)
        tank.position = crate.position + SCNVector3(0, 0.4, 0)
        tank.eulerAngles.z = 0.4
        root.addChildNode(tank)
    }

    /// Soft Abby dressage sand drag
    private static func addAbbySandDrag(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let beam = SCNNode(geometry: SCNBox(width: 1.6, height: 0.08, length: 0.12, chamferRadius: 0.02))
        beam.geometry?.firstMaterial = wood
        beam.position = p + SCNVector3(3.5, 0.12, 3.0)
        beam.castsShadow = true
        root.addChildNode(beam)
        for i in 0..<5 {
            let tine = SCNNode(geometry: SCNCylinder(radius: 0.015, height: 0.2))
            tine.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.55)
            tine.position = beam.position + SCNVector3(-0.6 + Float(i) * 0.3, -0.12, 0)
            root.addChildNode(tine)
        }
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.97
        let pad = SCNNode(geometry: SCNCylinder(radius: 1.0, height: 0.03))
        pad.geometry?.firstMaterial = dirt
        pad.position = p + SCNVector3(3.5, 0.015, 3.0)
        root.addChildNode(pad)
    }

    /// Soft barrel alley hay bale
    private static func addBarrelHayBale(to root: SCNNode, at p: SCNVector3) {
        let bale = SCNNode(geometry: SCNBox(width: 0.7, height: 0.45, length: 0.5, chamferRadius: 0.06))
        bale.geometry?.firstMaterial = Materials3D.hay()
        bale.position = p + SCNVector3(3.2, 0.25, -2.5)
        bale.castsShadow = true
        root.addChildNode(bale)
        let twine = SCNNode(geometry: SCNTorus(ringRadius: 0.28, pipeRadius: 0.015))
        twine.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.8)
        twine.position = bale.position
        twine.eulerAngles.y = .pi / 2
        root.addChildNode(twine)
    }

    /// Soft stall water cup (B11 adjacent)
    private static func addStallWaterCup(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.55)
        let cup = SCNNode(geometry: SCNCylinder(radius: 0.16, height: 0.22))
        cup.geometry?.firstMaterial = metal
        cup.position = p + SCNVector3(-1.3, 0.85, -0.6)
        cup.castsShadow = true
        root.addChildNode(cup)
        let bracket = SCNNode(geometry: SCNBox(width: 0.08, height: 0.18, length: 0.12, chamferRadius: 0.01))
        bracket.geometry?.firstMaterial = metal
        bracket.position = cup.position + SCNVector3(0.12, 0, 0)
        root.addChildNode(bracket)
    }

    /// Soft wild meadow ferns (B15)
    private static func addWildMeadowFern(to root: SCNNode, at p: SCNVector3) {
        let foliage = Materials3D.foliage(RanchPalette.sageDeep)
        foliage.roughness.contents = 0.96
        for i in 0..<5 {
            let fern = SCNNode(geometry: SCNSphere(radius: CGFloat(0.2 + Float(i % 2) * 0.06)))
            fern.geometry?.firstMaterial = foliage
            fern.position = p + SCNVector3(1.5 + Float(i) * 0.45, 0.2, -2.5)
            fern.scale = SCNVector3(1.1, 1.4, 0.7)
            fern.castsShadow = true
            root.addChildNode(fern)
        }
    }

    /// Soft house window latch (B11 hardware)
    private static func addHouseWindowLatch(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.6)
        for x in [-0.8, 0.8] as [Float] {
            let latch = SCNNode(geometry: SCNBox(width: 0.08, height: 0.04, length: 0.05, chamferRadius: 0.005))
            latch.geometry?.firstMaterial = metal
            latch.position = p + SCNVector3(x, 1.6, 1.55)
            latch.castsShadow = true
            root.addChildNode(latch)
            let knob = SCNNode(geometry: SCNSphere(radius: 0.025))
            knob.geometry?.firstMaterial = metal
            knob.position = latch.position + SCNVector3(0, 0, 0.04)
            root.addChildNode(knob)
        }
    }

    /// Soft Frank compost bin
    private static func addFrankCompostBin(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let bin = SCNNode(geometry: SCNBox(width: 0.9, height: 0.7, length: 0.7, chamferRadius: 0.04))
        bin.geometry?.firstMaterial = wood
        bin.position = p + SCNVector3(2.0, 0.35, -1.8)
        bin.castsShadow = true
        root.addChildNode(bin)
        let fill = SCNNode(geometry: SCNBox(width: 0.75, height: 0.25, length: 0.55, chamferRadius: 0.03))
        fill.geometry?.firstMaterial = Materials3D.dirt()
        fill.geometry?.firstMaterial?.roughness.contents = 0.97
        fill.position = bin.position + SCNVector3(0, 0.3, 0)
        root.addChildNode(fill)
    }

    /// Soft cave torch arm (B111)
    private static func addCaveTorchArm(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.55)
        let arm = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 0.45))
        arm.geometry?.firstMaterial = metal
        arm.eulerAngles.z = .pi / 2
        arm.position = p + SCNVector3(5.0, 1.4, -1.0)
        arm.castsShadow = true
        root.addChildNode(arm)
        let torch = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 0.35))
        torch.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        torch.position = arm.position + SCNVector3(0.2, 0.1, 0)
        root.addChildNode(torch)
        let flame = SCNNode(geometry: SCNSphere(radius: 0.08))
        flame.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.5)
        flame.position = torch.position + SCNVector3(0, 0.22, 0)
        flame.scale = SCNVector3(0.7, 1.3, 0.7)
        root.addChildNode(flame)
    }

    /// Soft lawn cloche frame
    private static func addLawnClocheFrame(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.5)
        let arch = SCNNode(geometry: SCNTorus(ringRadius: 0.35, pipeRadius: 0.02))
        arch.geometry?.firstMaterial = metal
        arch.position = p + SCNVector3(-1.5, 0.35, 1.5)
        arch.eulerAngles.x = .pi / 2
        arch.castsShadow = true
        root.addChildNode(arch)
        for x in [-0.3, 0.3] as [Float] {
            let leg = SCNNode(geometry: SCNCylinder(radius: 0.015, height: 0.4))
            leg.geometry?.firstMaterial = metal
            leg.position = arch.position + SCNVector3(x, -0.15, 0)
            root.addChildNode(leg)
        }
    }

    /// Soft jump wing flags
    private static func addJumpWingFlag(to root: SCNNode, at p: SCNVector3) {
        for x in [-2.5, 2.5] as [Float] {
            let pole = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 1.2))
            pole.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            pole.position = p + SCNVector3(x, 0.6, 0.5)
            pole.castsShadow = true
            root.addChildNode(pole)
            let flag = SCNNode(geometry: SCNBox(width: 0.3, height: 0.22, length: 0.02, chamferRadius: 0.005))
            flag.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.65)
            flag.position = pole.position + SCNVector3(0.18, 0.4, 0)
            root.addChildNode(flag)
        }
    }

    /// Soft race rail brackets (B11)
    private static func addRaceRailBracket(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.6)
        for z in [-6.0, 0.0, 6.0] as [Float] {
            let bracket = SCNNode(geometry: SCNBox(width: 0.12, height: 0.2, length: 0.08, chamferRadius: 0.01))
            bracket.geometry?.firstMaterial = metal
            bracket.position = p + SCNVector3(11.5, 0.7, z)
            bracket.castsShadow = true
            root.addChildNode(bracket)
        }
    }

    /// Soft Gary boot jack
    private static func addGaryBootJack(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let base = SCNNode(geometry: SCNBox(width: 0.3, height: 0.05, length: 0.5, chamferRadius: 0.02))
        base.geometry?.firstMaterial = wood
        base.position = p + SCNVector3(-1.0, 0.04, 1.5)
        base.castsShadow = true
        root.addChildNode(base)
        let wedge = SCNNode(geometry: SCNBox(width: 0.1, height: 0.16, length: 0.22, chamferRadius: 0.02))
        wedge.geometry?.firstMaterial = wood
        wedge.position = base.position + SCNVector3(0, 0.08, -0.08)
        wedge.eulerAngles.x = -0.3
        root.addChildNode(wedge)
    }

    /// Soft plaza fountain rim stones (B14)
    private static func addPlazaFountainRim(to root: SCNNode, at p: SCNVector3) {
        let stone = Materials3D.matte(RanchPalette.stone, roughness: 0.93)
        for i in 0..<8 {
            let angle = Float(i) / 8.0 * Float.pi * 2
            let rock = SCNNode(geometry: SCNSphere(radius: 0.16))
            rock.geometry?.firstMaterial = stone
            rock.position = p + SCNVector3(cos(angle) * 1.4, 0.12, sin(angle) * 1.4 - 0.5)
            rock.scale = SCNVector3(1.3, 0.55, 1.1)
            rock.castsShadow = true
            root.addChildNode(rock)
        }
    }

    /// Soft Rosa feed scoop
    private static func addRosaFeedScoop(to root: SCNNode, at p: SCNVector3) {
        let scoop = SCNNode(geometry: SCNBox(width: 0.25, height: 0.08, length: 0.32, chamferRadius: 0.03))
        scoop.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.5)
        scoop.position = p + SCNVector3(-1.5, 0.7, 1.0)
        scoop.eulerAngles.x = -0.4
        scoop.castsShadow = true
        root.addChildNode(scoop)
        let handle = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 0.3))
        handle.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        handle.position = scoop.position + SCNVector3(0, 0.05, -0.18)
        handle.eulerAngles.x = 1.0
        root.addChildNode(handle)
    }

    /// Soft Juan breeding board
    private static func addJuanBreedBoard(to root: SCNNode, at p: SCNVector3) {
        let board = SCNNode(geometry: SCNBox(width: 0.7, height: 0.9, length: 0.05, chamferRadius: 0.02))
        board.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        board.position = p + SCNVector3(1.8, 1.3, -0.9)
        board.castsShadow = true
        root.addChildNode(board)
        for i in 0..<3 {
            let strip = SCNNode(geometry: SCNBox(width: 0.55, height: 0.08, length: 0.02, chamferRadius: 0.005))
            strip.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.7)
            strip.position = board.position + SCNVector3(0, 0.25 - Float(i) * 0.22, 0.04)
            root.addChildNode(strip)
        }
    }

    /// Soft Mary tin shelf
    private static func addMaryTinShelf(to root: SCNNode, at p: SCNVector3) {
        let shelf = SCNNode(geometry: SCNBox(width: 0.8, height: 0.06, length: 0.3, chamferRadius: 0.015))
        shelf.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        shelf.position = p + SCNVector3(0.5, 1.2, 0.5)
        shelf.castsShadow = true
        root.addChildNode(shelf)
        for i in 0..<3 {
            let tin = SCNNode(geometry: SCNCylinder(radius: 0.07, height: 0.14))
            tin.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.5)
            tin.position = shelf.position + SCNVector3(-0.25 + Float(i) * 0.25, 0.1, 0)
            root.addChildNode(tin)
        }
    }

    /// Soft Ray ribbon spool
    private static func addRayRibbonSpool(to root: SCNNode, at p: SCNVector3) {
        for i in 0..<3 {
            let spool = SCNNode(geometry: SCNTorus(ringRadius: 0.08, pipeRadius: 0.03))
            spool.geometry?.firstMaterial = Materials3D.satin(
                [RanchPalette.terracotta, RanchPalette.sage, RanchPalette.ochre][i], roughness: 0.7
            )
            spool.position = p + SCNVector3(-0.8 + Float(i) * 0.2, 1.0, 0.6)
            spool.eulerAngles.x = .pi / 2
            spool.castsShadow = true
            root.addChildNode(spool)
        }
    }

    /// Soft wash hose bib
    private static func addWashHoseBib(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.6)
        let pipe = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 0.35))
        pipe.geometry?.firstMaterial = metal
        pipe.eulerAngles.z = .pi / 2
        pipe.position = p + SCNVector3(-1.5, 0.9, -0.3)
        pipe.castsShadow = true
        root.addChildNode(pipe)
        let valve = SCNNode(geometry: SCNTorus(ringRadius: 0.05, pipeRadius: 0.015))
        valve.geometry?.firstMaterial = metal
        valve.position = pipe.position + SCNVector3(0.1, 0.05, 0)
        root.addChildNode(valve)
    }

    /// Soft pasture lick holder
    private static func addPastureLickHolder(to root: SCNNode, at p: SCNVector3) {
        let holder = SCNNode(geometry: SCNBox(width: 0.35, height: 0.15, length: 0.35, chamferRadius: 0.03))
        holder.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        holder.position = p + SCNVector3(3.5, 0.2, 1.5)
        holder.castsShadow = true
        root.addChildNode(holder)
        let block = SCNNode(geometry: SCNBox(width: 0.25, height: 0.2, length: 0.25, chamferRadius: 0.03))
        block.geometry?.firstMaterial = Materials3D.matte(RanchPalette.cream, roughness: 0.93)
        block.position = holder.position + SCNVector3(0, 0.15, 0)
        root.addChildNode(block)
    }

    /// Soft orchard bee brick
    private static func addOrchardBeeBrick(to root: SCNNode, at p: SCNVector3) {
        let brick = SCNNode(geometry: SCNBox(width: 0.4, height: 0.25, length: 0.25, chamferRadius: 0.02))
        brick.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        brick.position = p + SCNVector3(2.0, 0.9, -1.5)
        brick.castsShadow = true
        root.addChildNode(brick)
        for i in 0..<6 {
            let hole = SCNNode(geometry: SCNCylinder(radius: 0.015, height: 0.08))
            hole.geometry?.firstMaterial = Materials3D.matte(RanchPalette.bark, roughness: 0.9)
            hole.eulerAngles.x = .pi / 2
            hole.position = brick.position + SCNVector3(-0.12 + Float(i % 3) * 0.12, 0.04 - Float(i / 3) * 0.08, 0.1)
            root.addChildNode(hole)
        }
    }

    /// Soft beach tide marker
    private static func addBeachTideMarker(to root: SCNNode, at p: SCNVector3) {
        let post = SCNNode(geometry: SCNCylinder(radius: 0.06, height: 1.4))
        post.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        post.position = p + SCNVector3(-4.0, 0.5, 0.5)
        post.castsShadow = true
        root.addChildNode(post)
        for i in 0..<3 {
            let mark = SCNNode(geometry: SCNBox(width: 0.18, height: 0.04, length: 0.04, chamferRadius: 0.005))
            mark.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.7)
            mark.position = post.position + SCNVector3(0.08, -0.2 + Float(i) * 0.35, 0)
            root.addChildNode(mark)
        }
    }

    /// Soft Abby judge stool
    private static func addAbbyJudgeStool(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let seat = SCNNode(geometry: SCNCylinder(radius: 0.22, height: 0.06))
        seat.geometry?.firstMaterial = wood
        seat.position = p + SCNVector3(5.5, 0.7, -3.5)
        seat.castsShadow = true
        root.addChildNode(seat)
        let leg = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 0.7))
        leg.geometry?.firstMaterial = wood
        leg.position = seat.position + SCNVector3(0, -0.35, 0)
        root.addChildNode(leg)
        let foot = SCNNode(geometry: SCNCylinder(radius: 0.18, height: 0.04))
        foot.geometry?.firstMaterial = wood
        foot.position = seat.position + SCNVector3(0, -0.68, 0)
        root.addChildNode(foot)
    }

    /// Soft Olivia chute gate pin (B11)
    private static func addOliviaChuteGatePin(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.65)
        for y in [0.4, 0.9] as [Float] {
            let pin = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 0.14))
            pin.geometry?.firstMaterial = metal
            pin.position = p + SCNVector3(-1.55, y, -4.8)
            pin.castsShadow = true
            root.addChildNode(pin)
            let ring = SCNNode(geometry: SCNTorus(ringRadius: 0.04, pipeRadius: 0.01))
            ring.geometry?.firstMaterial = metal
            ring.position = pin.position + SCNVector3(0.05, 0, 0)
            root.addChildNode(ring)
        }
    }

    /// Soft barn Dutch latch knob (B11)
    private static func addBarnDutchLatchKnob(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.6)
        let plate = SCNNode(geometry: SCNBox(width: 0.1, height: 0.18, length: 0.04, chamferRadius: 0.01))
        plate.geometry?.firstMaterial = metal
        plate.position = p + SCNVector3(-1.6, 1.0, -1.35)
        plate.castsShadow = true
        root.addChildNode(plate)
        let knob = SCNNode(geometry: SCNSphere(radius: 0.04))
        knob.geometry?.firstMaterial = metal
        knob.position = plate.position + SCNVector3(0, 0, 0.05)
        root.addChildNode(knob)
    }

    /// Soft town lamp wick glow
    private static func addTownLampWick(to root: SCNNode, at p: SCNVector3) {
        for x in [-3.5, 3.5] as [Float] {
            let globe = SCNNode(geometry: SCNSphere(radius: 0.12))
            globe.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.35)
            globe.position = p + SCNVector3(x, 2.4, 1.5)
            globe.castsShadow = true
            root.addChildNode(globe)
            let wick = SCNNode(geometry: SCNCylinder(radius: 0.015, height: 0.08))
            wick.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.6)
            wick.position = globe.position + SCNVector3(0, -0.02, 0)
            root.addChildNode(wick)
        }
    }

    /// Soft forest root knoll (B14/B15)
    private static func addForestRootKnoll(to root: SCNNode, at p: SCNVector3) {
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.97
        let knoll = SCNNode(geometry: SCNSphere(radius: 0.55))
        knoll.geometry?.firstMaterial = dirt
        knoll.position = p + SCNVector3(-2.5, 0.15, -3.0)
        knoll.scale = SCNVector3(1.6, 0.4, 1.3)
        knoll.castsShadow = true
        root.addChildNode(knoll)
        let rootWood = Materials3D.wood(RanchPalette.bark)
        for i in 0..<4 {
            let rootNode = SCNNode(geometry: SCNCylinder(radius: 0.05, height: 0.7))
            rootNode.geometry?.firstMaterial = rootWood
            rootNode.position = knoll.position + SCNVector3(-0.4 + Float(i) * 0.25, 0.05, 0.3)
            rootNode.eulerAngles.z = 1.1
            rootNode.eulerAngles.y = Float(i) * 0.4
            root.addChildNode(rootNode)
        }
    }

    /// Soft well crank handle
    private static func addWellCrankHandle(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let crank = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 0.45))
        crank.geometry?.firstMaterial = wood
        crank.eulerAngles.z = .pi / 2
        crank.position = p + SCNVector3(0.7, 1.1, 0.2)
        crank.castsShadow = true
        root.addChildNode(crank)
        let grip = SCNNode(geometry: SCNCylinder(radius: 0.035, height: 0.2))
        grip.geometry?.firstMaterial = wood
        grip.position = crank.position + SCNVector3(0.2, 0.1, 0)
        root.addChildNode(grip)
    }

    /// Soft Mark dive fin / mask rack (B108)
    private static func addMarkFinMask(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        let rack = SCNNode(geometry: SCNBox(width: 0.6, height: 0.08, length: 0.15, chamferRadius: 0.02))
        rack.geometry?.firstMaterial = wood
        rack.position = p + SCNVector3(1.2, 1.1, 0.8)
        rack.castsShadow = true
        root.addChildNode(rack)
        for i in 0..<2 {
            let fin = SCNNode(geometry: SCNBox(width: 0.18, height: 0.45, length: 0.04, chamferRadius: 0.02))
            fin.geometry?.firstMaterial = Materials3D.satin(RanchPalette.sageDeep, roughness: 0.65)
            fin.position = rack.position + SCNVector3(-0.15 + Float(i) * 0.3, -0.2, 0)
            root.addChildNode(fin)
        }
        let mask = SCNNode(geometry: SCNTorus(ringRadius: 0.1, pipeRadius: 0.025))
        mask.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.3)
        mask.position = rack.position + SCNVector3(0, 0.15, 0)
        root.addChildNode(mask)
    }

    /// Soft Frank trellis ties
    private static func addFrankTrellisTie(to root: SCNNode, at p: SCNVector3) {
        for i in 0..<4 {
            let tie = SCNNode(geometry: SCNTorus(ringRadius: 0.04, pipeRadius: 0.01))
            tie.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.8)
            tie.position = p + SCNVector3(-0.8 + Float(i) * 0.5, 0.9, -1.5)
            tie.castsShadow = true
            root.addChildNode(tie)
        }
    }

    /// Soft jump rail cups
    private static func addJumpRailCup(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for x in [-2.2, 2.2] as [Float] {
            let cup = SCNNode(geometry: SCNBox(width: 0.12, height: 0.18, length: 0.1, chamferRadius: 0.02))
            cup.geometry?.firstMaterial = wood
            cup.position = p + SCNVector3(x, 0.85, 0)
            cup.castsShadow = true
            root.addChildNode(cup)
            let pin = SCNNode(geometry: SCNCylinder(radius: 0.015, height: 0.12))
            pin.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.6)
            pin.position = cup.position + SCNVector3(0, 0.12, 0)
            root.addChildNode(pin)
        }
    }

    /// Soft race start bell
    private static func addRaceStartBell(to root: SCNNode, at p: SCNVector3) {
        let post = SCNNode(geometry: SCNCylinder(radius: 0.05, height: 1.5))
        post.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        post.position = p + SCNVector3(-11.0, 0.75, -3.0)
        post.castsShadow = true
        root.addChildNode(post)
        let bell = SCNNode(geometry: SCNSphere(radius: 0.14))
        bell.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.35, metalness: 0.55)
        bell.position = post.position + SCNVector3(0, 0.7, 0)
        bell.scale = SCNVector3(1.0, 0.85, 1.0)
        root.addChildNode(bell)
    }

    /// Soft Gary pad roll
    private static func addGaryPadRoll(to root: SCNNode, at p: SCNVector3) {
        let roll = SCNNode(geometry: SCNCylinder(radius: 0.14, height: 0.55))
        roll.geometry?.firstMaterial = Materials3D.satin(RanchPalette.sage, roughness: 0.75)
        roll.eulerAngles.z = .pi / 2
        roll.position = p + SCNVector3(1.5, 0.35, 1.2)
        roll.castsShadow = true
        root.addChildNode(roll)
        let strap = SCNNode(geometry: SCNTorus(ringRadius: 0.15, pipeRadius: 0.015))
        strap.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.7)
        strap.position = roll.position
        strap.eulerAngles.y = .pi / 2
        root.addChildNode(strap)
    }

    /// Soft plaza bench slats
    private static func addPlazaBenchSlat(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        for i in 0..<4 {
            let slat = SCNNode(geometry: SCNBox(width: 1.4, height: 0.04, length: 0.1, chamferRadius: 0.01))
            slat.geometry?.firstMaterial = wood
            slat.position = p + SCNVector3(-1.5, 0.42, -1.5 + Float(i) * 0.12)
            slat.castsShadow = true
            root.addChildNode(slat)
        }
        for x in [-0.6, 0.6] as [Float] {
            let leg = SCNNode(geometry: SCNBox(width: 0.08, height: 0.4, length: 0.45, chamferRadius: 0.015))
            leg.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            leg.position = p + SCNVector3(-1.5 + x, 0.2, -1.32)
            root.addChildNode(leg)
        }
    }

    /// Soft wash drain mesh
    private static func addWashDrainMesh(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.55)
        let grate = SCNNode(geometry: SCNCylinder(radius: 0.35, height: 0.04))
        grate.geometry?.firstMaterial = metal
        grate.position = p + SCNVector3(0.2, 0.03, 0.5)
        grate.castsShadow = true
        root.addChildNode(grate)
        for i in 0..<5 {
            let bar = SCNNode(geometry: SCNBox(width: 0.6, height: 0.02, length: 0.03, chamferRadius: 0.005))
            bar.geometry?.firstMaterial = metal
            bar.position = grate.position + SCNVector3(0, 0.025, -0.2 + Float(i) * 0.1)
            root.addChildNode(bar)
        }
    }

    /// Soft pasture hitch ring (B11)
    private static func addPastureHitchRing(to root: SCNNode, at p: SCNVector3) {
        let post = SCNNode(geometry: SCNCylinder(radius: 0.08, height: 1.2))
        post.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        post.position = p + SCNVector3(-3.5, 0.6, -1.0)
        post.castsShadow = true
        root.addChildNode(post)
        let ring = SCNNode(geometry: SCNTorus(ringRadius: 0.08, pipeRadius: 0.015))
        ring.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.65)
        ring.position = post.position + SCNVector3(0.1, 0.35, 0)
        root.addChildNode(ring)
    }

    /// Soft cave drip stones (B14/B111)
    private static func addCaveDripStone(to root: SCNNode, at p: SCNVector3) {
        let stone = Materials3D.matte(RanchPalette.stone, roughness: 0.94)
        for i in 0..<5 {
            let drip = SCNNode(geometry: SCNCone(topRadius: 0.02, bottomRadius: 0.1, height: CGFloat(0.35 + Float(i % 3) * 0.1)))
            drip.geometry?.firstMaterial = stone
            drip.position = p + SCNVector3(5.2 + Float(i) * 0.25, 1.6 - Float(i % 2) * 0.15, -1.2)
            drip.eulerAngles.x = .pi
            drip.castsShadow = true
            root.addChildNode(drip)
        }
    }

    /// Soft lawn stepping disks (B14)
    private static func addLawnStepDisk(to root: SCNNode, at p: SCNVector3) {
        let stone = Materials3D.matte(RanchPalette.stone, roughness: 0.92)
        for i in 0..<5 {
            let disk = SCNNode(geometry: SCNCylinder(radius: CGFloat(0.22 + Float(i % 2) * 0.04), height: 0.05))
            disk.geometry?.firstMaterial = stone
            disk.position = p + SCNVector3(-1.0 + Float(i) * 0.55, 0.03, 0.5 + Float(i % 2) * 0.15)
            disk.castsShadow = true
            root.addChildNode(disk)
        }
    }

    /// Soft Abby arena rail end caps
    private static func addAbbyArenaRailEnd(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for (x, z) in [(-6.8, 0.0), (6.8, 0.0)] as [(Float, Float)] {
            let cap = SCNNode(geometry: SCNSphere(radius: 0.1))
            cap.geometry?.firstMaterial = wood
            cap.position = p + SCNVector3(x, 0.85, z)
            cap.castsShadow = true
            root.addChildNode(cap)
            let post = SCNNode(geometry: SCNCylinder(radius: 0.06, height: 0.9))
            post.geometry?.firstMaterial = wood
            post.position = p + SCNVector3(x, 0.45, z)
            root.addChildNode(post)
        }
    }

    /// Soft Olivia barrel chalk line (dry dirt B15)
    private static func addOliviaBarrelChalkLine(to root: SCNNode, at p: SCNVector3) {
        let chalk = Materials3D.matte(RanchPalette.cream, roughness: 0.95)
        for i in 0..<8 {
            let dash = SCNNode(geometry: SCNBox(width: 0.35, height: 0.02, length: 0.08, chamferRadius: 0.01))
            dash.geometry?.firstMaterial = chalk
            dash.position = p + SCNVector3(-2.8 + Float(i) * 0.7, 0.02, 0)
            dash.castsShadow = true
            root.addChildNode(dash)
        }
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.97
        let pad = SCNNode(geometry: SCNCylinder(radius: 3.2, height: 0.025))
        pad.geometry?.firstMaterial = dirt
        pad.position = p + SCNVector3(0, 0.012, 0)
        root.addChildNode(pad)
    }

    /// Soft barn pitchfork rest
    private static func addBarnPitchforkRest(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let rest = SCNNode(geometry: SCNBox(width: 0.4, height: 0.08, length: 0.15, chamferRadius: 0.02))
        rest.geometry?.firstMaterial = wood
        rest.position = p + SCNVector3(1.5, 1.1, -1.2)
        rest.castsShadow = true
        root.addChildNode(rest)
        let shaft = SCNNode(geometry: SCNCylinder(radius: 0.025, height: 1.3))
        shaft.geometry?.firstMaterial = wood
        shaft.position = rest.position + SCNVector3(0, -0.35, 0.05)
        shaft.eulerAngles.z = 0.15
        root.addChildNode(shaft)
        for i in 0..<4 {
            let tine = SCNNode(geometry: SCNCylinder(radius: 0.01, height: 0.2))
            tine.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.6)
            tine.position = shaft.position + SCNVector3(-0.06 + Float(i) * 0.04, -0.7, 0)
            root.addChildNode(tine)
        }
    }

    /// Soft Mary treat scale
    private static func addMaryTreatScale(to root: SCNNode, at p: SCNVector3) {
        let base = SCNNode(geometry: SCNCylinder(radius: 0.12, height: 0.05))
        base.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.5)
        base.position = p + SCNVector3(-0.6, 0.95, 0.4)
        base.castsShadow = true
        root.addChildNode(base)
        let pan = SCNNode(geometry: SCNCylinder(radius: 0.14, height: 0.03))
        pan.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.45, metalness: 0.4)
        pan.position = base.position + SCNVector3(0, 0.08, 0)
        root.addChildNode(pan)
    }

    /// Soft Ray dress form
    private static func addRayDressForm(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let base = SCNNode(geometry: SCNCylinder(radius: 0.25, height: 0.08))
        base.geometry?.firstMaterial = wood
        base.position = p + SCNVector3(1.2, 0.05, 0.5)
        base.castsShadow = true
        root.addChildNode(base)
        let pole = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 1.4))
        pole.geometry?.firstMaterial = wood
        pole.position = base.position + SCNVector3(0, 0.7, 0)
        root.addChildNode(pole)
        let torso = SCNNode(geometry: SCNBox(width: 0.35, height: 0.5, length: 0.2, chamferRadius: 0.05))
        torso.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.7)
        torso.position = pole.position + SCNVector3(0, 0.55, 0)
        root.addChildNode(torso)
    }

    /// Soft Rosa lead hooks
    private static func addRosaLeadHook(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.6)
        for i in 0..<4 {
            let hook = SCNNode(geometry: SCNTorus(ringRadius: 0.04, pipeRadius: 0.01))
            hook.geometry?.firstMaterial = metal
            hook.position = p + SCNVector3(-1.8, 1.3 - Float(i) * 0.2, 0.5)
            hook.castsShadow = true
            root.addChildNode(hook)
        }
    }

    /// Soft Juan stall name plates
    private static func addJuanNamePlate(to root: SCNNode, at p: SCNVector3) {
        for i in 0..<3 {
            let card = SCNNode(geometry: SCNBox(width: 0.28, height: 0.18, length: 0.03, chamferRadius: 0.01))
            card.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
            card.position = p + SCNVector3(-1.5 + Float(i) * 1.2, 1.5, -0.9)
            card.castsShadow = true
            root.addChildNode(card)
            let clip = SCNNode(geometry: SCNBox(width: 0.08, height: 0.04, length: 0.04, chamferRadius: 0.005))
            clip.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.5)
            clip.position = card.position + SCNVector3(0, 0.1, 0.02)
            root.addChildNode(clip)
        }
    }

    /// Soft house porch bell
    private static func addHousePorchBell(to root: SCNNode, at p: SCNVector3) {
        let bracket = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 0.25))
        bracket.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.55)
        bracket.eulerAngles.z = .pi / 2
        bracket.position = p + SCNVector3(-0.8, 2.0, 1.7)
        bracket.castsShadow = true
        root.addChildNode(bracket)
        let bell = SCNNode(geometry: SCNSphere(radius: 0.08))
        bell.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.4, metalness: 0.5)
        bell.position = bracket.position + SCNVector3(0.1, -0.1, 0)
        bell.scale = SCNVector3(1.0, 0.9, 1.0)
        root.addChildNode(bell)
    }

    /// Soft beach oar bracket
    private static func addBeachOarBracket(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let bracket = SCNNode(geometry: SCNBox(width: 0.5, height: 0.1, length: 0.12, chamferRadius: 0.02))
        bracket.geometry?.firstMaterial = wood
        bracket.position = p + SCNVector3(3.0, 1.0, -2.0)
        bracket.castsShadow = true
        root.addChildNode(bracket)
        for i in 0..<2 {
            let oar = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 1.6))
            oar.geometry?.firstMaterial = wood
            oar.position = bracket.position + SCNVector3(-0.1 + Float(i) * 0.2, -0.3, 0.05)
            oar.eulerAngles.z = 0.3 + Float(i) * 0.1
            root.addChildNode(oar)
            let blade = SCNNode(geometry: SCNBox(width: 0.18, height: 0.4, length: 0.03, chamferRadius: 0.02))
            blade.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
            blade.position = oar.position + SCNVector3(0, -0.85, 0)
            root.addChildNode(blade)
        }
    }

    /// Soft town cobble edge (B14)
    private static func addTownCobbleEdge(to root: SCNNode, at p: SCNVector3) {
        let stone = Materials3D.matte(RanchPalette.stone, roughness: 0.93)
        for i in 0..<7 {
            let rock = SCNNode(geometry: SCNSphere(radius: CGFloat(0.12 + Float(i % 3) * 0.03)))
            rock.geometry?.firstMaterial = stone
            rock.position = p + SCNVector3(-4.0 + Float(i) * 0.5, 0.08, -1.5)
            rock.scale = SCNVector3(1.4, 0.5, 1.1)
            rock.castsShadow = true
            root.addChildNode(rock)
        }
    }

    /// Soft wild meadow thistle
    private static func addWildMeadowThistle(to root: SCNNode, at p: SCNVector3) {
        let foliage = Materials3D.foliage(RanchPalette.sageDeep)
        foliage.roughness.contents = 0.96
        for i in 0..<4 {
            let stem = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 0.55))
            stem.geometry?.firstMaterial = foliage
            stem.position = p + SCNVector3(-1.5 + Float(i) * 0.6, 0.3, 2.0)
            stem.castsShadow = true
            root.addChildNode(stem)
            let bloom = SCNNode(geometry: SCNSphere(radius: 0.07))
            bloom.geometry?.firstMaterial = Materials3D.satin(RanchPalette.terracotta, roughness: 0.7)
            bloom.position = stem.position + SCNVector3(0, 0.3, 0)
            root.addChildNode(bloom)
        }
    }

    /// Soft orchard pick ladder
    private static func addOrchardPickLadder(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for x in [-0.25, 0.25] as [Float] {
            let rail = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 2.2))
            rail.geometry?.firstMaterial = wood
            rail.position = p + SCNVector3(x - 2.0, 1.0, 1.8)
            rail.eulerAngles.z = 0.2
            rail.castsShadow = true
            root.addChildNode(rail)
        }
        for i in 0..<5 {
            let rung = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 0.55))
            rung.geometry?.firstMaterial = wood
            rung.eulerAngles.z = .pi / 2
            rung.position = p + SCNVector3(-2.0, 0.3 + Float(i) * 0.35, 1.8)
            root.addChildNode(rung)
        }
    }

    /// Soft jump guide rails
    private static func addJumpGuideRail(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        for i in 0..<3 {
            let pole = SCNNode(geometry: SCNCylinder(radius: 0.05, height: 2.0))
            pole.geometry?.firstMaterial = wood
            pole.eulerAngles.z = .pi / 2
            pole.position = p + SCNVector3(0, 0.06, -1.5 + Float(i) * 0.8)
            pole.castsShadow = true
            root.addChildNode(pole)
        }
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.97
        let pad = SCNNode(geometry: SCNCylinder(radius: 2.5, height: 0.03))
        pad.geometry?.firstMaterial = dirt
        pad.position = p + SCNVector3(0, 0.015, -0.7)
        root.addChildNode(pad)
    }

    /// Soft race podium steps
    private static func addRacePodiumStep(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let heights: [Float] = [0.35, 0.5, 0.25]
        for (i, h) in heights.enumerated() {
            let step = SCNNode(geometry: SCNBox(width: 0.55, height: CGFloat(h), length: 0.45, chamferRadius: 0.03))
            step.geometry?.firstMaterial = wood
            step.position = p + SCNVector3(-1.0 + Float(i) * 0.6, h / 2, 10.0)
            step.castsShadow = true
            root.addChildNode(step)
        }
    }

    /// Soft Gary blanket fold stack
    private static func addGaryBlanketFold(to root: SCNNode, at p: SCNVector3) {
        for i in 0..<3 {
            let fold = SCNNode(geometry: SCNBox(width: 0.6, height: 0.08, length: 0.45, chamferRadius: 0.025))
            fold.geometry?.firstMaterial = Materials3D.satin(
                [RanchPalette.terracotta, RanchPalette.sage, RanchPalette.cream][i], roughness: 0.8
            )
            fold.position = p + SCNVector3(-1.2, 0.2 + Float(i) * 0.1, -1.0)
            fold.eulerAngles.y = Float(i) * 0.05
            fold.castsShadow = true
            root.addChildNode(fold)
        }
    }

    /// Soft Frank seed tray
    private static func addFrankSeedTray(to root: SCNNode, at p: SCNVector3) {
        let tray = SCNNode(geometry: SCNBox(width: 0.55, height: 0.08, length: 0.35, chamferRadius: 0.02))
        tray.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.55)
        tray.position = p + SCNVector3(-1.5, 0.5, 1.0)
        tray.castsShadow = true
        root.addChildNode(tray)
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.97
        let soil = SCNNode(geometry: SCNBox(width: 0.48, height: 0.04, length: 0.28, chamferRadius: 0.01))
        soil.geometry?.firstMaterial = dirt
        soil.position = tray.position + SCNVector3(0, 0.05, 0)
        root.addChildNode(soil)
        for i in 0..<6 {
            let sprout = SCNNode(geometry: SCNSphere(radius: 0.025))
            sprout.geometry?.firstMaterial = Materials3D.foliage(RanchPalette.sage)
            sprout.position = soil.position + SCNVector3(-0.15 + Float(i % 3) * 0.15, 0.04, -0.06 + Float(i / 3) * 0.12)
            root.addChildNode(sprout)
        }
    }

    /// Soft Abby corner dressage mirrors
    private static func addAbbyCornerMirror(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for (x, z) in [(-7.2, -4.0), (7.2, -4.0)] as [(Float, Float)] {
            let frame = SCNNode(geometry: SCNBox(width: 0.7, height: 1.4, length: 0.08, chamferRadius: 0.02))
            frame.geometry?.firstMaterial = wood
            frame.position = p + SCNVector3(x, 0.9, z)
            frame.castsShadow = true
            root.addChildNode(frame)
            let glass = SCNNode(geometry: SCNBox(width: 0.55, height: 1.2, length: 0.02, chamferRadius: 0.005))
            glass.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.12, metalness: 0.45)
            glass.position = frame.position + SCNVector3(0, 0, 0.05)
            root.addChildNode(glass)
        }
    }

    /// Soft Olivia alley chalk dashes (B15)
    private static func addOliviaAlleyChalk(to root: SCNNode, at p: SCNVector3) {
        let chalk = Materials3D.matte(RanchPalette.cream, roughness: 0.95)
        for i in 0..<6 {
            let dash = SCNNode(geometry: SCNBox(width: 0.3, height: 0.02, length: 0.08, chamferRadius: 0.01))
            dash.geometry?.firstMaterial = chalk
            dash.position = p + SCNVector3(0, 0.02, -3.0 + Float(i) * 0.9)
            dash.castsShadow = true
            root.addChildNode(dash)
        }
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.97
        let pad = SCNNode(geometry: SCNCylinder(radius: 2.8, height: 0.025))
        pad.geometry?.firstMaterial = dirt
        pad.position = p + SCNVector3(0, 0.012, -0.5)
        root.addChildNode(pad)
    }

    /// Soft barn Dutch leaf bolts (B11)
    private static func addBarnDutchLeafBolt(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.65)
        for y in [0.7, 1.25] as [Float] {
            let bolt = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 0.1))
            bolt.geometry?.firstMaterial = metal
            bolt.eulerAngles.x = .pi / 2
            bolt.position = p + SCNVector3(-1.85, y, -1.35)
            bolt.castsShadow = true
            root.addChildNode(bolt)
            let washer = SCNNode(geometry: SCNCylinder(radius: 0.035, height: 0.015))
            washer.geometry?.firstMaterial = metal
            washer.eulerAngles.x = .pi / 2
            washer.position = bolt.position + SCNVector3(0, 0, 0.04)
            root.addChildNode(washer)
        }
    }

    /// Soft wash sponge caddy
    private static func addWashSpongeCaddy(to root: SCNNode, at p: SCNVector3) {
        let caddy = SCNNode(geometry: SCNBox(width: 0.35, height: 0.18, length: 0.28, chamferRadius: 0.03))
        caddy.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        caddy.position = p + SCNVector3(1.0, 0.75, 0.6)
        caddy.castsShadow = true
        root.addChildNode(caddy)
        for i in 0..<3 {
            let sponge = SCNNode(geometry: SCNBox(width: 0.1, height: 0.08, length: 0.1, chamferRadius: 0.02))
            sponge.geometry?.firstMaterial = Materials3D.satin(
                [RanchPalette.ochre, RanchPalette.sage, RanchPalette.cream][i], roughness: 0.85
            )
            sponge.position = caddy.position + SCNVector3(-0.1 + Float(i) * 0.1, 0.12, 0)
            root.addChildNode(sponge)
        }
    }

    /// Soft cave wall niches (B111/B14)
    private static func addCaveWallNiche(to root: SCNNode, at p: SCNVector3) {
        let stone = Materials3D.matte(RanchPalette.stone, roughness: 0.94)
        for i in 0..<3 {
            let niche = SCNNode(geometry: SCNSphere(radius: 0.35))
            niche.geometry?.firstMaterial = stone
            niche.position = p + SCNVector3(4.8, 1.0 + Float(i) * 0.5, -0.5 - Float(i) * 0.3)
            niche.scale = SCNVector3(1.2, 0.7, 0.5)
            niche.castsShadow = true
            root.addChildNode(niche)
        }
    }

    /// Soft plaza planter rims
    private static func addPlazaPlanterRim(to root: SCNNode, at p: SCNVector3) {
        let terracotta = Materials3D.satin(RanchPalette.terracotta, roughness: 0.8)
        for x in [-2.0, 2.0] as [Float] {
            let pot = SCNNode(geometry: SCNCylinder(radius: 0.35, height: 0.4))
            pot.geometry?.firstMaterial = terracotta
            pot.position = p + SCNVector3(x, 0.25, 2.0)
            pot.castsShadow = true
            root.addChildNode(pot)
            let soil = SCNNode(geometry: SCNCylinder(radius: 0.28, height: 0.08))
            soil.geometry?.firstMaterial = Materials3D.dirt()
            soil.geometry?.firstMaterial?.roughness.contents = 0.97
            soil.position = pot.position + SCNVector3(0, 0.2, 0)
            root.addChildNode(soil)
            let bloom = SCNNode(geometry: SCNSphere(radius: 0.22))
            bloom.geometry?.firstMaterial = Materials3D.foliage(RanchPalette.sage)
            bloom.position = pot.position + SCNVector3(0, 0.4, 0)
            bloom.scale = SCNVector3(1.1, 0.7, 1.1)
            root.addChildNode(bloom)
        }
    }

    /// Soft Mark scuba tank straps (B108)
    private static func addMarkTankStrap(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.55)
        let tank = SCNNode(geometry: SCNCylinder(radius: 0.12, height: 0.7))
        tank.geometry?.firstMaterial = metal
        tank.position = p + SCNVector3(-0.8, 0.55, -0.5)
        tank.castsShadow = true
        root.addChildNode(tank)
        for y in [-0.15, 0.15] as [Float] {
            let strap = SCNNode(geometry: SCNTorus(ringRadius: 0.13, pipeRadius: 0.015))
            strap.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.75)
            strap.position = tank.position + SCNVector3(0, y, 0)
            root.addChildNode(strap)
        }
    }

    /// Soft pasture gate wedge stop (B11)
    private static func addPastureGateWedge(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let wedge = SCNNode(geometry: SCNBox(width: 0.25, height: 0.2, length: 0.4, chamferRadius: 0.03))
        wedge.geometry?.firstMaterial = wood
        wedge.position = p + SCNVector3(4.2, 0.12, -3.2)
        wedge.eulerAngles.x = -0.2
        wedge.castsShadow = true
        root.addChildNode(wedge)
        let bolt = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 0.08))
        bolt.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.6)
        bolt.eulerAngles.x = .pi / 2
        bolt.position = wedge.position + SCNVector3(0, 0.05, 0.15)
        root.addChildNode(bolt)
    }

    /// Soft Rosa lead bucket tray
    private static func addRosaLeadBucketTray(to root: SCNNode, at p: SCNVector3) {
        let tray = SCNNode(geometry: SCNBox(width: 0.5, height: 0.08, length: 0.4, chamferRadius: 0.02))
        tray.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        tray.position = p + SCNVector3(0.8, 0.15, 1.2)
        tray.castsShadow = true
        root.addChildNode(tray)
        let bucket = SCNNode(geometry: SCNCylinder(radius: 0.14, height: 0.28))
        bucket.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.45, metalness: 0.4)
        bucket.position = tray.position + SCNVector3(0, 0.2, 0)
        root.addChildNode(bucket)
    }

    /// Soft Juan grain bin lid
    private static func addJuanGrainBinLid(to root: SCNNode, at p: SCNVector3) {
        let bin = SCNNode(geometry: SCNCylinder(radius: 0.35, height: 0.7))
        bin.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.45, metalness: 0.35)
        bin.position = p + SCNVector3(2.0, 0.4, 1.0)
        bin.castsShadow = true
        root.addChildNode(bin)
        let lid = SCNNode(geometry: SCNCylinder(radius: 0.38, height: 0.06))
        lid.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        lid.position = bin.position + SCNVector3(0.05, 0.4, 0.05)
        lid.eulerAngles.x = -0.25
        root.addChildNode(lid)
    }

    /// Soft Mary herb mortar
    private static func addMaryHerbMortar(to root: SCNNode, at p: SCNVector3) {
        let mortar = SCNNode(geometry: SCNCylinder(radius: 0.1, height: 0.12))
        mortar.geometry?.firstMaterial = Materials3D.matte(RanchPalette.stone, roughness: 0.9)
        mortar.position = p + SCNVector3(0.3, 0.95, -0.4)
        mortar.castsShadow = true
        root.addChildNode(mortar)
        let pestle = SCNNode(geometry: SCNCylinder(radius: 0.025, height: 0.22))
        pestle.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        pestle.position = mortar.position + SCNVector3(0.08, 0.12, 0)
        pestle.eulerAngles.z = 0.5
        root.addChildNode(pestle)
    }

    /// Soft Ray scarf pegs
    private static func addRayScarfPeg(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        for i in 0..<4 {
            let peg = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 0.15))
            peg.geometry?.firstMaterial = wood
            peg.eulerAngles.x = .pi / 2
            peg.position = p + SCNVector3(-1.2 + Float(i) * 0.25, 1.4, -0.7)
            peg.castsShadow = true
            root.addChildNode(peg)
            let drape = SCNNode(geometry: SCNBox(width: 0.12, height: 0.4, length: 0.04, chamferRadius: 0.015))
            drape.geometry?.firstMaterial = Materials3D.satin(
                [RanchPalette.terracotta, RanchPalette.sage, RanchPalette.ochre, RanchPalette.cream][i], roughness: 0.75
            )
            drape.position = peg.position + SCNVector3(0, -0.2, 0.05)
            root.addChildNode(drape)
        }
    }

    /// Soft house boot rack
    private static func addHouseBootRack(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let shelf = SCNNode(geometry: SCNBox(width: 0.7, height: 0.06, length: 0.35, chamferRadius: 0.02))
        shelf.geometry?.firstMaterial = wood
        shelf.position = p + SCNVector3(1.2, 0.2, 1.8)
        shelf.castsShadow = true
        root.addChildNode(shelf)
        for i in 0..<2 {
            let boot = SCNNode(geometry: SCNBox(width: 0.14, height: 0.28, length: 0.28, chamferRadius: 0.03))
            boot.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.8)
            boot.position = shelf.position + SCNVector3(-0.18 + Float(i) * 0.36, 0.18, 0)
            root.addChildNode(boot)
        }
    }

    /// Soft lawn hose cart
    private static func addLawnHoseCart(to root: SCNNode, at p: SCNVector3) {
        let stand = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 0.7))
        stand.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.5)
        stand.position = p + SCNVector3(2.5, 0.35, -1.0)
        stand.castsShadow = true
        root.addChildNode(stand)
        let reel = SCNNode(geometry: SCNTorus(ringRadius: 0.28, pipeRadius: 0.05))
        reel.geometry?.firstMaterial = Materials3D.satin(RanchPalette.sageDeep, roughness: 0.7)
        reel.position = stand.position + SCNVector3(0, 0.15, 0)
        reel.eulerAngles.y = .pi / 2
        root.addChildNode(reel)
        for x in [-0.2, 0.2] as [Float] {
            let wheel = SCNNode(geometry: SCNTorus(ringRadius: 0.1, pipeRadius: 0.025))
            wheel.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.5, metalness: 0.3)
            wheel.position = stand.position + SCNVector3(x, -0.3, 0)
            wheel.eulerAngles.y = .pi / 2
            root.addChildNode(wheel)
        }
    }

    /// Soft well moss pad (B15)
    private static func addWellMossPad(to root: SCNNode, at p: SCNVector3) {
        let moss = Materials3D.foliage(RanchPalette.sageDeep)
        moss.roughness.contents = 0.96
        for i in 0..<5 {
            let clump = SCNNode(geometry: SCNSphere(radius: CGFloat(0.12 + Float(i % 2) * 0.04)))
            clump.geometry?.firstMaterial = moss
            clump.position = p + SCNVector3(-1.0 + Float(i) * 0.35, 0.06, 1.2)
            clump.scale = SCNVector3(1.3, 0.4, 1.1)
            clump.castsShadow = true
            root.addChildNode(clump)
        }
    }

    /// Soft beach drift rope
    private static func addBeachDriftRope(to root: SCNNode, at p: SCNVector3) {
        for i in 0..<3 {
            let coil = SCNNode(geometry: SCNTorus(ringRadius: CGFloat(0.2 - Float(i) * 0.04), pipeRadius: 0.03))
            coil.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.8)
            coil.position = p + SCNVector3(-2.5, 0.1 + Float(i) * 0.05, 1.8)
            coil.eulerAngles.x = .pi / 2
            coil.castsShadow = true
            root.addChildNode(coil)
        }
    }

    /// Soft jump wing braces
    private static func addJumpWingBrace(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for x in [-3.0, 3.0] as [Float] {
            let brace = SCNNode(geometry: SCNBox(width: 0.1, height: 0.8, length: 0.08, chamferRadius: 0.02))
            brace.geometry?.firstMaterial = wood
            brace.position = p + SCNVector3(x, 0.5, 0.3)
            brace.eulerAngles.z = x > 0 ? -0.35 : 0.35
            brace.castsShadow = true
            root.addChildNode(brace)
        }
    }

    /// Soft race rail spikes
    private static func addRaceRailSpike(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.6)
        for z in [-10.0, -5.0, 0.0, 5.0, 10.0] as [Float] {
            let spike = SCNNode(geometry: SCNCone(topRadius: 0.01, bottomRadius: 0.04, height: 0.2))
            spike.geometry?.firstMaterial = metal
            spike.position = p + SCNVector3(12.2, 0.12, z)
            spike.castsShadow = true
            root.addChildNode(spike)
        }
    }

    /// Soft Gary leather oil tin
    private static func addGaryOilTin(to root: SCNNode, at p: SCNVector3) {
        let tin = SCNNode(geometry: SCNCylinder(radius: 0.07, height: 0.14))
        tin.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.55)
        tin.position = p + SCNVector3(0.5, 0.95, -0.6)
        tin.castsShadow = true
        root.addChildNode(tin)
        let spout = SCNNode(geometry: SCNCylinder(radius: 0.015, height: 0.1))
        spout.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.45, metalness: 0.4)
        spout.eulerAngles.z = 0.6
        spout.position = tin.position + SCNVector3(0.06, 0.08, 0)
        root.addChildNode(spout)
    }

    /// Soft town notice clips
    private static func addTownNoticeClip(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.5)
        for i in 0..<4 {
            let clip = SCNNode(geometry: SCNBox(width: 0.06, height: 0.08, length: 0.04, chamferRadius: 0.005))
            clip.geometry?.firstMaterial = metal
            clip.position = p + SCNVector3(-0.35 + Float(i) * 0.22, 1.55, 1.55)
            clip.castsShadow = true
            root.addChildNode(clip)
        }
    }

    /// Soft Abby mount steps
    private static func addAbbyMountStep(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for (i, h) in [0.2, 0.4].enumerated() {
            let step = SCNNode(geometry: SCNBox(width: 0.6, height: CGFloat(h), length: 0.4, chamferRadius: 0.03))
            step.geometry?.firstMaterial = wood
            step.position = p + SCNVector3(-5.0, Float(h) / 2, 3.0 + Float(i) * 0.35)
            step.castsShadow = true
            root.addChildNode(step)
        }
    }

    /// Soft Olivia alley dirt pad (B15)
    private static func addOliviaAlleyPad(to root: SCNNode, at p: SCNVector3) {
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.97
        let pad = SCNNode(geometry: SCNCylinder(radius: 3.5, height: 0.03))
        pad.geometry?.firstMaterial = dirt
        pad.position = p + SCNVector3(0, 0.015, 1.5)
        pad.castsShadow = true
        root.addChildNode(pad)
        for i in 0..<4 {
            let rock = SCNNode(geometry: SCNSphere(radius: 0.1))
            rock.geometry?.firstMaterial = Materials3D.matte(RanchPalette.stone, roughness: 0.93)
            rock.position = p + SCNVector3(-2.5 + Float(i) * 1.5, 0.06, 3.5)
            rock.scale = SCNVector3(1.3, 0.45, 1.1)
            root.addChildNode(rock)
        }
    }

    /// Soft barn hay fork lean
    private static func addBarnHayFork(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let shaft = SCNNode(geometry: SCNCylinder(radius: 0.025, height: 1.5))
        shaft.geometry?.firstMaterial = wood
        shaft.position = p + SCNVector3(2.2, 0.7, -0.5)
        shaft.eulerAngles.z = 0.25
        shaft.castsShadow = true
        root.addChildNode(shaft)
        for i in 0..<4 {
            let tine = SCNNode(geometry: SCNCylinder(radius: 0.01, height: 0.25))
            tine.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.6)
            tine.position = shaft.position + SCNVector3(-0.06 + Float(i) * 0.04, 0.7, 0)
            root.addChildNode(tine)
        }
    }

    /// Soft wash sponge shelf
    private static func addWashSpongeShelf(to root: SCNNode, at p: SCNVector3) {
        let shelf = SCNNode(geometry: SCNBox(width: 0.5, height: 0.05, length: 0.25, chamferRadius: 0.015))
        shelf.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        shelf.position = p + SCNVector3(-0.5, 1.1, 0.4)
        shelf.castsShadow = true
        root.addChildNode(shelf)
        for i in 0..<3 {
            let sponge = SCNNode(geometry: SCNBox(width: 0.1, height: 0.07, length: 0.1, chamferRadius: 0.02))
            sponge.geometry?.firstMaterial = Materials3D.satin(
                [RanchPalette.ochre, RanchPalette.cream, RanchPalette.sage][i], roughness: 0.85
            )
            sponge.position = shelf.position + SCNVector3(-0.15 + Float(i) * 0.15, 0.06, 0)
            root.addChildNode(sponge)
        }
    }

    /// Soft forest fern tufts (B15)
    private static func addForestFernTuft(to root: SCNNode, at p: SCNVector3) {
        let foliage = Materials3D.foliage(RanchPalette.sageDeep)
        foliage.roughness.contents = 0.96
        for i in 0..<6 {
            let fern = SCNNode(geometry: SCNSphere(radius: CGFloat(0.18 + Float(i % 3) * 0.04)))
            fern.geometry?.firstMaterial = foliage
            fern.position = p + SCNVector3(1.5 + Float(i) * 0.4, 0.18, -3.5 + Float(i % 2) * 0.3)
            fern.scale = SCNVector3(1.0, 1.5, 0.6)
            fern.castsShadow = true
            root.addChildNode(fern)
        }
    }

    /// Soft orchard crate row
    private static func addOrchardCrateRow(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        for i in 0..<3 {
            let crate = SCNNode(geometry: SCNBox(width: 0.45, height: 0.35, length: 0.4, chamferRadius: 0.03))
            crate.geometry?.firstMaterial = wood
            crate.position = p + SCNVector3(-1.0 + Float(i) * 0.55, 0.2, -2.0)
            crate.castsShadow = true
            root.addChildNode(crate)
        }
    }

    /// Soft plaza lamp hooks
    private static func addPlazaLampHook(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.55)
        for x in [-2.5, 2.5] as [Float] {
            let arm = SCNNode(geometry: SCNCylinder(radius: 0.025, height: 0.4))
            arm.geometry?.firstMaterial = metal
            arm.eulerAngles.z = .pi / 2
            arm.position = p + SCNVector3(x, 2.2, -1.5)
            arm.castsShadow = true
            root.addChildNode(arm)
            let lamp = SCNNode(geometry: SCNSphere(radius: 0.12))
            lamp.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.4)
            lamp.position = arm.position + SCNVector3(0.15 * (x > 0 ? -1 : 1), -0.15, 0)
            root.addChildNode(lamp)
        }
    }

    /// Soft Frank watering can
    private static func addFrankWaterCan(to root: SCNNode, at p: SCNVector3) {
        let can = SCNNode(geometry: SCNCylinder(radius: 0.14, height: 0.3))
        can.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.45, metalness: 0.4)
        can.position = p + SCNVector3(1.5, 0.25, 0.8)
        can.castsShadow = true
        root.addChildNode(can)
        let spout = SCNNode(geometry: SCNCylinder(radius: 0.025, height: 0.35))
        spout.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.5)
        spout.eulerAngles.z = 1.0
        spout.position = can.position + SCNVector3(0.2, 0.1, 0)
        root.addChildNode(spout)
        let handle = SCNNode(geometry: SCNTorus(ringRadius: 0.1, pipeRadius: 0.015))
        handle.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.5)
        handle.position = can.position + SCNVector3(0, 0.2, 0)
        handle.eulerAngles.x = .pi / 2
        root.addChildNode(handle)
    }

    /// Soft jump rail stop blocks
    private static func addJumpRailStop(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for x in [-2.0, 2.0] as [Float] {
            let stop = SCNNode(geometry: SCNBox(width: 0.2, height: 0.25, length: 0.35, chamferRadius: 0.03))
            stop.geometry?.firstMaterial = wood
            stop.position = p + SCNVector3(x, 0.15, -1.2)
            stop.castsShadow = true
            root.addChildNode(stop)
        }
    }

    /// Soft race finish bunting
    private static func addRaceFinishBunting(to root: SCNNode, at p: SCNVector3) {
        for i in 0..<6 {
            let flag = SCNNode(geometry: SCNBox(width: 0.2, height: 0.25, length: 0.02, chamferRadius: 0.005))
            flag.geometry?.firstMaterial = Materials3D.satin(
                [RanchPalette.cream, RanchPalette.terracotta, RanchPalette.ochre][i % 3], roughness: 0.7
            )
            flag.position = p + SCNVector3(-1.5 + Float(i) * 0.5, 2.4, 12.0)
            flag.castsShadow = true
            root.addChildNode(flag)
        }
        let wire = SCNNode(geometry: SCNCylinder(radius: 0.01, height: 3.2))
        wire.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.5)
        wire.eulerAngles.z = .pi / 2
        wire.position = p + SCNVector3(0, 2.55, 12.0)
        root.addChildNode(wire)
    }

    /// Soft pasture shade cloth
    private static func addPastureShadeCloth(to root: SCNNode, at p: SCNVector3) {
        let cloth = SCNNode(geometry: SCNBox(width: 3.5, height: 0.05, length: 2.5, chamferRadius: 0.02))
        cloth.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.85)
        cloth.position = p + SCNVector3(0, 2.4, 2.5)
        cloth.castsShadow = true
        root.addChildNode(cloth)
        for x in [-1.6, 1.6] as [Float] {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.07, height: 2.4))
            post.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            post.position = p + SCNVector3(x, 1.2, 2.5)
            root.addChildNode(post)
        }
    }

    /// Soft cave floor grit (B15/B111)
    private static func addCaveFloorGrit(to root: SCNNode, at p: SCNVector3) {
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.98
        let pad = SCNNode(geometry: SCNCylinder(radius: 2.0, height: 0.04))
        pad.geometry?.firstMaterial = dirt
        pad.position = p + SCNVector3(5.5, 0.02, -1.5)
        pad.castsShadow = true
        root.addChildNode(pad)
        let stone = Materials3D.matte(RanchPalette.stone, roughness: 0.94)
        for i in 0..<5 {
            let grit = SCNNode(geometry: SCNSphere(radius: CGFloat(0.08 + Float(i % 2) * 0.03)))
            grit.geometry?.firstMaterial = stone
            grit.position = p + SCNVector3(4.8 + Float(i) * 0.3, 0.05, -1.8 + Float(i % 3) * 0.2)
            grit.scale = SCNVector3(1.2, 0.4, 1.0)
            root.addChildNode(grit)
        }
    }

    /// Soft Mary treat jar row
    private static func addMaryJarRow(to root: SCNNode, at p: SCNVector3) {
        for i in 0..<4 {
            let jar = SCNNode(geometry: SCNCylinder(radius: 0.06, height: 0.16))
            jar.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.4)
            jar.position = p + SCNVector3(-0.5 + Float(i) * 0.22, 0.95, 0.3)
            jar.castsShadow = true
            root.addChildNode(jar)
            let lid = SCNNode(geometry: SCNCylinder(radius: 0.065, height: 0.025))
            lid.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            lid.position = jar.position + SCNVector3(0, 0.09, 0)
            root.addChildNode(lid)
        }
    }

    /// Soft Rosa saddle soap tin
    private static func addRosaSaddleSoap(to root: SCNNode, at p: SCNVector3) {
        let tin = SCNNode(geometry: SCNCylinder(radius: 0.08, height: 0.05))
        tin.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.5)
        tin.position = p + SCNVector3(-0.8, 0.85, -0.5)
        tin.castsShadow = true
        root.addChildNode(tin)
        let label = SCNNode(geometry: SCNCylinder(radius: 0.07, height: 0.01))
        label.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.6)
        label.position = tin.position + SCNVector3(0, 0.03, 0)
        root.addChildNode(label)
    }

    /// Soft Juan lead hooks
    private static func addJuanLeadHook(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.6)
        for i in 0..<3 {
            let hook = SCNNode(geometry: SCNTorus(ringRadius: 0.045, pipeRadius: 0.012))
            hook.geometry?.firstMaterial = metal
            hook.position = p + SCNVector3(-1.5, 1.4 - Float(i) * 0.25, 0.8)
            hook.castsShadow = true
            root.addChildNode(hook)
        }
    }

    /// Soft Ray hat pole
    private static func addRayHatPole(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let stand = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 1.3))
        stand.geometry?.firstMaterial = wood
        stand.position = p + SCNVector3(-1.0, 0.65, 0.8)
        stand.castsShadow = true
        root.addChildNode(stand)
        let crown = SCNNode(geometry: SCNSphere(radius: 0.12))
        crown.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.75)
        crown.position = stand.position + SCNVector3(0, 0.7, 0)
        crown.scale = SCNVector3(1.2, 0.7, 1.2)
        root.addChildNode(crown)
        let brim = SCNNode(geometry: SCNCylinder(radius: 0.22, height: 0.03))
        brim.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.75)
        brim.position = crown.position + SCNVector3(0, -0.08, 0)
        root.addChildNode(brim)
    }

    /// Soft house lantern bracket
    private static func addHouseLanternBracket(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.55)
        let arm = SCNNode(geometry: SCNCylinder(radius: 0.025, height: 0.35))
        arm.geometry?.firstMaterial = metal
        arm.eulerAngles.z = .pi / 2
        arm.position = p + SCNVector3(0.9, 2.1, 1.6)
        arm.castsShadow = true
        root.addChildNode(arm)
        let lantern = SCNNode(geometry: SCNBox(width: 0.18, height: 0.28, length: 0.18, chamferRadius: 0.02))
        lantern.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.45, metalness: 0.35)
        lantern.position = arm.position + SCNVector3(0.15, -0.2, 0)
        root.addChildNode(lantern)
        let glow = SCNNode(geometry: SCNSphere(radius: 0.06))
        glow.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.3)
        glow.position = lantern.position
        root.addChildNode(glow)
    }

    /// Soft beach shell fan (B14)
    private static func addBeachShellFan(to root: SCNNode, at p: SCNVector3) {
        let shell = Materials3D.matte(RanchPalette.cream, roughness: 0.9)
        for i in 0..<6 {
            let s = SCNNode(geometry: SCNSphere(radius: CGFloat(0.08 + Float(i % 3) * 0.02)))
            s.geometry?.firstMaterial = shell
            s.position = p + SCNVector3(1.5 + Float(i) * 0.25, 0.05, 2.5)
            s.scale = SCNVector3(1.3, 0.35, 1.0)
            s.castsShadow = true
            root.addChildNode(s)
        }
    }

    /// Soft wild meadow clover patches (B15)
    private static func addWildMeadowClover(to root: SCNNode, at p: SCNVector3) {
        let foliage = Materials3D.foliage(RanchPalette.sage)
        foliage.roughness.contents = 0.96
        for i in 0..<7 {
            let clump = SCNNode(geometry: SCNSphere(radius: 0.15))
            clump.geometry?.firstMaterial = foliage
            clump.position = p + SCNVector3(-2.5 + Float(i) * 0.55, 0.06, -1.5 + Float(i % 3) * 0.25)
            clump.scale = SCNVector3(1.4, 0.35, 1.2)
            clump.castsShadow = true
            root.addChildNode(clump)
        }
    }

    /// Soft Gary stirrup hooks
    private static func addGaryStirrupHook(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.6)
        for i in 0..<2 {
            let hook = SCNNode(geometry: SCNTorus(ringRadius: 0.05, pipeRadius: 0.012))
            hook.geometry?.firstMaterial = metal
            hook.position = p + SCNVector3(1.5, 1.2 - Float(i) * 0.35, -0.8)
            hook.castsShadow = true
            root.addChildNode(hook)
            let stirrup = SCNNode(geometry: SCNTorus(ringRadius: 0.08, pipeRadius: 0.015))
            stirrup.geometry?.firstMaterial = metal
            stirrup.position = hook.position + SCNVector3(0, -0.15, 0)
            root.addChildNode(stirrup)
        }
    }

    /// Soft Abby dressage letter boxes
    private static func addAbbyLetterBox(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        for (x, z) in [(-6.0, 3.5), (6.0, 3.5), (0.0, -4.5)] as [(Float, Float)] {
            let box = SCNNode(geometry: SCNBox(width: 0.35, height: 0.45, length: 0.2, chamferRadius: 0.03))
            box.geometry?.firstMaterial = wood
            box.position = p + SCNVector3(x, 0.3, z)
            box.castsShadow = true
            root.addChildNode(box)
            let plate = SCNNode(geometry: SCNBox(width: 0.22, height: 0.22, length: 0.03, chamferRadius: 0.01))
            plate.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.65)
            plate.position = box.position + SCNVector3(0, 0.05, 0.12)
            root.addChildNode(plate)
        }
    }

    /// Soft Olivia cone stack
    private static func addOliviaConeStack(to root: SCNNode, at p: SCNVector3) {
        for i in 0..<3 {
            let cone = SCNNode(geometry: SCNCone(topRadius: 0.02, bottomRadius: 0.12, height: 0.4))
            cone.geometry?.firstMaterial = Materials3D.satin(RanchPalette.terracotta, roughness: 0.7)
            cone.position = p + SCNVector3(3.5, 0.25 + Float(i) * 0.08, -3.0)
            cone.eulerAngles.y = Float(i) * 0.4
            cone.castsShadow = true
            root.addChildNode(cone)
        }
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.97
        let pad = SCNNode(geometry: SCNCylinder(radius: 0.8, height: 0.03))
        pad.geometry?.firstMaterial = dirt
        pad.position = p + SCNVector3(3.5, 0.015, -3.0)
        root.addChildNode(pad)
    }

    /// Soft barn Dutch hasp (B11)
    private static func addBarnDutchHasp(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.65)
        let hasp = SCNNode(geometry: SCNBox(width: 0.12, height: 0.25, length: 0.04, chamferRadius: 0.01))
        hasp.geometry?.firstMaterial = metal
        hasp.position = p + SCNVector3(-1.7, 0.95, -1.35)
        hasp.castsShadow = true
        root.addChildNode(hasp)
        let staple = SCNNode(geometry: SCNBox(width: 0.06, height: 0.08, length: 0.05, chamferRadius: 0.005))
        staple.geometry?.firstMaterial = metal
        staple.position = hasp.position + SCNVector3(0.1, 0, 0)
        root.addChildNode(staple)
        let pin = SCNNode(geometry: SCNCylinder(radius: 0.015, height: 0.1))
        pin.geometry?.firstMaterial = metal
        pin.position = staple.position + SCNVector3(0, 0.05, 0)
        root.addChildNode(pin)
    }

    /// Soft wash soap bar dish
    private static func addWashSoapBar(to root: SCNNode, at p: SCNVector3) {
        let dish = SCNNode(geometry: SCNBox(width: 0.18, height: 0.03, length: 0.12, chamferRadius: 0.015))
        dish.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.55)
        dish.position = p + SCNVector3(0.6, 0.9, -0.3)
        dish.castsShadow = true
        root.addChildNode(dish)
        let soap = SCNNode(geometry: SCNBox(width: 0.12, height: 0.05, length: 0.08, chamferRadius: 0.015))
        soap.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.7)
        soap.position = dish.position + SCNVector3(0, 0.04, 0)
        root.addChildNode(soap)
    }

    /// Soft Mark scuba regulator set (B108)
    private static func addMarkRegulator(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.55)
        let first = SCNNode(geometry: SCNSphere(radius: 0.07))
        first.geometry?.firstMaterial = metal
        first.position = p + SCNVector3(0.8, 0.9, 0.5)
        first.castsShadow = true
        root.addChildNode(first)
        let hose = SCNNode(geometry: SCNTorus(ringRadius: 0.15, pipeRadius: 0.02))
        hose.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.7)
        hose.position = first.position + SCNVector3(0.1, -0.05, 0)
        hose.eulerAngles.x = .pi / 2
        root.addChildNode(hose)
        let second = SCNNode(geometry: SCNBox(width: 0.1, height: 0.08, length: 0.06, chamferRadius: 0.015))
        second.geometry?.firstMaterial = metal
        second.position = first.position + SCNVector3(0.25, -0.1, 0)
        root.addChildNode(second)
    }

    /// Soft lawn stone border (B14)
    private static func addLawnStoneBorder(to root: SCNNode, at p: SCNVector3) {
        let stone = Materials3D.matte(RanchPalette.stone, roughness: 0.93)
        for i in 0..<8 {
            let rock = SCNNode(geometry: SCNSphere(radius: CGFloat(0.12 + Float(i % 3) * 0.03)))
            rock.geometry?.firstMaterial = stone
            rock.position = p + SCNVector3(-3.0 + Float(i) * 0.45, 0.08, -2.0)
            rock.scale = SCNVector3(1.4, 0.5, 1.1)
            rock.castsShadow = true
            root.addChildNode(rock)
        }
    }

    /// Soft well rope spool
    private static func addWellRopeSpool(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let spool = SCNNode(geometry: SCNCylinder(radius: 0.18, height: 0.35))
        spool.geometry?.firstMaterial = wood
        spool.eulerAngles.z = .pi / 2
        spool.position = p + SCNVector3(-0.6, 1.0, 0.3)
        spool.castsShadow = true
        root.addChildNode(spool)
        let rope = SCNNode(geometry: SCNTorus(ringRadius: 0.2, pipeRadius: 0.03))
        rope.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.8)
        rope.position = spool.position
        rope.eulerAngles.y = .pi / 2
        root.addChildNode(rope)
    }

    /// Soft town bench slats
    private static func addTownBenchSlat(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        for i in 0..<4 {
            let slat = SCNNode(geometry: SCNBox(width: 1.3, height: 0.04, length: 0.1, chamferRadius: 0.01))
            slat.geometry?.firstMaterial = wood
            slat.position = p + SCNVector3(2.0, 0.4, -1.0 + Float(i) * 0.12)
            slat.castsShadow = true
            root.addChildNode(slat)
        }
        for x in [-0.55, 0.55] as [Float] {
            let leg = SCNNode(geometry: SCNBox(width: 0.08, height: 0.38, length: 0.45, chamferRadius: 0.015))
            leg.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            leg.position = p + SCNVector3(2.0 + x, 0.2, -0.82)
            root.addChildNode(leg)
        }
    }

    /// Soft jump flower boxes
    private static func addJumpFlowerBox(to root: SCNNode, at p: SCNVector3) {
        for x in [-4.0, 4.0] as [Float] {
            let box = SCNNode(geometry: SCNBox(width: 0.6, height: 0.35, length: 0.4, chamferRadius: 0.03))
            box.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            box.position = p + SCNVector3(x, 0.2, 2.0)
            box.castsShadow = true
            root.addChildNode(box)
            let blooms = SCNNode(geometry: SCNSphere(radius: 0.25))
            blooms.geometry?.firstMaterial = Materials3D.foliage(RanchPalette.sage)
            blooms.position = box.position + SCNVector3(0, 0.3, 0)
            blooms.scale = SCNVector3(1.2, 0.7, 1.0)
            root.addChildNode(blooms)
        }
    }

    /// Soft race starting gate pin (B11)
    private static func addRaceStartingGatePin(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.65)
        for y in [0.5, 1.0] as [Float] {
            let pin = SCNNode(geometry: SCNCylinder(radius: 0.025, height: 0.15))
            pin.geometry?.firstMaterial = metal
            pin.position = p + SCNVector3(-12.5, y, -2.0)
            pin.castsShadow = true
            root.addChildNode(pin)
            let ring = SCNNode(geometry: SCNTorus(ringRadius: 0.05, pipeRadius: 0.012))
            ring.geometry?.firstMaterial = metal
            ring.position = pin.position + SCNVector3(0.06, 0, 0)
            root.addChildNode(ring)
        }
    }

    /// Soft pasture water trough
    private static func addPastureWaterTrough(to root: SCNNode, at p: SCNVector3) {
        let trough = SCNNode(geometry: SCNBox(width: 1.4, height: 0.4, length: 0.5, chamferRadius: 0.05))
        trough.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.5, metalness: 0.3)
        trough.position = p + SCNVector3(-2.0, 0.25, 3.0)
        trough.castsShadow = true
        root.addChildNode(trough)
        let water = SCNNode(geometry: SCNBox(width: 1.2, height: 0.08, length: 0.35, chamferRadius: 0.02))
        water.geometry?.firstMaterial = Materials3D.water()
        water.position = trough.position + SCNVector3(0, 0.15, 0)
        root.addChildNode(water)
    }

    /// Soft cave moss shelf (B15/B111)
    private static func addCaveMossShelf(to root: SCNNode, at p: SCNVector3) {
        let stone = Materials3D.matte(RanchPalette.stone, roughness: 0.94)
        let shelf = SCNNode(geometry: SCNBox(width: 1.2, height: 0.15, length: 0.5, chamferRadius: 0.04))
        shelf.geometry?.firstMaterial = stone
        shelf.position = p + SCNVector3(5.0, 1.2, -0.8)
        shelf.castsShadow = true
        root.addChildNode(shelf)
        let moss = Materials3D.foliage(RanchPalette.sageDeep)
        moss.roughness.contents = 0.96
        for i in 0..<4 {
            let clump = SCNNode(geometry: SCNSphere(radius: 0.1))
            clump.geometry?.firstMaterial = moss
            clump.position = shelf.position + SCNVector3(-0.4 + Float(i) * 0.25, 0.1, 0)
            clump.scale = SCNVector3(1.2, 0.5, 1.0)
            root.addChildNode(clump)
        }
    }

    /// Soft plaza stone circle (B14)
    private static func addPlazaStoneCircle(to root: SCNNode, at p: SCNVector3) {
        let stone = Materials3D.matte(RanchPalette.stone, roughness: 0.93)
        for i in 0..<10 {
            let angle = Float(i) / 10.0 * Float.pi * 2
            let rock = SCNNode(geometry: SCNSphere(radius: 0.14))
            rock.geometry?.firstMaterial = stone
            rock.position = p + SCNVector3(cos(angle) * 1.8, 0.08, sin(angle) * 1.8)
            rock.scale = SCNVector3(1.3, 0.45, 1.1)
            rock.castsShadow = true
            root.addChildNode(rock)
        }
    }

    /// Soft orchard harvest basket
    private static func addOrchardBasket(to root: SCNNode, at p: SCNVector3) {
        let basket = SCNNode(geometry: SCNCylinder(radius: 0.28, height: 0.3))
        basket.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        basket.position = p + SCNVector3(1.5, 0.2, 1.0)
        basket.castsShadow = true
        root.addChildNode(basket)
        for i in 0..<5 {
            let fruit = SCNNode(geometry: SCNSphere(radius: 0.07))
            fruit.geometry?.firstMaterial = Materials3D.satin(RanchPalette.terracotta, roughness: 0.7)
            fruit.position = basket.position + SCNVector3(-0.1 + Float(i % 3) * 0.1, 0.2, -0.08 + Float(i / 3) * 0.12)
            root.addChildNode(fruit)
        }
    }

    /// Soft Frank cold frame
    private static func addFrankColdFrame(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let frame = SCNNode(geometry: SCNBox(width: 1.2, height: 0.35, length: 0.8, chamferRadius: 0.03))
        frame.geometry?.firstMaterial = wood
        frame.position = p + SCNVector3(-2.0, 0.2, 1.5)
        frame.castsShadow = true
        root.addChildNode(frame)
        let lid = SCNNode(geometry: SCNBox(width: 1.15, height: 0.04, length: 0.75, chamferRadius: 0.015))
        lid.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.25, metalness: 0.2)
        lid.position = frame.position + SCNVector3(0, 0.22, 0)
        lid.eulerAngles.x = -0.3
        root.addChildNode(lid)
    }

    /// Soft beach buoy post
    private static func addBeachBuoyPost(to root: SCNNode, at p: SCNVector3) {
        let post = SCNNode(geometry: SCNCylinder(radius: 0.07, height: 1.3))
        post.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        post.position = p + SCNVector3(4.0, 0.5, 0.5)
        post.castsShadow = true
        root.addChildNode(post)
        let buoy = SCNNode(geometry: SCNSphere(radius: 0.18))
        buoy.geometry?.firstMaterial = Materials3D.satin(RanchPalette.terracotta, roughness: 0.65)
        buoy.position = post.position + SCNVector3(0, 0.75, 0)
        root.addChildNode(buoy)
        let rope = SCNNode(geometry: SCNTorus(ringRadius: 0.1, pipeRadius: 0.015))
        rope.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.8)
        rope.position = buoy.position + SCNVector3(0, -0.15, 0)
        root.addChildNode(rope)
    }

    /// Soft Rosa brush caddy
    private static func addRosaBrushCaddy(to root: SCNNode, at p: SCNVector3) {
        let caddy = SCNNode(geometry: SCNBox(width: 0.4, height: 0.2, length: 0.3, chamferRadius: 0.03))
        caddy.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        caddy.position = p + SCNVector3(1.2, 0.7, 0.5)
        caddy.castsShadow = true
        root.addChildNode(caddy)
        for i in 0..<3 {
            let brush = SCNNode(geometry: SCNCylinder(radius: 0.025, height: 0.25))
            brush.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            brush.position = caddy.position + SCNVector3(-0.1 + Float(i) * 0.1, 0.18, 0)
            root.addChildNode(brush)
        }
    }

    /// Soft Juan stall tags
    private static func addJuanStallTag(to root: SCNNode, at p: SCNVector3) {
        for i in 0..<3 {
            let tag = SCNNode(geometry: SCNBox(width: 0.22, height: 0.14, length: 0.03, chamferRadius: 0.01))
            tag.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.7)
            tag.position = p + SCNVector3(-1.2 + Float(i) * 1.1, 1.35, -0.85)
            tag.castsShadow = true
            root.addChildNode(tag)
            let clip = SCNNode(geometry: SCNCylinder(radius: 0.015, height: 0.06))
            clip.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.5)
            clip.eulerAngles.x = .pi / 2
            clip.position = tag.position + SCNVector3(0, 0.08, 0.02)
            root.addChildNode(clip)
        }
    }

    /// Soft Mary scoop bag
    private static func addMaryScoopBag(to root: SCNNode, at p: SCNVector3) {
        let bag = SCNNode(geometry: SCNBox(width: 0.35, height: 0.4, length: 0.25, chamferRadius: 0.04))
        bag.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.8)
        bag.position = p + SCNVector3(-1.0, 0.3, 0.6)
        bag.castsShadow = true
        root.addChildNode(bag)
        let scoop = SCNNode(geometry: SCNBox(width: 0.18, height: 0.06, length: 0.22, chamferRadius: 0.02))
        scoop.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.5)
        scoop.position = bag.position + SCNVector3(0.15, 0.15, 0)
        scoop.eulerAngles.x = -0.3
        root.addChildNode(scoop)
    }

    /// Soft Gary girth hooks
    private static func addGaryGirthHook(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.6)
        for i in 0..<3 {
            let hook = SCNNode(geometry: SCNTorus(ringRadius: 0.04, pipeRadius: 0.01))
            hook.geometry?.firstMaterial = metal
            hook.position = p + SCNVector3(-0.8 + Float(i) * 0.3, 1.15, 0.9)
            hook.castsShadow = true
            root.addChildNode(hook)
        }
    }

    /// Soft Abby dressage rail caps
    private static func addAbbyRailCap(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for (x, z) in [(-7.0, -3.5), (7.0, -3.5), (-7.0, 3.5), (7.0, 3.5)] as [(Float, Float)] {
            let cap = SCNNode(geometry: SCNSphere(radius: 0.1))
            cap.geometry?.firstMaterial = wood
            cap.position = p + SCNVector3(x, 0.9, z)
            cap.castsShadow = true
            root.addChildNode(cap)
        }
    }

    /// Soft Olivia barrel number tags
    private static func addOliviaBarrelTag(to root: SCNNode, at p: SCNVector3) {
        for (i, offset) in [(-2.0, 0.0), (0.0, 2.5), (2.0, 0.0)].enumerated() {
            let tag = SCNNode(geometry: SCNBox(width: 0.2, height: 0.25, length: 0.03, chamferRadius: 0.01))
            tag.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.65)
            tag.position = p + SCNVector3(Float(offset.0), 1.0, Float(offset.1))
            tag.castsShadow = true
            root.addChildNode(tag)
            let rivet = SCNNode(geometry: SCNSphere(radius: 0.02))
            rivet.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.5)
            rivet.position = tag.position + SCNVector3(0, 0.1, 0.02)
            root.addChildNode(rivet)
        }
    }

    /// Soft barn grain bin
    private static func addBarnGrainBin(to root: SCNNode, at p: SCNVector3) {
        let bin = SCNNode(geometry: SCNCylinder(radius: 0.4, height: 0.9))
        bin.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.5, metalness: 0.3)
        bin.position = p + SCNVector3(2.5, 0.5, 1.0)
        bin.castsShadow = true
        root.addChildNode(bin)
        let lid = SCNNode(geometry: SCNCylinder(radius: 0.42, height: 0.06))
        lid.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        lid.position = bin.position + SCNVector3(0, 0.48, 0)
        root.addChildNode(lid)
        let scoop = SCNNode(geometry: SCNBox(width: 0.2, height: 0.06, length: 0.25, chamferRadius: 0.02))
        scoop.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.5)
        scoop.position = bin.position + SCNVector3(0.45, 0.3, 0)
        scoop.eulerAngles.x = -0.3
        root.addChildNode(scoop)
    }

    /// Soft wash hose hook
    private static func addWashHoseHook(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.6)
        let hook = SCNNode(geometry: SCNTorus(ringRadius: 0.08, pipeRadius: 0.015))
        hook.geometry?.firstMaterial = metal
        hook.position = p + SCNVector3(-1.3, 1.2, -0.4)
        hook.castsShadow = true
        root.addChildNode(hook)
        let hose = SCNNode(geometry: SCNTorus(ringRadius: 0.2, pipeRadius: 0.03))
        hose.geometry?.firstMaterial = Materials3D.satin(RanchPalette.sageDeep, roughness: 0.7)
        hose.position = hook.position + SCNVector3(0, -0.25, 0)
        hose.eulerAngles.x = .pi / 2
        root.addChildNode(hose)
    }

    /// Soft forest pine needle mulch (B15)
    private static func addForestPineNeedle(to root: SCNNode, at p: SCNVector3) {
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.97
        let pad = SCNNode(geometry: SCNCylinder(radius: 1.5, height: 0.03))
        pad.geometry?.firstMaterial = dirt
        pad.position = p + SCNVector3(-1.5, 0.015, 2.5)
        pad.castsShadow = true
        root.addChildNode(pad)
        let needles = Materials3D.satin(RanchPalette.ochre, roughness: 0.9)
        for i in 0..<8 {
            let needle = SCNNode(geometry: SCNCylinder(radius: 0.008, height: 0.25))
            needle.geometry?.firstMaterial = needles
            needle.position = p + SCNVector3(-2.0 + Float(i) * 0.3, 0.05, 2.2 + Float(i % 3) * 0.2)
            needle.eulerAngles.z = Float(i) * 0.4
            needle.eulerAngles.x = 0.3
            root.addChildNode(needle)
        }
    }

    /// Soft house sill planter
    private static func addHouseSillPlanter(to root: SCNNode, at p: SCNVector3) {
        let box = SCNNode(geometry: SCNBox(width: 0.9, height: 0.22, length: 0.3, chamferRadius: 0.03))
        box.geometry?.firstMaterial = Materials3D.satin(RanchPalette.terracotta, roughness: 0.8)
        box.position = p + SCNVector3(0, 1.3, 1.65)
        box.castsShadow = true
        root.addChildNode(box)
        let blooms = SCNNode(geometry: SCNSphere(radius: 0.2))
        blooms.geometry?.firstMaterial = Materials3D.foliage(RanchPalette.sage)
        blooms.position = box.position + SCNVector3(0, 0.2, 0)
        blooms.scale = SCNVector3(1.5, 0.6, 0.8)
        root.addChildNode(blooms)
    }

    /// Soft race mile markers
    private static func addRaceMileMarker(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for z in [-20.0, 0.0, 20.0] as [Float] {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.06, height: 1.1))
            post.geometry?.firstMaterial = wood
            post.position = p + SCNVector3(14.0, 0.55, z)
            post.castsShadow = true
            root.addChildNode(post)
            let plate = SCNNode(geometry: SCNBox(width: 0.3, height: 0.2, length: 0.04, chamferRadius: 0.01))
            plate.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.65)
            plate.position = post.position + SCNVector3(0, 0.35, 0)
            root.addChildNode(plate)
        }
    }

    /// Soft lawn path disks (B14)
    private static func addLawnPathDisk(to root: SCNNode, at p: SCNVector3) {
        let stone = Materials3D.matte(RanchPalette.stone, roughness: 0.92)
        for i in 0..<6 {
            let angle = Float(i) / 6.0 * Float.pi * 2
            let disk = SCNNode(geometry: SCNCylinder(radius: 0.22, height: 0.05))
            disk.geometry?.firstMaterial = stone
            disk.position = p + SCNVector3(cos(angle) * 1.2, 0.03, sin(angle) * 1.2 + 0.5)
            disk.castsShadow = true
            root.addChildNode(disk)
        }
    }

    /// Soft jump wing numbers
    private static func addJumpWingNumber(to root: SCNNode, at p: SCNVector3) {
        for (i, x) in [(-3.5, 0), (3.5, 1)].enumerated() {
            let plate = SCNNode(geometry: SCNBox(width: 0.25, height: 0.3, length: 0.04, chamferRadius: 0.01))
            plate.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.65)
            plate.position = p + SCNVector3(Float(x.0), 1.2, 0.2)
            plate.castsShadow = true
            root.addChildNode(plate)
        }
    }

    /// Soft pasture fence braces (B11)
    private static func addPastureFenceBrace(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for x in [-5.0, 5.0] as [Float] {
            let brace = SCNNode(geometry: SCNBox(width: 0.1, height: 1.0, length: 0.08, chamferRadius: 0.02))
            brace.geometry?.firstMaterial = wood
            brace.position = p + SCNVector3(x, 0.55, -4.0)
            brace.eulerAngles.z = x > 0 ? -0.4 : 0.4
            brace.castsShadow = true
            root.addChildNode(brace)
            let bolt = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 0.08))
            bolt.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.6)
            bolt.eulerAngles.x = .pi / 2
            bolt.position = brace.position + SCNVector3(0, 0.3, 0.05)
            root.addChildNode(bolt)
        }
    }

    /// Soft cave lichen patches (B15/B111)
    private static func addCaveLichenPatch(to root: SCNNode, at p: SCNVector3) {
        let lichen = Materials3D.foliage(RanchPalette.sage)
        lichen.roughness.contents = 0.96
        for i in 0..<6 {
            let patch = SCNNode(geometry: SCNSphere(radius: CGFloat(0.1 + Float(i % 3) * 0.04)))
            patch.geometry?.firstMaterial = lichen
            patch.position = p + SCNVector3(4.5 + Float(i) * 0.25, 0.9 + Float(i % 2) * 0.4, -2.0)
            patch.scale = SCNVector3(1.3, 0.35, 1.0)
            patch.castsShadow = true
            root.addChildNode(patch)
        }
    }

    /// Soft town lamp brackets
    private static func addTownLampBracket(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.55)
        for x in [-3.5, 3.5] as [Float] {
            let arm = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 0.45))
            arm.geometry?.firstMaterial = metal
            arm.eulerAngles.z = .pi / 2
            arm.position = p + SCNVector3(x, 2.5, 1.8)
            arm.castsShadow = true
            root.addChildNode(arm)
            let globe = SCNNode(geometry: SCNSphere(radius: 0.14))
            globe.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.35)
            globe.position = arm.position + SCNVector3(0.2 * (x > 0 ? -1 : 1), -0.1, 0)
            root.addChildNode(globe)
        }
    }

    /// Soft Mark dive mask strap rack (B108)
    private static func addMarkMaskStrap(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        let rack = SCNNode(geometry: SCNBox(width: 0.5, height: 0.08, length: 0.12, chamferRadius: 0.02))
        rack.geometry?.firstMaterial = wood
        rack.position = p + SCNVector3(-1.0, 1.2, -0.8)
        rack.castsShadow = true
        root.addChildNode(rack)
        for i in 0..<3 {
            let mask = SCNNode(geometry: SCNTorus(ringRadius: 0.09, pipeRadius: 0.02))
            mask.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.3)
            mask.position = rack.position + SCNVector3(-0.15 + Float(i) * 0.15, -0.12, 0)
            root.addChildNode(mask)
        }
    }

    /// Soft orchard prop hooks
    private static func addOrchardPropHook(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.55)
        for i in 0..<4 {
            let hook = SCNNode(geometry: SCNTorus(ringRadius: 0.04, pipeRadius: 0.01))
            hook.geometry?.firstMaterial = metal
            hook.position = p + SCNVector3(-2.5, 1.5 - Float(i) * 0.25, 0.5)
            hook.castsShadow = true
            root.addChildNode(hook)
        }
    }

    /// Soft Frank garden hose bib
    private static func addFrankHoseBib(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.6)
        let pipe = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 0.3))
        pipe.geometry?.firstMaterial = metal
        pipe.eulerAngles.z = .pi / 2
        pipe.position = p + SCNVector3(0.5, 0.6, -0.8)
        pipe.castsShadow = true
        root.addChildNode(pipe)
        let valve = SCNNode(geometry: SCNTorus(ringRadius: 0.05, pipeRadius: 0.012))
        valve.geometry?.firstMaterial = metal
        valve.position = pipe.position + SCNVector3(0.08, 0.05, 0)
        root.addChildNode(valve)
    }

    /// Soft beach kelp pile (B109/B110)
    private static func addBeachKelpPile(to root: SCNNode, at p: SCNVector3) {
        let kelp = Materials3D.foliage(RanchPalette.sageDeep)
        for i in 0..<6 {
            let strand = SCNNode(geometry: SCNCylinder(radius: 0.02, height: CGFloat(0.4 + Float(i % 3) * 0.1)))
            strand.geometry?.firstMaterial = kelp
            strand.position = p + SCNVector3(-1.5 + Float(i) * 0.2, 0.2, -2.5)
            strand.eulerAngles.z = Float(i) * 0.15 - 0.3
            strand.castsShadow = true
            root.addChildNode(strand)
        }
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.97
        let pad = SCNNode(geometry: SCNCylinder(radius: 0.7, height: 0.03))
        pad.geometry?.firstMaterial = dirt
        pad.position = p + SCNVector3(-1.0, 0.015, -2.5)
        root.addChildNode(pad)
    }

    /// Soft Abby arena sand edge (B15)
    private static func addAbbySandEdge(to root: SCNNode, at p: SCNVector3) {
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.97
        for i in 0..<8 {
            let angle = Float(i) / 8.0 * Float.pi * 2
            let mound = SCNNode(geometry: SCNSphere(radius: 0.25))
            mound.geometry?.firstMaterial = dirt
            mound.position = p + SCNVector3(cos(angle) * 7.5, 0.08, sin(angle) * 4.5)
            mound.scale = SCNVector3(1.5, 0.35, 1.2)
            mound.castsShadow = true
            root.addChildNode(mound)
        }
    }

    /// Soft Olivia chute latch (B11)
    private static func addOliviaChuteLatch(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.65)
        let latch = SCNNode(geometry: SCNBox(width: 0.15, height: 0.08, length: 0.05, chamferRadius: 0.01))
        latch.geometry?.firstMaterial = metal
        latch.position = p + SCNVector3(1.55, 0.7, -4.5)
        latch.castsShadow = true
        root.addChildNode(latch)
        let handle = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 0.12))
        handle.geometry?.firstMaterial = metal
        handle.eulerAngles.z = .pi / 2
        handle.position = latch.position + SCNVector3(0.08, 0, 0.03)
        root.addChildNode(handle)
    }

    /// Soft barn Dutch strike plate (B11)
    private static func addBarnDutchStrike(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.6)
        let strike = SCNNode(geometry: SCNBox(width: 0.08, height: 0.2, length: 0.04, chamferRadius: 0.01))
        strike.geometry?.firstMaterial = metal
        strike.position = p + SCNVector3(-1.55, 1.0, -1.35)
        strike.castsShadow = true
        root.addChildNode(strike)
        let slot = SCNNode(geometry: SCNBox(width: 0.03, height: 0.1, length: 0.02, chamferRadius: 0.005))
        slot.geometry?.firstMaterial = Materials3D.matte(RanchPalette.bark, roughness: 0.9)
        slot.position = strike.position + SCNVector3(0, 0, 0.03)
        root.addChildNode(slot)
    }

    /// Soft plaza fountain edge stones (B14)
    private static func addPlazaFountainEdge(to root: SCNNode, at p: SCNVector3) {
        let stone = Materials3D.matte(RanchPalette.stone, roughness: 0.93)
        for i in 0..<12 {
            let angle = Float(i) / 12.0 * Float.pi * 2
            let rock = SCNNode(geometry: SCNSphere(radius: 0.12))
            rock.geometry?.firstMaterial = stone
            rock.position = p + SCNVector3(cos(angle) * 1.6, 0.1, sin(angle) * 1.6 - 0.3)
            rock.scale = SCNVector3(1.2, 0.5, 1.0)
            rock.castsShadow = true
            root.addChildNode(rock)
        }
    }

    /// Soft Rosa feed bag
    private static func addRosaFeedBag(to root: SCNNode, at p: SCNVector3) {
        let bag = SCNNode(geometry: SCNBox(width: 0.4, height: 0.5, length: 0.3, chamferRadius: 0.05))
        bag.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.85)
        bag.position = p + SCNVector3(-2.0, 0.3, 1.2)
        bag.castsShadow = true
        root.addChildNode(bag)
        let tie = SCNNode(geometry: SCNTorus(ringRadius: 0.08, pipeRadius: 0.015))
        tie.geometry?.firstMaterial = Materials3D.satin(RanchPalette.bark, roughness: 0.8)
        tie.position = bag.position + SCNVector3(0, 0.28, 0)
        root.addChildNode(tie)
    }

    /// Soft Juan brush rack
    private static func addJuanBrushRack(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        let rack = SCNNode(geometry: SCNBox(width: 0.55, height: 0.08, length: 0.12, chamferRadius: 0.02))
        rack.geometry?.firstMaterial = wood
        rack.position = p + SCNVector3(1.0, 1.15, 0.7)
        rack.castsShadow = true
        root.addChildNode(rack)
        for i in 0..<4 {
            let brush = SCNNode(geometry: SCNCylinder(radius: 0.025, height: 0.28))
            brush.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            brush.position = rack.position + SCNVector3(-0.18 + Float(i) * 0.12, 0.15, 0)
            root.addChildNode(brush)
        }
    }

    /// Soft Mary tin row
    private static func addMaryTinRow(to root: SCNNode, at p: SCNVector3) {
        for i in 0..<4 {
            let tin = SCNNode(geometry: SCNCylinder(radius: 0.06, height: 0.12))
            tin.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.5)
            tin.position = p + SCNVector3(0.2 + Float(i) * 0.18, 1.0, -0.5)
            tin.castsShadow = true
            root.addChildNode(tin)
        }
    }

    /// Soft Ray mirror frame
    private static func addRayMirrorFrame(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let frame = SCNNode(geometry: SCNBox(width: 0.55, height: 0.9, length: 0.08, chamferRadius: 0.02))
        frame.geometry?.firstMaterial = wood
        frame.position = p + SCNVector3(1.8, 1.1, -0.5)
        frame.castsShadow = true
        root.addChildNode(frame)
        let glass = SCNNode(geometry: SCNBox(width: 0.4, height: 0.7, length: 0.02, chamferRadius: 0.005))
        glass.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.12, metalness: 0.45)
        glass.position = frame.position + SCNVector3(0, 0, 0.05)
        root.addChildNode(glass)
    }

    /// Soft wash drain channel
    private static func addWashDrainChannel(to root: SCNNode, at p: SCNVector3) {
        let stone = Materials3D.matte(RanchPalette.stone, roughness: 0.9)
        let channel = SCNNode(geometry: SCNBox(width: 2.0, height: 0.08, length: 0.25, chamferRadius: 0.03))
        channel.geometry?.firstMaterial = stone
        channel.position = p + SCNVector3(0, 0.04, 1.5)
        channel.castsShadow = true
        root.addChildNode(channel)
        let grate = SCNNode(geometry: SCNBox(width: 0.4, height: 0.03, length: 0.2, chamferRadius: 0.01))
        grate.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.5)
        grate.position = channel.position + SCNVector3(0.8, 0.05, 0)
        root.addChildNode(grate)
    }

    /// Soft well coping ring (B14)
    private static func addWellCopingRing(to root: SCNNode, at p: SCNVector3) {
        let stone = Materials3D.matte(RanchPalette.stone, roughness: 0.93)
        for i in 0..<8 {
            let angle = Float(i) / 8.0 * Float.pi * 2
            let rock = SCNNode(geometry: SCNSphere(radius: 0.18))
            rock.geometry?.firstMaterial = stone
            rock.position = p + SCNVector3(cos(angle) * 0.9, 0.85, sin(angle) * 0.9)
            rock.scale = SCNVector3(1.3, 0.55, 1.1)
            rock.castsShadow = true
            root.addChildNode(rock)
        }
    }

    /// Soft wild meadow daisies
    private static func addWildMeadowDaisy(to root: SCNNode, at p: SCNVector3) {
        let foliage = Materials3D.foliage(RanchPalette.sage)
        for i in 0..<6 {
            let stem = SCNNode(geometry: SCNCylinder(radius: 0.015, height: 0.35))
            stem.geometry?.firstMaterial = foliage
            stem.position = p + SCNVector3(0.5 + Float(i) * 0.4, 0.2, -1.0 + Float(i % 2) * 0.3)
            stem.castsShadow = true
            root.addChildNode(stem)
            let bloom = SCNNode(geometry: SCNSphere(radius: 0.06))
            bloom.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.7)
            bloom.position = stem.position + SCNVector3(0, 0.2, 0)
            root.addChildNode(bloom)
            let center = SCNNode(geometry: SCNSphere(radius: 0.025))
            center.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.7)
            center.position = bloom.position + SCNVector3(0, 0.02, 0.03)
            root.addChildNode(center)
        }
    }

    /// Soft Gary pad rail
    private static func addGaryPadRail(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let rail = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 1.2))
        rail.geometry?.firstMaterial = wood
        rail.eulerAngles.z = .pi / 2
        rail.position = p + SCNVector3(0.5, 1.2, 1.5)
        rail.castsShadow = true
        root.addChildNode(rail)
        for i in 0..<2 {
            let pad = SCNNode(geometry: SCNBox(width: 0.45, height: 0.5, length: 0.08, chamferRadius: 0.02))
            pad.geometry?.firstMaterial = Materials3D.satin(
                [RanchPalette.terracotta, RanchPalette.sage][i], roughness: 0.8
            )
            pad.position = rail.position + SCNVector3(-0.25 + Float(i) * 0.5, -0.2, 0.05)
            root.addChildNode(pad)
        }
    }

    /// Soft jump standard pins
    private static func addJumpStandardPin(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.6)
        for x in [-2.5, 2.5] as [Float] {
            for y in [0.6, 0.9, 1.2] as [Float] {
                let pin = SCNNode(geometry: SCNCylinder(radius: 0.015, height: 0.1))
                pin.geometry?.firstMaterial = metal
                pin.eulerAngles.x = .pi / 2
                pin.position = p + SCNVector3(x, y, 0)
                pin.castsShadow = true
                root.addChildNode(pin)
            }
        }
    }

    /// Soft race rail ties
    private static func addRaceRailTie(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for z in [-15.0, -5.0, 5.0, 15.0] as [Float] {
            let tie = SCNNode(geometry: SCNBox(width: 0.15, height: 0.12, length: 0.8, chamferRadius: 0.02))
            tie.geometry?.firstMaterial = wood
            tie.position = p + SCNVector3(11.8, 0.5, z)
            tie.castsShadow = true
            root.addChildNode(tie)
        }
    }

    /// Soft pasture hay cradle
    private static func addPastureHayCradle(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let cradle = SCNNode(geometry: SCNBox(width: 1.2, height: 0.5, length: 0.8, chamferRadius: 0.04))
        cradle.geometry?.firstMaterial = wood
        cradle.position = p + SCNVector3(3.0, 0.3, -2.0)
        cradle.castsShadow = true
        root.addChildNode(cradle)
        let hay = SCNNode(geometry: SCNBox(width: 1.0, height: 0.4, length: 0.6, chamferRadius: 0.05))
        hay.geometry?.firstMaterial = Materials3D.hay()
        hay.position = cradle.position + SCNVector3(0, 0.35, 0)
        root.addChildNode(hay)
    }

    /// Soft house boot tray
    private static func addHouseBootTray(to root: SCNNode, at p: SCNVector3) {
        let tray = SCNNode(geometry: SCNBox(width: 0.7, height: 0.05, length: 0.4, chamferRadius: 0.02))
        tray.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.55)
        tray.position = p + SCNVector3(-1.2, 0.04, 1.9)
        tray.castsShadow = true
        root.addChildNode(tray)
        for i in 0..<2 {
            let boot = SCNNode(geometry: SCNBox(width: 0.14, height: 0.25, length: 0.28, chamferRadius: 0.03))
            boot.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.8)
            boot.position = tray.position + SCNVector3(-0.18 + Float(i) * 0.36, 0.15, 0)
            root.addChildNode(boot)
        }
    }

    /// Soft forest root curls (B14)
    private static func addForestRootCurl(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for i in 0..<4 {
            let rootNode = SCNNode(geometry: SCNTorus(ringRadius: 0.25, pipeRadius: 0.04))
            rootNode.geometry?.firstMaterial = wood
            rootNode.position = p + SCNVector3(-4.0 + Float(i) * 0.6, 0.08, 1.5)
            rootNode.eulerAngles.x = .pi / 2
            rootNode.eulerAngles.z = Float(i) * 0.5
            rootNode.castsShadow = true
            root.addChildNode(rootNode)
        }
    }

    /// Soft cave wall cracks (B111/B14)
    private static func addCaveWallCrack(to root: SCNNode, at p: SCNVector3) {
        let stone = Materials3D.matte(RanchPalette.stone, roughness: 0.94)
        for i in 0..<5 {
            let crack = SCNNode(geometry: SCNBox(width: 0.04, height: CGFloat(0.4 + Float(i % 3) * 0.15), length: 0.08, chamferRadius: 0.01))
            crack.geometry?.firstMaterial = stone
            crack.position = p + SCNVector3(5.8, 0.8 + Float(i) * 0.2, -1.0 - Float(i) * 0.15)
            crack.eulerAngles.z = Float(i) * 0.1 - 0.2
            crack.castsShadow = true
            root.addChildNode(crack)
        }
    }

    /// Soft town flower soil (B15)
    private static func addTownFlowerSoil(to root: SCNNode, at p: SCNVector3) {
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.97
        for x in [-2.5, 2.5] as [Float] {
            let soil = SCNNode(geometry: SCNCylinder(radius: 0.3, height: 0.1))
            soil.geometry?.firstMaterial = dirt
            soil.position = p + SCNVector3(x, 0.45, 2.2)
            soil.castsShadow = true
            root.addChildNode(soil)
            let bloom = SCNNode(geometry: SCNSphere(radius: 0.2))
            bloom.geometry?.firstMaterial = Materials3D.foliage(RanchPalette.sage)
            bloom.position = soil.position + SCNVector3(0, 0.2, 0)
            bloom.scale = SCNVector3(1.1, 0.7, 1.1)
            root.addChildNode(bloom)
        }
    }

    /// Soft lawn cloche glass dome
    private static func addLawnClocheGlass(to root: SCNNode, at p: SCNVector3) {
        let dome = SCNNode(geometry: SCNSphere(radius: 0.35))
        dome.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.2, metalness: 0.15)
        dome.position = p + SCNVector3(-2.0, 0.35, 1.2)
        dome.scale = SCNVector3(1.0, 0.7, 1.0)
        dome.castsShadow = true
        root.addChildNode(dome)
        let rim = SCNNode(geometry: SCNTorus(ringRadius: 0.35, pipeRadius: 0.02))
        rim.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.5)
        rim.position = dome.position + SCNVector3(0, -0.2, 0)
        root.addChildNode(rim)
    }

    /// Soft Abby judge table
    private static func addAbbyJudgeTable(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let top = SCNNode(geometry: SCNBox(width: 0.9, height: 0.06, length: 0.5, chamferRadius: 0.02))
        top.geometry?.firstMaterial = wood
        top.position = p + SCNVector3(6.0, 0.85, -3.0)
        top.castsShadow = true
        root.addChildNode(top)
        for x in [-0.35, 0.35] as [Float] {
            let leg = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 0.8))
            leg.geometry?.firstMaterial = wood
            leg.position = top.position + SCNVector3(x, -0.4, 0)
            root.addChildNode(leg)
        }
        let clipboard = SCNNode(geometry: SCNBox(width: 0.25, height: 0.02, length: 0.35, chamferRadius: 0.01))
        clipboard.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.7)
        clipboard.position = top.position + SCNVector3(0, 0.04, 0)
        root.addChildNode(clipboard)
    }

    /// Soft Olivia barrel wedge stop
    private static func addOliviaBarrelWedge(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for (x, z) in [(-2.2, 0.0), (0.0, 2.7), (2.2, 0.0)] as [(Float, Float)] {
            let wedge = SCNNode(geometry: SCNBox(width: 0.2, height: 0.15, length: 0.3, chamferRadius: 0.02))
            wedge.geometry?.firstMaterial = wood
            wedge.position = p + SCNVector3(x, 0.1, z)
            wedge.eulerAngles.x = -0.3
            wedge.castsShadow = true
            root.addChildNode(wedge)
        }
    }

    /// Soft barn Dutch hinge strap (B11)
    private static func addBarnDutchHingeStrap(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.65)
        for y in [0.5, 1.1] as [Float] {
            let strap = SCNNode(geometry: SCNBox(width: 0.2, height: 0.08, length: 0.04, chamferRadius: 0.01))
            strap.geometry?.firstMaterial = metal
            strap.position = p + SCNVector3(-2.0, y, -1.4)
            strap.castsShadow = true
            root.addChildNode(strap)
            let pin = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 0.1))
            pin.geometry?.firstMaterial = metal
            pin.position = strap.position + SCNVector3(-0.1, 0, 0)
            root.addChildNode(pin)
        }
    }

    /// Soft beach sand ridge (B15)
    private static func addBeachSandRidge(to root: SCNNode, at p: SCNVector3) {
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.97
        for i in 0..<6 {
            let mound = SCNNode(geometry: SCNSphere(radius: 0.35))
            mound.geometry?.firstMaterial = dirt
            mound.position = p + SCNVector3(-3.0 + Float(i) * 0.7, 0.1, 3.0)
            mound.scale = SCNVector3(1.6, 0.35, 1.0)
            mound.castsShadow = true
            root.addChildNode(mound)
        }
    }

    /// Soft Mark dive fin rack (B108)
    private static func addMarkFinRack(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let rack = SCNNode(geometry: SCNBox(width: 0.7, height: 0.1, length: 0.2, chamferRadius: 0.02))
        rack.geometry?.firstMaterial = wood
        rack.position = p + SCNVector3(1.5, 0.9, 1.0)
        rack.castsShadow = true
        root.addChildNode(rack)
        for i in 0..<3 {
            let fin = SCNNode(geometry: SCNBox(width: 0.16, height: 0.5, length: 0.04, chamferRadius: 0.02))
            fin.geometry?.firstMaterial = Materials3D.satin(RanchPalette.sageDeep, roughness: 0.65)
            fin.position = rack.position + SCNVector3(-0.2 + Float(i) * 0.2, -0.25, 0)
            root.addChildNode(fin)
        }
    }

    /// Soft orchard hand cart
    private static func addOrchardHandCart(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        let bed = SCNNode(geometry: SCNBox(width: 0.8, height: 0.15, length: 0.5, chamferRadius: 0.03))
        bed.geometry?.firstMaterial = wood
        bed.position = p + SCNVector3(-1.5, 0.35, -1.0)
        bed.castsShadow = true
        root.addChildNode(bed)
        for x in [-0.3, 0.3] as [Float] {
            let wheel = SCNNode(geometry: SCNTorus(ringRadius: 0.15, pipeRadius: 0.03))
            wheel.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.5, metalness: 0.3)
            wheel.position = bed.position + SCNVector3(x, -0.2, 0)
            wheel.eulerAngles.y = .pi / 2
            root.addChildNode(wheel)
        }
        let handle = SCNNode(geometry: SCNCylinder(radius: 0.025, height: 0.7))
        handle.geometry?.firstMaterial = wood
        handle.eulerAngles.z = 0.8
        handle.position = bed.position + SCNVector3(-0.5, 0.25, 0)
        root.addChildNode(handle)
    }

    /// Soft Frank trellis crossbars
    private static func addFrankTrellisCross(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for y in [0.6, 1.0, 1.4] as [Float] {
            let cross = SCNNode(geometry: SCNBox(width: 1.8, height: 0.04, length: 0.04, chamferRadius: 0.01))
            cross.geometry?.firstMaterial = wood
            cross.position = p + SCNVector3(-0.5, y, -1.5)
            cross.castsShadow = true
            root.addChildNode(cross)
        }
    }

    /// Soft plaza cobble pad (B14/B15)
    private static func addPlazaCobblePad(to root: SCNNode, at p: SCNVector3) {
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.97
        let pad = SCNNode(geometry: SCNCylinder(radius: 2.2, height: 0.03))
        pad.geometry?.firstMaterial = dirt
        pad.position = p + SCNVector3(0, 0.015, 0)
        pad.castsShadow = true
        root.addChildNode(pad)
        let stone = Materials3D.matte(RanchPalette.stone, roughness: 0.93)
        for i in 0..<8 {
            let rock = SCNNode(geometry: SCNSphere(radius: 0.12))
            rock.geometry?.firstMaterial = stone
            rock.position = p + SCNVector3(-1.2 + Float(i) * 0.35, 0.06, 1.5)
            rock.scale = SCNVector3(1.3, 0.4, 1.1)
            root.addChildNode(rock)
        }
    }

    /// Soft race winner flags
    private static func addRaceWinnerFlag(to root: SCNNode, at p: SCNVector3) {
        for x in [-1.5, 1.5] as [Float] {
            let pole = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 2.0))
            pole.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            pole.position = p + SCNVector3(x, 1.0, 11.5)
            pole.castsShadow = true
            root.addChildNode(pole)
            let flag = SCNNode(geometry: SCNBox(width: 0.4, height: 0.28, length: 0.02, chamferRadius: 0.005))
            flag.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.65)
            flag.position = pole.position + SCNVector3(0.22, 0.7, 0)
            root.addChildNode(flag)
        }
    }

    /// Soft jump ground cups
    private static func addJumpGroundCup(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for i in 0..<3 {
            let cup = SCNNode(geometry: SCNBox(width: 0.15, height: 0.12, length: 0.2, chamferRadius: 0.02))
            cup.geometry?.firstMaterial = wood
            cup.position = p + SCNVector3(-1.0 + Float(i) * 1.0, 0.08, -0.5)
            cup.castsShadow = true
            root.addChildNode(cup)
        }
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.97
        let pad = SCNNode(geometry: SCNCylinder(radius: 2.0, height: 0.03))
        pad.geometry?.firstMaterial = dirt
        pad.position = p + SCNVector3(0, 0.015, -0.5)
        root.addChildNode(pad)
    }

    /// Soft pasture gate latch (B11)
    private static func addPastureGateLatch(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.65)
        let latch = SCNNode(geometry: SCNBox(width: 0.18, height: 0.08, length: 0.05, chamferRadius: 0.01))
        latch.geometry?.firstMaterial = metal
        latch.position = p + SCNVector3(4.0, 0.85, -3.5)
        latch.castsShadow = true
        root.addChildNode(latch)
        let handle = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 0.12))
        handle.geometry?.firstMaterial = metal
        handle.eulerAngles.z = .pi / 2
        handle.position = latch.position + SCNVector3(0.1, 0, 0.03)
        root.addChildNode(handle)
    }

    /// Soft wash pail hook
    private static func addWashPailHook(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.6)
        let hook = SCNNode(geometry: SCNTorus(ringRadius: 0.06, pipeRadius: 0.015))
        hook.geometry?.firstMaterial = metal
        hook.position = p + SCNVector3(1.2, 1.3, 0.3)
        hook.castsShadow = true
        root.addChildNode(hook)
        let pail = SCNNode(geometry: SCNCylinder(radius: 0.16, height: 0.28))
        pail.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.45, metalness: 0.4)
        pail.position = hook.position + SCNVector3(0, -0.3, 0)
        root.addChildNode(pail)
    }

    /// Soft Rosa halter shelf
    private static func addRosaHalterShelf(to root: SCNNode, at p: SCNVector3) {
        let shelf = SCNNode(geometry: SCNBox(width: 0.7, height: 0.06, length: 0.25, chamferRadius: 0.015))
        shelf.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        shelf.position = p + SCNVector3(-1.5, 1.4, 0.3)
        shelf.castsShadow = true
        root.addChildNode(shelf)
        for i in 0..<3 {
            let hook = SCNNode(geometry: SCNTorus(ringRadius: 0.035, pipeRadius: 0.01))
            hook.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.55)
            hook.position = shelf.position + SCNVector3(-0.2 + Float(i) * 0.2, -0.08, 0)
            root.addChildNode(hook)
        }
    }

    /// Soft Juan water hose coil
    private static func addJuanWaterHose(to root: SCNNode, at p: SCNVector3) {
        let coil = SCNNode(geometry: SCNTorus(ringRadius: 0.25, pipeRadius: 0.035))
        coil.geometry?.firstMaterial = Materials3D.satin(RanchPalette.sageDeep, roughness: 0.7)
        coil.position = p + SCNVector3(-0.8, 0.12, 1.5)
        coil.eulerAngles.x = .pi / 2
        coil.castsShadow = true
        root.addChildNode(coil)
        let coil2 = SCNNode(geometry: SCNTorus(ringRadius: 0.18, pipeRadius: 0.03))
        coil2.geometry?.firstMaterial = Materials3D.satin(RanchPalette.sageDeep, roughness: 0.7)
        coil2.position = coil.position + SCNVector3(0, 0.06, 0)
        coil2.eulerAngles.x = .pi / 2
        root.addChildNode(coil2)
    }

    /// Soft Mary treat scoop
    private static func addMaryTreatScoop(to root: SCNNode, at p: SCNVector3) {
        let scoop = SCNNode(geometry: SCNBox(width: 0.2, height: 0.06, length: 0.28, chamferRadius: 0.025))
        scoop.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.5)
        scoop.position = p + SCNVector3(0.8, 0.95, 0.3)
        scoop.eulerAngles.x = -0.35
        scoop.castsShadow = true
        root.addChildNode(scoop)
        let handle = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 0.25))
        handle.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        handle.position = scoop.position + SCNVector3(0, 0.04, -0.15)
        handle.eulerAngles.x = 1.0
        root.addChildNode(handle)
    }

    /// Soft Ray dress form base
    private static func addRayDressFormBase(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let base = SCNNode(geometry: SCNCylinder(radius: 0.28, height: 0.1))
        base.geometry?.firstMaterial = wood
        base.position = p + SCNVector3(-1.5, 0.06, -0.5)
        base.castsShadow = true
        root.addChildNode(base)
        let pole = SCNNode(geometry: SCNCylinder(radius: 0.035, height: 1.2))
        pole.geometry?.firstMaterial = wood
        pole.position = base.position + SCNVector3(0, 0.65, 0)
        root.addChildNode(pole)
    }

    /// Soft cave stalactites (B111/B14)
    private static func addCaveStalactite(to root: SCNNode, at p: SCNVector3) {
        let stone = Materials3D.matte(RanchPalette.stone, roughness: 0.94)
        for i in 0..<5 {
            let tip = SCNNode(geometry: SCNCone(topRadius: 0.02, bottomRadius: CGFloat(0.1 + Float(i % 3) * 0.03), height: CGFloat(0.4 + Float(i % 2) * 0.2)))
            tip.geometry?.firstMaterial = stone
            tip.position = p + SCNVector3(5.0 + Float(i) * 0.3, 2.0 - Float(i % 2) * 0.2, -1.5)
            tip.eulerAngles.x = .pi
            tip.castsShadow = true
            root.addChildNode(tip)
        }
    }

    /// Soft forest moss pad (B15)
    private static func addForestMossPad(to root: SCNNode, at p: SCNVector3) {
        let moss = Materials3D.foliage(RanchPalette.sageDeep)
        moss.roughness.contents = 0.96
        for i in 0..<6 {
            let clump = SCNNode(geometry: SCNSphere(radius: CGFloat(0.15 + Float(i % 2) * 0.05)))
            clump.geometry?.firstMaterial = moss
            clump.position = p + SCNVector3(2.0 + Float(i) * 0.4, 0.07, -4.0 + Float(i % 3) * 0.25)
            clump.scale = SCNVector3(1.4, 0.4, 1.2)
            clump.castsShadow = true
            root.addChildNode(clump)
        }
    }

    /// Soft town cobble strip (B14)
    private static func addTownCobbleStrip(to root: SCNNode, at p: SCNVector3) {
        let stone = Materials3D.matte(RanchPalette.stone, roughness: 0.93)
        for i in 0..<8 {
            let rock = SCNNode(geometry: SCNSphere(radius: CGFloat(0.11 + Float(i % 3) * 0.03)))
            rock.geometry?.firstMaterial = stone
            rock.position = p + SCNVector3(-5.0 + Float(i) * 0.5, 0.07, 0.5)
            rock.scale = SCNVector3(1.4, 0.45, 1.1)
            rock.castsShadow = true
            root.addChildNode(rock)
        }
    }

    /// Soft well bucket rope
    private static func addWellBucketRope(to root: SCNNode, at p: SCNVector3) {
        let rope = SCNNode(geometry: SCNCylinder(radius: 0.015, height: 1.2))
        rope.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.8)
        rope.position = p + SCNVector3(0.2, 0.8, 0)
        rope.castsShadow = true
        root.addChildNode(rope)
        let bucket = SCNNode(geometry: SCNCylinder(radius: 0.15, height: 0.28))
        bucket.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        bucket.position = rope.position + SCNVector3(0, -0.7, 0)
        root.addChildNode(bucket)
        let handle = SCNNode(geometry: SCNTorus(ringRadius: 0.12, pipeRadius: 0.015))
        handle.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.5)
        handle.position = bucket.position + SCNVector3(0, 0.2, 0)
        root.addChildNode(handle)
    }

    /// Soft Abby letter stake bases
    private static func addAbbyLetterStakeBase(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for (x, z) in [(-5.0, 4.0), (5.0, 4.0), (-5.0, -4.0), (5.0, -4.0)] as [(Float, Float)] {
            let base = SCNNode(geometry: SCNCylinder(radius: 0.12, height: 0.1))
            base.geometry?.firstMaterial = wood
            base.position = p + SCNVector3(x, 0.05, z)
            base.castsShadow = true
            root.addChildNode(base)
        }
    }

    /// Soft Olivia alley practice mirror
    private static func addOliviaAlleyMirror(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let frame = SCNNode(geometry: SCNBox(width: 0.8, height: 1.5, length: 0.08, chamferRadius: 0.02))
        frame.geometry?.firstMaterial = wood
        frame.position = p + SCNVector3(-4.0, 0.9, 0)
        frame.castsShadow = true
        root.addChildNode(frame)
        let glass = SCNNode(geometry: SCNBox(width: 0.65, height: 1.3, length: 0.02, chamferRadius: 0.005))
        glass.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.12, metalness: 0.45)
        glass.position = frame.position + SCNVector3(0, 0, 0.05)
        root.addChildNode(glass)
    }

    /// Soft barn Dutch latch bar (B11)
    private static func addBarnDutchLatchBar(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.65)
        let bar = SCNNode(geometry: SCNBox(width: 0.35, height: 0.06, length: 0.04, chamferRadius: 0.01))
        bar.geometry?.firstMaterial = metal
        bar.position = p + SCNVector3(-1.65, 0.9, -1.35)
        bar.castsShadow = true
        root.addChildNode(bar)
        let pivot = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 0.08))
        pivot.geometry?.firstMaterial = metal
        pivot.position = bar.position + SCNVector3(-0.15, 0, 0)
        root.addChildNode(pivot)
    }

    /// Soft beach tide staff
    private static func addBeachTideStaff(to root: SCNNode, at p: SCNVector3) {
        let post = SCNNode(geometry: SCNCylinder(radius: 0.08, height: 1.5))
        post.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        post.position = p + SCNVector3(2.0, 0.5, 3.5)
        post.eulerAngles.z = 0.1
        post.castsShadow = true
        root.addChildNode(post)
        for i in 0..<4 {
            let mark = SCNNode(geometry: SCNBox(width: 0.2, height: 0.03, length: 0.04, chamferRadius: 0.005))
            mark.geometry?.firstMaterial = Materials3D.satin(RanchPalette.ochre, roughness: 0.7)
            mark.position = post.position + SCNVector3(0.08, -0.4 + Float(i) * 0.3, 0)
            root.addChildNode(mark)
        }
    }

    /// Soft Gary blanket pegs
    private static func addGaryBlanketPeg(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        for i in 0..<4 {
            let peg = SCNNode(geometry: SCNCylinder(radius: 0.025, height: 0.18))
            peg.geometry?.firstMaterial = wood
            peg.eulerAngles.x = .pi / 2
            peg.position = p + SCNVector3(-1.0 + Float(i) * 0.3, 1.35, 0.8)
            peg.castsShadow = true
            root.addChildNode(peg)
        }
    }

    /// Soft house porch spindles
    private static func addHousePorchSpindle(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for i in 0..<5 {
            let spindle = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 0.7))
            spindle.geometry?.firstMaterial = wood
            spindle.position = p + SCNVector3(-1.5 + Float(i) * 0.4, 0.55, 2.1)
            spindle.castsShadow = true
            root.addChildNode(spindle)
            let bead = SCNNode(geometry: SCNSphere(radius: 0.045))
            bead.geometry?.firstMaterial = wood
            bead.position = spindle.position + SCNVector3(0, 0.1, 0)
            root.addChildNode(bead)
        }
    }

    /// Soft lawn tap stem
    private static func addLawnTapStem(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.6)
        let stem = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 0.55))
        stem.geometry?.firstMaterial = metal
        stem.position = p + SCNVector3(1.8, 0.3, -1.2)
        stem.castsShadow = true
        root.addChildNode(stem)
        let spout = SCNNode(geometry: SCNCylinder(radius: 0.025, height: 0.2))
        spout.geometry?.firstMaterial = metal
        spout.eulerAngles.z = .pi / 2
        spout.position = stem.position + SCNVector3(0.1, 0.2, 0)
        root.addChildNode(spout)
        let handle = SCNNode(geometry: SCNTorus(ringRadius: 0.05, pipeRadius: 0.012))
        handle.geometry?.firstMaterial = metal
        handle.position = stem.position + SCNVector3(0, 0.3, 0)
        root.addChildNode(handle)
    }

    /// Soft wild meadow rocks (B14)
    private static func addWildMeadowRock(to root: SCNNode, at p: SCNVector3) {
        let stone = Materials3D.matte(RanchPalette.stone, roughness: 0.93)
        for i in 0..<6 {
            let rock = SCNNode(geometry: SCNSphere(radius: CGFloat(0.15 + Float(i % 3) * 0.05)))
            rock.geometry?.firstMaterial = stone
            rock.position = p + SCNVector3(-3.0 + Float(i) * 0.7, 0.1, 1.5 + Float(i % 2) * 0.4)
            rock.scale = SCNVector3(1.4, 0.55, 1.2)
            rock.castsShadow = true
            root.addChildNode(rock)
        }
    }

    /// Soft jump wing brace pins
    private static func addJumpWingBracePin(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.6)
        for x in [-3.0, 3.0] as [Float] {
            let pin = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 0.15))
            pin.geometry?.firstMaterial = metal
            pin.eulerAngles.x = .pi / 2
            pin.position = p + SCNVector3(x, 0.7, 0.4)
            pin.castsShadow = true
            root.addChildNode(pin)
            let washer = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 0.015))
            washer.geometry?.firstMaterial = metal
            washer.eulerAngles.x = .pi / 2
            washer.position = pin.position + SCNVector3(0, 0, 0.04)
            root.addChildNode(washer)
        }
    }

    /// Soft race rail cap knobs
    private static func addRaceRailCapKnob(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for z in [-12.0, 0.0, 12.0] as [Float] {
            let knob = SCNNode(geometry: SCNSphere(radius: 0.1))
            knob.geometry?.firstMaterial = wood
            knob.position = p + SCNVector3(-12.0, 0.95, z)
            knob.castsShadow = true
            root.addChildNode(knob)
        }
    }

    /// Soft pasture salt tray
    private static func addPastureSaltTray(to root: SCNNode, at p: SCNVector3) {
        let tray = SCNNode(geometry: SCNBox(width: 0.5, height: 0.1, length: 0.4, chamferRadius: 0.03))
        tray.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        tray.position = p + SCNVector3(-3.5, 0.15, 2.5)
        tray.castsShadow = true
        root.addChildNode(tray)
        let salt = SCNNode(geometry: SCNBox(width: 0.35, height: 0.12, length: 0.28, chamferRadius: 0.03))
        salt.geometry?.firstMaterial = Materials3D.matte(RanchPalette.cream, roughness: 0.93)
        salt.position = tray.position + SCNVector3(0, 0.1, 0)
        root.addChildNode(salt)
    }

    /// Soft Frank seed flat box
    private static func addFrankSeedFlatBox(to root: SCNNode, at p: SCNVector3) {
        let box = SCNNode(geometry: SCNBox(width: 0.7, height: 0.1, length: 0.45, chamferRadius: 0.02))
        box.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.55)
        box.position = p + SCNVector3(1.2, 0.4, 1.2)
        box.castsShadow = true
        root.addChildNode(box)
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.97
        let soil = SCNNode(geometry: SCNBox(width: 0.6, height: 0.05, length: 0.35, chamferRadius: 0.01))
        soil.geometry?.firstMaterial = dirt
        soil.position = box.position + SCNVector3(0, 0.06, 0)
        root.addChildNode(soil)
        for i in 0..<8 {
            let sprout = SCNNode(geometry: SCNSphere(radius: 0.02))
            sprout.geometry?.firstMaterial = Materials3D.foliage(RanchPalette.sage)
            sprout.position = soil.position + SCNVector3(-0.2 + Float(i % 4) * 0.12, 0.04, -0.08 + Float(i / 4) * 0.14)
            root.addChildNode(sprout)
        }
    }

    /// Soft barn Dutch slide bolt (B11)
    private static func addBarnDutchSlideBolt(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.3, metalness: 0.7)
        let bolt = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 0.28))
        bolt.geometry?.firstMaterial = metal
        bolt.eulerAngles.z = .pi / 2
        bolt.position = p + SCNVector3(1.55, 1.15, 2.05)
        bolt.castsShadow = true
        root.addChildNode(bolt)
        let knob = SCNNode(geometry: SCNSphere(radius: 0.035))
        knob.geometry?.firstMaterial = metal
        knob.position = bolt.position + SCNVector3(0.14, 0, 0)
        root.addChildNode(knob)
        let guide = SCNNode(geometry: SCNBox(width: 0.08, height: 0.06, length: 0.04, chamferRadius: 0.01))
        guide.geometry?.firstMaterial = metal
        guide.position = bolt.position + SCNVector3(-0.1, 0, 0)
        root.addChildNode(guide)
    }

    /// Soft Olivia alley mirror rim
    private static func addOliviaAlleyMirrorRim(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let frame = SCNNode(geometry: SCNBox(width: 0.7, height: 1.0, length: 0.06, chamferRadius: 0.02))
        frame.geometry?.firstMaterial = wood
        frame.position = p + SCNVector3(-2.2, 1.2, 0.3)
        frame.castsShadow = true
        root.addChildNode(frame)
        let glass = SCNNode(geometry: SCNBox(width: 0.55, height: 0.85, length: 0.02, chamferRadius: 0.01))
        glass.geometry?.firstMaterial = Materials3D.satin(RanchPalette.skySoft, roughness: 0.15, metalness: 0.2)
        glass.position = frame.position + SCNVector3(0, 0, 0.04)
        root.addChildNode(glass)
    }

    /// Soft dressage letter pads
    private static func addDressageLetterPad(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        for (dx, dz) in [(-10.0, 0.0), (10.0, 0.0), (0.0, -18.0), (0.0, 18.0)] as [(Float, Float)] {
            let foot = SCNNode(geometry: SCNCylinder(radius: 0.18, height: 0.08))
            foot.geometry?.firstMaterial = wood
            foot.position = p + SCNVector3(dx, 0.05, dz)
            foot.castsShadow = true
            root.addChildNode(foot)
        }
    }

    /// Soft beach tide pole
    private static func addBeachTidePole(to root: SCNNode, at p: SCNVector3) {
        let post = SCNNode(geometry: SCNCylinder(radius: 0.05, height: 1.1))
        post.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        post.position = p + SCNVector3(4.5, 0.55, -2.0)
        post.castsShadow = true
        root.addChildNode(post)
        let band = SCNNode(geometry: SCNTorus(ringRadius: 0.07, pipeRadius: 0.015))
        band.geometry?.firstMaterial = Materials3D.matte(RanchPalette.clay, roughness: 0.85)
        band.position = post.position + SCNVector3(0, 0.2, 0)
        root.addChildNode(band)
        let flag = SCNNode(geometry: SCNBox(width: 0.25, height: 0.15, length: 0.02, chamferRadius: 0.005))
        flag.geometry?.firstMaterial = Materials3D.matte(RanchPalette.skySoft, roughness: 0.75)
        flag.position = post.position + SCNVector3(0.15, 0.45, 0)
        root.addChildNode(flag)
    }

    /// Soft Rosa grain bin lid
    private static func addRosaGrainBinLid(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let bin = SCNNode(geometry: SCNCylinder(radius: 0.35, height: 0.7))
        bin.geometry?.firstMaterial = wood
        bin.position = p + SCNVector3(1.8, 0.4, -1.2)
        bin.castsShadow = true
        root.addChildNode(bin)
        let lid = SCNNode(geometry: SCNCylinder(radius: 0.38, height: 0.06))
        lid.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        lid.position = bin.position + SCNVector3(0, 0.38, 0)
        lid.castsShadow = true
        root.addChildNode(lid)
        let handle = SCNNode(geometry: SCNTorus(ringRadius: 0.06, pipeRadius: 0.012))
        handle.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.5)
        handle.position = lid.position + SCNVector3(0, 0.05, 0)
        root.addChildNode(handle)
    }

    /// Soft Mary treat jars
    private static func addMaryTreatJar(to root: SCNNode, at p: SCNVector3) {
        let glass = Materials3D.satin(RanchPalette.skySoft, roughness: 0.2, metalness: 0.15)
        for i in 0..<3 {
            let jar = SCNNode(geometry: SCNCylinder(radius: 0.08, height: 0.22))
            jar.geometry?.firstMaterial = glass
            jar.position = p + SCNVector3(-0.6 + Float(i) * 0.25, 0.85, 0.9)
            jar.castsShadow = true
            root.addChildNode(jar)
            let lid = SCNNode(geometry: SCNCylinder(radius: 0.085, height: 0.03))
            lid.geometry?.firstMaterial = Materials3D.matte(RanchPalette.clay, roughness: 0.8)
            lid.position = jar.position + SCNVector3(0, 0.12, 0)
            root.addChildNode(lid)
        }
    }

    /// Soft Juan breeding gate latch (B11)
    private static func addJuanBreedingGateLatch(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.3, metalness: 0.7)
        let plate = SCNNode(geometry: SCNBox(width: 0.12, height: 0.18, length: 0.04, chamferRadius: 0.01))
        plate.geometry?.firstMaterial = metal
        plate.position = p + SCNVector3(2.4, 1.0, 0.2)
        plate.castsShadow = true
        root.addChildNode(plate)
        let latch = SCNNode(geometry: SCNBox(width: 0.22, height: 0.05, length: 0.03, chamferRadius: 0.008))
        latch.geometry?.firstMaterial = metal
        latch.position = plate.position + SCNVector3(0.1, 0, 0.03)
        root.addChildNode(latch)
        let pivot = SCNNode(geometry: SCNCylinder(radius: 0.015, height: 0.05))
        pivot.geometry?.firstMaterial = metal
        pivot.eulerAngles.x = .pi / 2
        pivot.position = plate.position + SCNVector3(-0.02, 0, 0.03)
        root.addChildNode(pivot)
    }

    /// Soft Mark tool caddy
    private static func addMarkToolCaddy(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        let caddy = SCNNode(geometry: SCNBox(width: 0.55, height: 0.25, length: 0.35, chamferRadius: 0.03))
        caddy.geometry?.firstMaterial = wood
        caddy.position = p + SCNVector3(-1.5, 0.2, 1.0)
        caddy.castsShadow = true
        root.addChildNode(caddy)
        let handle = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 0.4))
        handle.geometry?.firstMaterial = wood
        handle.eulerAngles.z = .pi / 2
        handle.position = caddy.position + SCNVector3(0, 0.2, 0)
        root.addChildNode(handle)
        for i in 0..<3 {
            let tool = SCNNode(geometry: SCNCylinder(radius: 0.015, height: 0.35))
            tool.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.6)
            tool.position = caddy.position + SCNVector3(-0.15 + Float(i) * 0.15, 0.25, 0)
            tool.castsShadow = true
            root.addChildNode(tool)
        }
    }

    /// Soft Ray boutique hangers
    private static func addRayBoutiqueHanger(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.55)
        for i in 0..<4 {
            let hook = SCNNode(geometry: SCNCylinder(radius: 0.012, height: 0.12))
            hook.geometry?.firstMaterial = metal
            hook.eulerAngles.x = .pi / 2
            hook.position = p + SCNVector3(-0.9 + Float(i) * 0.35, 1.5, 0.7)
            hook.castsShadow = true
            root.addChildNode(hook)
            let tip = SCNNode(geometry: SCNSphere(radius: 0.02))
            tip.geometry?.firstMaterial = metal
            tip.position = hook.position + SCNVector3(0, 0, 0.06)
            root.addChildNode(tip)
        }
    }

    /// Soft town plaza bench legs
    private static func addTownPlazaBenchLeg(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let seat = SCNNode(geometry: SCNBox(width: 1.4, height: 0.08, length: 0.4, chamferRadius: 0.02))
        seat.geometry?.firstMaterial = wood
        seat.position = p + SCNVector3(2.5, 0.45, -1.5)
        seat.castsShadow = true
        root.addChildNode(seat)
        for dx in [-0.55, 0.55] as [Float] {
            let leg = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 0.42))
            leg.geometry?.firstMaterial = wood
            leg.position = seat.position + SCNVector3(dx, -0.25, 0)
            leg.castsShadow = true
            root.addChildNode(leg)
        }
    }

    /// Soft forest camp stools
    private static func addForestCampStool(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        for i in 0..<3 {
            let seat = SCNNode(geometry: SCNCylinder(radius: 0.18, height: 0.05))
            seat.geometry?.firstMaterial = wood
            seat.position = p + SCNVector3(-1.2 + Float(i) * 0.7, 0.35, 2.0)
            seat.castsShadow = true
            root.addChildNode(seat)
            for a in 0..<3 {
                let ang = Float(a) * 2.094
                let leg = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 0.35))
                leg.geometry?.firstMaterial = wood
                leg.position = seat.position + SCNVector3(cos(ang) * 0.12, -0.18, sin(ang) * 0.12)
                leg.eulerAngles.x = 0.25
                root.addChildNode(leg)
            }
        }
    }

    /// Soft barrel cone bases
    private static func addBarrelConeBase(to root: SCNNode, at p: SCNVector3) {
        let rubber = Materials3D.matte(RanchPalette.clay, roughness: 0.9)
        for (dx, dz) in [(-6.0, 0.0), (6.0, 0.0), (0.0, 8.0)] as [(Float, Float)] {
            let base = SCNNode(geometry: SCNCylinder(radius: 0.2, height: 0.06))
            base.geometry?.firstMaterial = rubber
            base.position = p + SCNVector3(dx, 0.04, dz)
            base.castsShadow = true
            root.addChildNode(base)
            let cone = SCNNode(geometry: SCNCone(topRadius: 0.02, bottomRadius: 0.12, height: 0.4))
            cone.geometry?.firstMaterial = Materials3D.matte(RanchPalette.clay, roughness: 0.75)
            cone.position = base.position + SCNVector3(0, 0.23, 0)
            root.addChildNode(cone)
        }
    }

    /// Soft wash rack drain grate
    private static func addWashRackDrainGrate(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.65)
        let grate = SCNNode(geometry: SCNCylinder(radius: 0.28, height: 0.03))
        grate.geometry?.firstMaterial = metal
        grate.position = p + SCNVector3(0.2, 0.02, -0.8)
        grate.castsShadow = true
        root.addChildNode(grate)
        for i in 0..<4 {
            let slot = SCNNode(geometry: SCNBox(width: 0.4, height: 0.02, length: 0.03, chamferRadius: 0.005))
            slot.geometry?.firstMaterial = Materials3D.matte(RanchPalette.bark, roughness: 0.95)
            slot.position = grate.position + SCNVector3(0, 0.02, -0.12 + Float(i) * 0.08)
            root.addChildNode(slot)
        }
    }

    /// Soft house doormat edge
    private static func addHouseDoormatEdge(to root: SCNNode, at p: SCNVector3) {
        let mat = SCNNode(geometry: SCNBox(width: 0.9, height: 0.03, length: 0.55, chamferRadius: 0.02))
        mat.geometry?.firstMaterial = Materials3D.matte(RanchPalette.clay, roughness: 0.92)
        mat.position = p + SCNVector3(0, 0.02, 2.4)
        mat.castsShadow = true
        root.addChildNode(mat)
        let edge = SCNNode(geometry: SCNBox(width: 0.95, height: 0.02, length: 0.04, chamferRadius: 0.01))
        edge.geometry?.firstMaterial = Materials3D.matte(RanchPalette.bark, roughness: 0.9)
        edge.position = mat.position + SCNVector3(0, 0.01, 0.28)
        root.addChildNode(edge)
    }

    /// Soft orchard ladder rungs
    private static func addOrchardLadderRung(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        let railL = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 2.2))
        railL.geometry?.firstMaterial = wood
        railL.eulerAngles.z = 0.15
        railL.position = p + SCNVector3(-2.0, 1.1, 1.5)
        railL.castsShadow = true
        root.addChildNode(railL)
        let railR = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 2.2))
        railR.geometry?.firstMaterial = wood
        railR.eulerAngles.z = -0.15
        railR.position = p + SCNVector3(-1.5, 1.1, 1.5)
        railR.castsShadow = true
        root.addChildNode(railR)
        for i in 0..<5 {
            let rung = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 0.45))
            rung.geometry?.firstMaterial = wood
            rung.eulerAngles.z = .pi / 2
            rung.position = p + SCNVector3(-1.75, 0.3 + Float(i) * 0.35, 1.5)
            root.addChildNode(rung)
        }
    }

    /// Soft well lip moss (B15)
    private static func addWellLipMoss(to root: SCNNode, at p: SCNVector3) {
        let moss = Materials3D.foliage(RanchPalette.sage)
        for i in 0..<8 {
            let ang = Float(i) * 0.785
            let clump = SCNNode(geometry: SCNSphere(radius: 0.08))
            clump.geometry?.firstMaterial = moss
            clump.position = p + SCNVector3(cos(ang) * 0.7, 0.85, sin(ang) * 0.7)
            clump.scale = SCNVector3(1.2, 0.4, 1.0)
            clump.castsShadow = true
            root.addChildNode(clump)
        }
    }

    /// Soft garden plot stakes
    private static func addGardenPlotStake(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        for i in 0..<6 {
            let stake = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 0.55))
            stake.geometry?.firstMaterial = wood
            stake.position = p + SCNVector3(-1.5 + Float(i) * 0.5, 0.3, 0.8)
            stake.castsShadow = true
            root.addChildNode(stake)
            let tag = SCNNode(geometry: SCNBox(width: 0.08, height: 0.05, length: 0.01, chamferRadius: 0.002))
            tag.geometry?.firstMaterial = Materials3D.matte(RanchPalette.cream, roughness: 0.85)
            tag.position = stake.position + SCNVector3(0.04, 0.15, 0)
            root.addChildNode(tag)
        }
    }

    /// Soft lawn sprinkler head
    private static func addLawnSprinklerHead(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.6)
        let stem = SCNNode(geometry: SCNCylinder(radius: 0.025, height: 0.2))
        stem.geometry?.firstMaterial = metal
        stem.position = p + SCNVector3(-2.0, 0.12, 1.5)
        stem.castsShadow = true
        root.addChildNode(stem)
        let head = SCNNode(geometry: SCNSphere(radius: 0.045))
        head.geometry?.firstMaterial = metal
        head.position = stem.position + SCNVector3(0, 0.12, 0)
        root.addChildNode(head)
        let nozzle = SCNNode(geometry: SCNCone(topRadius: 0.01, bottomRadius: 0.025, height: 0.06))
        nozzle.geometry?.firstMaterial = metal
        nozzle.eulerAngles.z = .pi / 2
        nozzle.position = head.position + SCNVector3(0.05, 0, 0)
        root.addChildNode(nozzle)
    }

    /// Soft pasture fence insulators
    private static func addPastureFenceInsulator(to root: SCNNode, at p: SCNVector3) {
        let plastic = Materials3D.matte(RanchPalette.cream, roughness: 0.7)
        for i in 0..<5 {
            let ins = SCNNode(geometry: SCNSphere(radius: 0.04))
            ins.geometry?.firstMaterial = plastic
            ins.position = p + SCNVector3(-8.0 + Float(i) * 3.0, 0.9, -6.0)
            ins.castsShadow = true
            root.addChildNode(ins)
        }
    }

    /// Soft race start flag bases
    private static func addRaceStartFlagBase(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for x in [-11.0, 11.0] as [Float] {
            let base = SCNNode(geometry: SCNCylinder(radius: 0.2, height: 0.1))
            base.geometry?.firstMaterial = wood
            base.position = p + SCNVector3(x, 0.06, -14.0)
            base.castsShadow = true
            root.addChildNode(base)
            let pole = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 1.8))
            pole.geometry?.firstMaterial = wood
            pole.position = base.position + SCNVector3(0, 0.95, 0)
            root.addChildNode(pole)
            let flag = SCNNode(geometry: SCNBox(width: 0.4, height: 0.25, length: 0.02, chamferRadius: 0.005))
            flag.geometry?.firstMaterial = Materials3D.matte(RanchPalette.clay, roughness: 0.75)
            flag.position = pole.position + SCNVector3(0.22, 0.7, 0)
            root.addChildNode(flag)
        }
    }

    /// Soft jump ground flower pots
    private static func addJumpGroundFlowerPot(to root: SCNNode, at p: SCNVector3) {
        let clay = Materials3D.matte(RanchPalette.clay, roughness: 0.88)
        for x in [-4.0, 4.0] as [Float] {
            let pot = SCNNode(geometry: SCNCylinder(radius: 0.18, height: 0.28))
            pot.geometry?.firstMaterial = clay
            pot.position = p + SCNVector3(x, 0.15, 1.5)
            pot.castsShadow = true
            root.addChildNode(pot)
            let soil = Materials3D.dirt()
            soil.roughness.contents = 0.96
            let dirt = SCNNode(geometry: SCNCylinder(radius: 0.15, height: 0.05))
            dirt.geometry?.firstMaterial = soil
            dirt.position = pot.position + SCNVector3(0, 0.14, 0)
            root.addChildNode(dirt)
            let bloom = SCNNode(geometry: SCNSphere(radius: 0.08))
            bloom.geometry?.firstMaterial = Materials3D.foliage(RanchPalette.sage)
            bloom.position = dirt.position + SCNVector3(0, 0.08, 0)
            root.addChildNode(bloom)
        }
    }

    /// Soft plaza cobble wedges (B14)
    private static func addPlazaCobbleWedge(to root: SCNNode, at p: SCNVector3) {
        let stone = Materials3D.matte(RanchPalette.stone, roughness: 0.93)
        for i in 0..<8 {
            let ang = Float(i) * 0.785
            let cobble = SCNNode(geometry: SCNSphere(radius: 0.12))
            cobble.geometry?.firstMaterial = stone
            cobble.position = p + SCNVector3(cos(ang) * 2.2, 0.05, sin(ang) * 2.2)
            cobble.scale = SCNVector3(1.3, 0.4, 1.1)
            cobble.castsShadow = true
            root.addChildNode(cobble)
        }
    }

    /// Soft Abby letter clips
    private static func addAbbyLetterClip(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.6)
        for (dx, dz) in [(-10.0, 0.0), (10.0, 0.0), (0.0, -18.0)] as [(Float, Float)] {
            let clip = SCNNode(geometry: SCNBox(width: 0.06, height: 0.08, length: 0.03, chamferRadius: 0.008))
            clip.geometry?.firstMaterial = metal
            clip.position = p + SCNVector3(dx, 0.55, dz)
            clip.castsShadow = true
            root.addChildNode(clip)
        }
    }

    /// Soft Gary conditioner tin
    private static func addGaryConditionerTin(to root: SCNNode, at p: SCNVector3) {
        let tin = SCNNode(geometry: SCNCylinder(radius: 0.07, height: 0.05))
        tin.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.5)
        tin.position = p + SCNVector3(0.8, 0.95, 0.5)
        tin.castsShadow = true
        root.addChildNode(tin)
        let lid = SCNNode(geometry: SCNCylinder(radius: 0.072, height: 0.015))
        lid.geometry?.firstMaterial = Materials3D.matte(RanchPalette.cream, roughness: 0.8)
        lid.position = tin.position + SCNVector3(0, 0.03, 0)
        root.addChildNode(lid)
    }

    /// Soft barn manure fork rest
    private static func addBarnManureForkRest(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let rest = SCNNode(geometry: SCNBox(width: 0.5, height: 0.08, length: 0.12, chamferRadius: 0.02))
        rest.geometry?.firstMaterial = wood
        rest.position = p + SCNVector3(-2.2, 1.4, 1.0)
        rest.castsShadow = true
        root.addChildNode(rest)
        let handle = SCNNode(geometry: SCNCylinder(radius: 0.025, height: 1.4))
        handle.geometry?.firstMaterial = wood
        handle.position = rest.position + SCNVector3(0, -0.5, 0)
        root.addChildNode(handle)
        let tines = SCNNode(geometry: SCNBox(width: 0.28, height: 0.04, length: 0.08, chamferRadius: 0.01))
        tines.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.65)
        tines.position = handle.position + SCNVector3(0, -0.7, 0)
        root.addChildNode(tines)
    }

    /// Soft town notice tacks
    private static func addTownNoticeTack(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.3, metalness: 0.7)
        for i in 0..<3 {
            let pin = SCNNode(geometry: SCNSphere(radius: 0.025))
            pin.geometry?.firstMaterial = metal
            pin.position = p + SCNVector3(-0.3 + Float(i) * 0.3, 1.6, 0.9)
            pin.castsShadow = true
            root.addChildNode(pin)
            let paper = SCNNode(geometry: SCNBox(width: 0.25, height: 0.32, length: 0.01, chamferRadius: 0.002))
            paper.geometry?.firstMaterial = Materials3D.matte(RanchPalette.cream, roughness: 0.9)
            paper.position = pin.position + SCNVector3(0, -0.15, -0.02)
            root.addChildNode(paper)
        }
    }

    /// Soft beach pail
    private static func addBeachPail(to root: SCNNode, at p: SCNVector3) {
        let plastic = Materials3D.matte(RanchPalette.skySoft, roughness: 0.7)
        let bucket = SCNNode(geometry: SCNCylinder(radius: 0.18, height: 0.28))
        bucket.geometry?.firstMaterial = plastic
        bucket.position = p + SCNVector3(-3.0, 0.15, 1.2)
        bucket.castsShadow = true
        root.addChildNode(bucket)
        let handle = SCNNode(geometry: SCNTorus(ringRadius: 0.16, pipeRadius: 0.015))
        handle.geometry?.firstMaterial = plastic
        handle.eulerAngles.x = .pi / 2
        handle.position = bucket.position + SCNVector3(0, 0.12, 0)
        root.addChildNode(handle)
        let sand = Materials3D.dirt()
        sand.roughness.contents = 0.97
        let fill = SCNNode(geometry: SCNCylinder(radius: 0.15, height: 0.08))
        fill.geometry?.firstMaterial = sand
        fill.position = bucket.position + SCNVector3(0, 0.08, 0)
        root.addChildNode(fill)
    }

    /// Soft wild meadow aster
    private static func addWildMeadowAster(to root: SCNNode, at p: SCNVector3) {
        let stemMat = Materials3D.foliage(RanchPalette.sage)
        for i in 0..<5 {
            let stem = SCNNode(geometry: SCNCylinder(radius: 0.015, height: 0.45))
            stem.geometry?.firstMaterial = stemMat
            stem.position = p + SCNVector3(-2.0 + Float(i) * 0.8, 0.25, -1.5 + Float(i % 2) * 0.4)
            stem.castsShadow = true
            root.addChildNode(stem)
            let head = SCNNode(geometry: SCNSphere(radius: 0.06))
            head.geometry?.firstMaterial = Materials3D.matte(RanchPalette.clay, roughness: 0.85)
            head.position = stem.position + SCNVector3(0, 0.25, 0)
            root.addChildNode(head)
        }
    }

    /// Soft Frank hoe rest
    private static func addFrankHoeRest(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let hook = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 0.15))
        hook.geometry?.firstMaterial = wood
        hook.eulerAngles.x = .pi / 2
        hook.position = p + SCNVector3(-1.5, 1.2, 0.6)
        hook.castsShadow = true
        root.addChildNode(hook)
        let shaft = SCNNode(geometry: SCNCylinder(radius: 0.025, height: 1.1))
        shaft.geometry?.firstMaterial = wood
        shaft.position = hook.position + SCNVector3(0, -0.4, 0.05)
        root.addChildNode(shaft)
        let blade = SCNNode(geometry: SCNBox(width: 0.22, height: 0.08, length: 0.02, chamferRadius: 0.005))
        blade.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.65)
        blade.position = shaft.position + SCNVector3(0, -0.55, 0)
        root.addChildNode(blade)
    }

    /// Soft Rosa water trough
    private static func addRosaWaterTrough(to root: SCNNode, at p: SCNVector3) {
        let trough = SCNNode(geometry: SCNBox(width: 1.2, height: 0.35, length: 0.45, chamferRadius: 0.05))
        trough.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.55)
        trough.position = p + SCNVector3(-2.0, 0.25, 1.5)
        trough.castsShadow = true
        root.addChildNode(trough)
        let water = SCNNode(geometry: SCNBox(width: 1.05, height: 0.05, length: 0.32, chamferRadius: 0.02))
        water.geometry?.firstMaterial = Materials3D.water()
        water.position = trough.position + SCNVector3(0, 0.12, 0)
        root.addChildNode(water)
    }

    /// Soft Mary candy box
    private static func addMaryCandyBox(to root: SCNNode, at p: SCNVector3) {
        let box = SCNNode(geometry: SCNBox(width: 0.35, height: 0.18, length: 0.25, chamferRadius: 0.02))
        box.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        box.position = p + SCNVector3(0.9, 0.95, 0.7)
        box.castsShadow = true
        root.addChildNode(box)
        let lid = SCNNode(geometry: SCNBox(width: 0.36, height: 0.03, length: 0.26, chamferRadius: 0.01))
        lid.geometry?.firstMaterial = Materials3D.matte(RanchPalette.clay, roughness: 0.8)
        lid.position = box.position + SCNVector3(0, 0.1, 0)
        root.addChildNode(lid)
    }

    /// Soft Juan stall cards
    private static func addJuanStallCard(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for i in 0..<3 {
            let card = SCNNode(geometry: SCNBox(width: 0.22, height: 0.28, length: 0.02, chamferRadius: 0.005))
            card.geometry?.firstMaterial = Materials3D.matte(RanchPalette.cream, roughness: 0.88)
            card.position = p + SCNVector3(-1.2 + Float(i) * 0.5, 1.3, 1.8)
            card.castsShadow = true
            root.addChildNode(card)
            let clip = SCNNode(geometry: SCNBox(width: 0.08, height: 0.04, length: 0.03, chamferRadius: 0.005))
            clip.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.6)
            clip.position = card.position + SCNVector3(0, 0.14, 0.02)
            root.addChildNode(clip)
        }
    }

    /// Soft Mark wrench tray
    private static func addMarkWrenchTray(to root: SCNNode, at p: SCNVector3) {
        let tray = SCNNode(geometry: SCNBox(width: 0.5, height: 0.08, length: 0.3, chamferRadius: 0.02))
        tray.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        tray.position = p + SCNVector3(1.2, 0.7, 0.8)
        tray.castsShadow = true
        root.addChildNode(tray)
        for i in 0..<3 {
            let wrench = SCNNode(geometry: SCNBox(width: 0.28, height: 0.03, length: 0.05, chamferRadius: 0.01))
            wrench.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.65)
            wrench.position = tray.position + SCNVector3(-0.1 + Float(i) * 0.1, 0.06, 0)
            root.addChildNode(wrench)
        }
    }

    /// Soft Olivia sponge tray
    private static func addOliviaSpongeTray(to root: SCNNode, at p: SCNVector3) {
        let tray = SCNNode(geometry: SCNBox(width: 0.4, height: 0.06, length: 0.28, chamferRadius: 0.02))
        tray.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.5)
        tray.position = p + SCNVector3(1.5, 0.85, -0.5)
        tray.castsShadow = true
        root.addChildNode(tray)
        for i in 0..<2 {
            let sponge = SCNNode(geometry: SCNBox(width: 0.14, height: 0.06, length: 0.1, chamferRadius: 0.02))
            sponge.geometry?.firstMaterial = Materials3D.matte(RanchPalette.skySoft, roughness: 0.9)
            sponge.position = tray.position + SCNVector3(-0.08 + Float(i) * 0.16, 0.05, 0)
            root.addChildNode(sponge)
        }
    }

    /// Soft dressage mount block
    private static func addDressageMountBlock(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        let block = SCNNode(geometry: SCNBox(width: 0.7, height: 0.45, length: 0.4, chamferRadius: 0.04))
        block.geometry?.firstMaterial = wood
        block.position = p + SCNVector3(8.0, 0.25, 2.0)
        block.castsShadow = true
        root.addChildNode(block)
        let step = SCNNode(geometry: SCNBox(width: 0.5, height: 0.2, length: 0.35, chamferRadius: 0.03))
        step.geometry?.firstMaterial = wood
        step.position = block.position + SCNVector3(0, -0.12, 0.35)
        root.addChildNode(step)
    }

    /// Soft forest trail cairn extras (B14)
    private static func addForestTrailCairnExtra(to root: SCNNode, at p: SCNVector3) {
        let stone = Materials3D.matte(RanchPalette.stone, roughness: 0.93)
        var y: Float = 0.08
        for i in 0..<4 {
            let r = CGFloat(0.18 - Float(i) * 0.03)
            let rock = SCNNode(geometry: SCNSphere(radius: r))
            rock.geometry?.firstMaterial = stone
            rock.position = p + SCNVector3(3.5, y, -2.0)
            rock.scale = SCNVector3(1.3, 0.55, 1.1)
            rock.castsShadow = true
            root.addChildNode(rock)
            y += Float(r) * 0.9
        }
    }

    /// Soft Ray boot shelf
    private static func addRayBootShelf(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        let shelf = SCNNode(geometry: SCNBox(width: 1.0, height: 0.06, length: 0.35, chamferRadius: 0.02))
        shelf.geometry?.firstMaterial = wood
        shelf.position = p + SCNVector3(0.5, 0.35, 0.9)
        shelf.castsShadow = true
        root.addChildNode(shelf)
        for i in 0..<2 {
            let boot = SCNNode(geometry: SCNBox(width: 0.12, height: 0.28, length: 0.22, chamferRadius: 0.03))
            boot.geometry?.firstMaterial = Materials3D.matte(RanchPalette.bark, roughness: 0.88)
            boot.position = shelf.position + SCNVector3(-0.25 + Float(i) * 0.35, 0.17, 0)
            root.addChildNode(boot)
        }
    }

    /// Soft barrel timer pad
    private static func addBarrelTimerPad(to root: SCNNode, at p: SCNVector3) {
        let pad = SCNNode(geometry: SCNBox(width: 0.6, height: 0.08, length: 0.4, chamferRadius: 0.03))
        pad.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        pad.position = p + SCNVector3(0, 0.9, -10.0)
        pad.castsShadow = true
        root.addChildNode(pad)
        let display = SCNNode(geometry: SCNBox(width: 0.35, height: 0.18, length: 0.04, chamferRadius: 0.01))
        display.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.3, metalness: 0.5)
        display.position = pad.position + SCNVector3(0, 0.15, 0)
        root.addChildNode(display)
    }

    /// Soft race rail braces
    private static func addRaceRailBrace(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for z in [-10.0, 0.0, 10.0] as [Float] {
            let brace = SCNNode(geometry: SCNCylinder(radius: 0.035, height: 1.0))
            brace.geometry?.firstMaterial = wood
            brace.eulerAngles.z = 0.4
            brace.position = p + SCNVector3(-12.3, 0.5, z)
            brace.castsShadow = true
            root.addChildNode(brace)
        }
    }

    /// Soft pasture hay net ring
    private static func addPastureHayNetRing(to root: SCNNode, at p: SCNVector3) {
        let ring = SCNNode(geometry: SCNTorus(ringRadius: 0.35, pipeRadius: 0.03))
        ring.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.4)
        ring.position = p + SCNVector3(4.0, 1.2, -3.0)
        ring.castsShadow = true
        root.addChildNode(ring)
        let hay = SCNNode(geometry: SCNSphere(radius: 0.28))
        hay.geometry?.firstMaterial = Materials3D.hay()
        hay.position = ring.position
        hay.scale = SCNVector3(1.0, 0.7, 1.0)
        root.addChildNode(hay)
    }

    /// Soft orchard crate lids
    private static func addOrchardPropCrateLid(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        for i in 0..<3 {
            let crate = SCNNode(geometry: SCNBox(width: 0.45, height: 0.3, length: 0.4, chamferRadius: 0.02))
            crate.geometry?.firstMaterial = wood
            crate.position = p + SCNVector3(1.5 + Float(i) * 0.55, 0.2, -1.0)
            crate.castsShadow = true
            root.addChildNode(crate)
            let lid = SCNNode(geometry: SCNBox(width: 0.48, height: 0.04, length: 0.42, chamferRadius: 0.015))
            lid.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            lid.position = crate.position + SCNVector3(0, 0.18, 0)
            lid.eulerAngles.z = Float(i) * 0.08
            root.addChildNode(lid)
        }
    }

    /// Soft house stoop rug
    private static func addHouseStoopRug(to root: SCNNode, at p: SCNVector3) {
        let mat = SCNNode(geometry: SCNBox(width: 1.1, height: 0.025, length: 0.65, chamferRadius: 0.02))
        mat.geometry?.firstMaterial = Materials3D.matte(RanchPalette.clay, roughness: 0.93)
        mat.position = p + SCNVector3(0.2, 0.02, 2.55)
        mat.castsShadow = true
        root.addChildNode(mat)
    }

    /// Soft lawn hose coupler
    private static func addLawnHoseCoupler(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.6)
        let coupler = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 0.1))
        coupler.geometry?.firstMaterial = metal
        coupler.eulerAngles.z = .pi / 2
        coupler.position = p + SCNVector3(2.0, 0.15, -0.8)
        coupler.castsShadow = true
        root.addChildNode(coupler)
        let hose = SCNNode(geometry: SCNTorus(ringRadius: 0.25, pipeRadius: 0.025))
        hose.geometry?.firstMaterial = Materials3D.matte(RanchPalette.bark, roughness: 0.9)
        hose.position = coupler.position + SCNVector3(0.2, 0, 0)
        root.addChildNode(hose)
    }

    /// Soft jump wing brace plates
    private static func addJumpWingBracePlate(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.6)
        for x in [-3.2, 3.2] as [Float] {
            let plate = SCNNode(geometry: SCNBox(width: 0.15, height: 0.2, length: 0.04, chamferRadius: 0.01))
            plate.geometry?.firstMaterial = metal
            plate.position = p + SCNVector3(x, 0.55, 0.35)
            plate.castsShadow = true
            root.addChildNode(plate)
        }
    }

    /// Soft plaza lamp glow glass
    private static func addPlazaLampGlow(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.55)
        for (dx, dz) in [(-3.5, -3.5), (3.5, -3.5), (-3.5, 3.5), (3.5, 3.5)] as [(Float, Float)] {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.05, height: 2.2))
            post.geometry?.firstMaterial = metal
            post.position = p + SCNVector3(dx, 1.1, dz)
            post.castsShadow = true
            root.addChildNode(post)
            let glass = SCNNode(geometry: SCNSphere(radius: 0.14))
            glass.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.25, metalness: 0.1)
            glass.position = post.position + SCNVector3(0, 1.15, 0)
            root.addChildNode(glass)
        }
    }

    /// Soft town clock hands
    private static func addTownClockHand(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.3, metalness: 0.65)
        let face = SCNNode(geometry: SCNCylinder(radius: 0.45, height: 0.06))
        face.geometry?.firstMaterial = Materials3D.matte(RanchPalette.cream, roughness: 0.85)
        face.eulerAngles.x = .pi / 2
        face.position = p + SCNVector3(0, 4.2, 1.2)
        face.castsShadow = true
        root.addChildNode(face)
        let hour = SCNNode(geometry: SCNBox(width: 0.06, height: 0.22, length: 0.02, chamferRadius: 0.005))
        hour.geometry?.firstMaterial = metal
        hour.position = face.position + SCNVector3(0.05, 0.08, 0.04)
        root.addChildNode(hour)
        let minute = SCNNode(geometry: SCNBox(width: 0.04, height: 0.32, length: 0.015, chamferRadius: 0.004))
        minute.geometry?.firstMaterial = metal
        minute.position = face.position + SCNVector3(-0.08, 0.12, 0.04)
        root.addChildNode(minute)
    }

    /// Soft Abby letter base rings
    private static func addAbbyLetterBaseRing(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.5)
        for (dx, dz) in [(-10.0, 0.0), (10.0, 0.0), (0.0, -18.0), (0.0, 18.0)] as [(Float, Float)] {
            let ring = SCNNode(geometry: SCNTorus(ringRadius: 0.16, pipeRadius: 0.02))
            ring.geometry?.firstMaterial = metal
            ring.position = p + SCNVector3(dx, 0.12, dz)
            ring.castsShadow = true
            root.addChildNode(ring)
        }
    }

    /// Soft well bucket rope knot
    private static func addWellBucketRopeKnot(to root: SCNNode, at p: SCNVector3) {
        let rope = Materials3D.matte(RanchPalette.woodLight, roughness: 0.9)
        let knot = SCNNode(geometry: SCNSphere(radius: 0.06))
        knot.geometry?.firstMaterial = rope
        knot.position = p + SCNVector3(0.55, 1.4, 0)
        knot.castsShadow = true
        root.addChildNode(knot)
        let coil = SCNNode(geometry: SCNTorus(ringRadius: 0.1, pipeRadius: 0.02))
        coil.geometry?.firstMaterial = rope
        coil.position = knot.position + SCNVector3(0, -0.15, 0)
        root.addChildNode(coil)
    }

    /// Soft Gary oil brush
    private static func addGaryOilBrush(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let handle = SCNNode(geometry: SCNCylinder(radius: 0.015, height: 0.18))
        handle.geometry?.firstMaterial = wood
        handle.position = p + SCNVector3(1.1, 0.95, 0.4)
        handle.castsShadow = true
        root.addChildNode(handle)
        let bristles = SCNNode(geometry: SCNBox(width: 0.06, height: 0.04, length: 0.03, chamferRadius: 0.008))
        bristles.geometry?.firstMaterial = Materials3D.matte(RanchPalette.cream, roughness: 0.9)
        bristles.position = handle.position + SCNVector3(0, -0.1, 0)
        root.addChildNode(bristles)
    }

    /// Soft barn Dutch hinge pins (B11)
    private static func addBarnDutchHingePin(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.3, metalness: 0.7)
        for y in [0.7, 1.35] as [Float] {
            let pin = SCNNode(geometry: SCNCylinder(radius: 0.018, height: 0.1))
            pin.geometry?.firstMaterial = metal
            pin.eulerAngles.x = .pi / 2
            pin.position = p + SCNVector3(1.4, y, 2.0)
            pin.castsShadow = true
            root.addChildNode(pin)
            let leaf = SCNNode(geometry: SCNBox(width: 0.08, height: 0.12, length: 0.02, chamferRadius: 0.005))
            leaf.geometry?.firstMaterial = metal
            leaf.position = pin.position + SCNVector3(0.05, 0, 0)
            root.addChildNode(leaf)
        }
    }

    /// Soft beach kelp stakes
    private static func addBeachKelpStake(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for i in 0..<4 {
            let stake = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 0.7))
            stake.geometry?.firstMaterial = wood
            stake.position = p + SCNVector3(-4.0 + Float(i) * 0.9, 0.35, 2.5)
            stake.castsShadow = true
            root.addChildNode(stake)
            let kelp = SCNNode(geometry: SCNSphere(radius: 0.08))
            kelp.geometry?.firstMaterial = Materials3D.foliage(RanchPalette.sage)
            kelp.position = stake.position + SCNVector3(0, 0.3, 0)
            kelp.scale = SCNVector3(0.6, 1.4, 0.6)
            root.addChildNode(kelp)
        }
    }

    /// Soft wild meadow dandelions
    private static func addWildMeadowDandelion(to root: SCNNode, at p: SCNVector3) {
        let stemMat = Materials3D.foliage(RanchPalette.sage)
        for i in 0..<7 {
            let stem = SCNNode(geometry: SCNCylinder(radius: 0.01, height: 0.25))
            stem.geometry?.firstMaterial = stemMat
            stem.position = p + SCNVector3(-3.5 + Float(i) * 0.9, 0.15, 0.5 + Float(i % 3) * 0.3)
            stem.castsShadow = true
            root.addChildNode(stem)
            let puff = SCNNode(geometry: SCNSphere(radius: 0.05))
            puff.geometry?.firstMaterial = Materials3D.matte(RanchPalette.cream, roughness: 0.92)
            puff.position = stem.position + SCNVector3(0, 0.15, 0)
            root.addChildNode(puff)
        }
    }

    /// Soft Frank watering can
    private static func addFrankWateringCan(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.55)
        let body = SCNNode(geometry: SCNCylinder(radius: 0.12, height: 0.28))
        body.geometry?.firstMaterial = metal
        body.position = p + SCNVector3(0.8, 0.2, -1.0)
        body.castsShadow = true
        root.addChildNode(body)
        let spout = SCNNode(geometry: SCNCylinder(radius: 0.025, height: 0.22))
        spout.geometry?.firstMaterial = metal
        spout.eulerAngles.z = .pi / 3
        spout.position = body.position + SCNVector3(0.18, 0.05, 0)
        root.addChildNode(spout)
        let handle = SCNNode(geometry: SCNTorus(ringRadius: 0.08, pipeRadius: 0.015))
        handle.geometry?.firstMaterial = metal
        handle.eulerAngles.z = .pi / 2
        handle.position = body.position + SCNVector3(-0.12, 0.05, 0)
        root.addChildNode(handle)
    }

    /// Soft Rosa bridle hooks
    private static func addRosaBridleHook(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.6)
        for i in 0..<4 {
            let hook = SCNNode(geometry: SCNCylinder(radius: 0.015, height: 0.1))
            hook.geometry?.firstMaterial = metal
            hook.eulerAngles.x = .pi / 2
            hook.position = p + SCNVector3(-1.0 + Float(i) * 0.35, 1.45, 0.9)
            hook.castsShadow = true
            root.addChildNode(hook)
            let tip = SCNNode(geometry: SCNSphere(radius: 0.025))
            tip.geometry?.firstMaterial = metal
            tip.position = hook.position + SCNVector3(0, 0, 0.05)
            root.addChildNode(tip)
        }
    }

    /// Soft Juan breeding gate pin (B11)
    private static func addJuanBreedingGatePin(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.3, metalness: 0.7)
        let pin = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 0.18))
        pin.geometry?.firstMaterial = metal
        pin.position = p + SCNVector3(2.35, 1.05, 0.25)
        pin.castsShadow = true
        root.addChildNode(pin)
        let ring = SCNNode(geometry: SCNTorus(ringRadius: 0.04, pipeRadius: 0.01))
        ring.geometry?.firstMaterial = metal
        ring.position = pin.position + SCNVector3(0, 0.1, 0)
        root.addChildNode(ring)
        let plate = SCNNode(geometry: SCNBox(width: 0.1, height: 0.14, length: 0.03, chamferRadius: 0.008))
        plate.geometry?.firstMaterial = metal
        plate.position = pin.position + SCNVector3(-0.05, 0, 0)
        root.addChildNode(plate)
    }

    /// Soft Mark scuba tank stand
    private static func addMarkScubaTankStand(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.55)
        let stand = SCNNode(geometry: SCNBox(width: 0.5, height: 0.12, length: 0.35, chamferRadius: 0.02))
        stand.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        stand.position = p + SCNVector3(-1.8, 0.1, 1.2)
        stand.castsShadow = true
        root.addChildNode(stand)
        for i in 0..<2 {
            let tank = SCNNode(geometry: SCNCylinder(radius: 0.1, height: 0.7))
            tank.geometry?.firstMaterial = metal
            tank.position = stand.position + SCNVector3(-0.12 + Float(i) * 0.24, 0.4, 0)
            tank.castsShadow = true
            root.addChildNode(tank)
            let valve = SCNNode(geometry: SCNSphere(radius: 0.04))
            valve.geometry?.firstMaterial = metal
            valve.position = tank.position + SCNVector3(0, 0.38, 0)
            root.addChildNode(valve)
        }
    }

    /// Soft Olivia wash soap bars
    private static func addOliviaWashSoapBar(to root: SCNNode, at p: SCNVector3) {
        let soap = Materials3D.matte(RanchPalette.cream, roughness: 0.85)
        for i in 0..<3 {
            let bar = SCNNode(geometry: SCNBox(width: 0.1, height: 0.04, length: 0.06, chamferRadius: 0.015))
            bar.geometry?.firstMaterial = soap
            bar.position = p + SCNVector3(-1.0 + Float(i) * 0.15, 0.9, 0.6)
            bar.castsShadow = true
            root.addChildNode(bar)
        }
        let dish = SCNNode(geometry: SCNCylinder(radius: 0.18, height: 0.03))
        dish.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.5)
        dish.position = p + SCNVector3(-0.85, 0.86, 0.6)
        root.addChildNode(dish)
    }

    /// Soft race winner ribbons
    private static func addRaceWinnerRibbon(to root: SCNNode, at p: SCNVector3) {
        let cloth = Materials3D.matte(RanchPalette.clay, roughness: 0.8)
        for i in 0..<3 {
            let ribbon = SCNNode(geometry: SCNBox(width: 0.08, height: 0.45, length: 0.02, chamferRadius: 0.005))
            ribbon.geometry?.firstMaterial = cloth
            ribbon.position = p + SCNVector3(-0.2 + Float(i) * 0.2, 1.5, -12.0)
            ribbon.castsShadow = true
            root.addChildNode(ribbon)
            let rosette = SCNNode(geometry: SCNSphere(radius: 0.06))
            rosette.geometry?.firstMaterial = Materials3D.matte(RanchPalette.cream, roughness: 0.75)
            rosette.position = ribbon.position + SCNVector3(0, 0.25, 0)
            root.addChildNode(rosette)
        }
    }

    /// Soft Mary treat tin
    private static func addMaryTreatTin(to root: SCNNode, at p: SCNVector3) {
        let tin = SCNNode(geometry: SCNCylinder(radius: 0.12, height: 0.2))
        tin.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.5)
        tin.position = p + SCNVector3(-0.8, 0.9, 0.5)
        tin.castsShadow = true
        root.addChildNode(tin)
        let lid = SCNNode(geometry: SCNCylinder(radius: 0.125, height: 0.025))
        lid.geometry?.firstMaterial = Materials3D.matte(RanchPalette.clay, roughness: 0.8)
        lid.position = tin.position + SCNVector3(0, 0.11, 0)
        root.addChildNode(lid)
    }

    /// Soft dressage rail caps
    private static func addDressageRailCap(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        for (dx, dz) in [(-12.0, -20.0), (12.0, -20.0), (-12.0, 20.0), (12.0, 20.0)] as [(Float, Float)] {
            let cap = SCNNode(geometry: SCNSphere(radius: 0.1))
            cap.geometry?.firstMaterial = wood
            cap.position = p + SCNVector3(dx, 0.95, dz)
            cap.castsShadow = true
            root.addChildNode(cap)
        }
    }

    /// Soft barrel start cones
    private static func addBarrelStartCone(to root: SCNNode, at p: SCNVector3) {
        let rubber = Materials3D.matte(RanchPalette.clay, roughness: 0.88)
        for x in [-2.0, 2.0] as [Float] {
            let cone = SCNNode(geometry: SCNCone(topRadius: 0.02, bottomRadius: 0.14, height: 0.45))
            cone.geometry?.firstMaterial = rubber
            cone.position = p + SCNVector3(x, 0.25, -9.0)
            cone.castsShadow = true
            root.addChildNode(cone)
            let base = SCNNode(geometry: SCNCylinder(radius: 0.16, height: 0.04))
            base.geometry?.firstMaterial = rubber
            base.position = cone.position + SCNVector3(0, -0.22, 0)
            root.addChildNode(base)
        }
    }

    /// Soft jump ground line poles
    private static func addJumpGroundLinePole(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        let pole = SCNNode(geometry: SCNCylinder(radius: 0.05, height: 3.5))
        pole.geometry?.firstMaterial = wood
        pole.eulerAngles.z = .pi / 2
        pole.position = p + SCNVector3(0, 0.08, 0.8)
        pole.castsShadow = true
        root.addChildNode(pole)
        for i in 0..<3 {
            let band = SCNNode(geometry: SCNTorus(ringRadius: 0.06, pipeRadius: 0.015))
            band.geometry?.firstMaterial = Materials3D.matte(RanchPalette.clay, roughness: 0.8)
            band.eulerAngles.z = .pi / 2
            band.position = pole.position + SCNVector3(-1.0 + Float(i) * 1.0, 0, 0)
            root.addChildNode(band)
        }
    }

    /// Soft forest lantern hooks
    private static func addForestLanternHook(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.55)
        for i in 0..<3 {
            let hook = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 0.2))
            hook.geometry?.firstMaterial = metal
            hook.eulerAngles.x = .pi / 2
            hook.position = p + SCNVector3(-2.0 + Float(i) * 1.5, 2.0, 1.0)
            hook.castsShadow = true
            root.addChildNode(hook)
            let lantern = SCNNode(geometry: SCNBox(width: 0.15, height: 0.22, length: 0.15, chamferRadius: 0.02))
            lantern.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.3, metalness: 0.15)
            lantern.position = hook.position + SCNVector3(0, -0.2, 0.05)
            root.addChildNode(lantern)
        }
    }

    /// Soft garden plot mulch (B15)
    private static func addGardenPlotMulch(to root: SCNNode, at p: SCNVector3) {
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.97
        for i in 0..<4 {
            let bed = SCNNode(geometry: SCNBox(width: 1.2, height: 0.08, length: 0.7, chamferRadius: 0.03))
            bed.geometry?.firstMaterial = dirt
            bed.position = p + SCNVector3(-1.8 + Float(i) * 1.3, 0.06, 0.5)
            bed.castsShadow = true
            root.addChildNode(bed)
        }
    }

    /// Soft lawn croquet wickets
    private static func addLawnCroquetWicket(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.55)
        for i in 0..<4 {
            let arch = SCNNode(geometry: SCNTorus(ringRadius: 0.2, pipeRadius: 0.015))
            arch.geometry?.firstMaterial = metal
            arch.eulerAngles.x = .pi / 2
            arch.position = p + SCNVector3(-2.5 + Float(i) * 1.2, 0.2, 2.0)
            arch.castsShadow = true
            root.addChildNode(arch)
        }
    }

    /// Soft pasture fence post caps
    private static func addPastureFencePostCap(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for i in 0..<6 {
            let cap = SCNNode(geometry: SCNSphere(radius: 0.08))
            cap.geometry?.firstMaterial = wood
            cap.position = p + SCNVector3(-10.0 + Float(i) * 3.5, 1.35, -6.0)
            cap.castsShadow = true
            root.addChildNode(cap)
        }
    }

    /// Soft Ray mannequin pegs
    private static func addRayMannequinPeg(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        let stand = SCNNode(geometry: SCNCylinder(radius: 0.08, height: 1.4))
        stand.geometry?.firstMaterial = wood
        stand.position = p + SCNVector3(-1.2, 0.7, 0.8)
        stand.castsShadow = true
        root.addChildNode(stand)
        for y in [1.1, 1.35] as [Float] {
            let peg = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 0.25))
            peg.geometry?.firstMaterial = wood
            peg.eulerAngles.z = .pi / 2
            peg.position = p + SCNVector3(-1.2, y, 0.8)
            root.addChildNode(peg)
        }
        let head = SCNNode(geometry: SCNSphere(radius: 0.12))
        head.geometry?.firstMaterial = wood
        head.position = stand.position + SCNVector3(0, 0.8, 0)
        root.addChildNode(head)
    }

    /// Soft orchard apple crates
    private static func addOrchardAppleCrate(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for i in 0..<2 {
            let crate = SCNNode(geometry: SCNBox(width: 0.5, height: 0.35, length: 0.4, chamferRadius: 0.02))
            crate.geometry?.firstMaterial = wood
            crate.position = p + SCNVector3(-1.5 + Float(i) * 0.6, 0.2, 1.2)
            crate.castsShadow = true
            root.addChildNode(crate)
            for j in 0..<4 {
                let apple = SCNNode(geometry: SCNSphere(radius: 0.06))
                apple.geometry?.firstMaterial = Materials3D.matte(RanchPalette.clay, roughness: 0.8)
                apple.position = crate.position + SCNVector3(-0.1 + Float(j % 2) * 0.2, 0.2, -0.08 + Float(j / 2) * 0.16)
                root.addChildNode(apple)
            }
        }
    }

    /// Soft house window shutters
    private static func addHouseWindowShutter(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for x in [-1.8, 1.8] as [Float] {
            let shutter = SCNNode(geometry: SCNBox(width: 0.35, height: 0.7, length: 0.05, chamferRadius: 0.01))
            shutter.geometry?.firstMaterial = wood
            shutter.position = p + SCNVector3(x, 1.6, 2.05)
            shutter.castsShadow = true
            root.addChildNode(shutter)
            for i in 0..<3 {
                let slat = SCNNode(geometry: SCNBox(width: 0.28, height: 0.04, length: 0.02, chamferRadius: 0.005))
                slat.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
                slat.position = shutter.position + SCNVector3(0, -0.2 + Float(i) * 0.2, 0.03)
                root.addChildNode(slat)
            }
        }
    }

    /// Soft town planter rims
    private static func addTownPlanterRim(to root: SCNNode, at p: SCNVector3) {
        let clay = Materials3D.matte(RanchPalette.clay, roughness: 0.9)
        for i in 0..<3 {
            let pot = SCNNode(geometry: SCNCylinder(radius: 0.25, height: 0.35))
            pot.geometry?.firstMaterial = clay
            pot.position = p + SCNVector3(-2.0 + Float(i) * 1.2, 0.2, 1.5)
            pot.castsShadow = true
            root.addChildNode(pot)
            let rim = SCNNode(geometry: SCNTorus(ringRadius: 0.26, pipeRadius: 0.025))
            rim.geometry?.firstMaterial = clay
            rim.position = pot.position + SCNVector3(0, 0.18, 0)
            root.addChildNode(rim)
            let bloom = SCNNode(geometry: SCNSphere(radius: 0.12))
            bloom.geometry?.firstMaterial = Materials3D.foliage(RanchPalette.sage)
            bloom.position = pot.position + SCNVector3(0, 0.28, 0)
            root.addChildNode(bloom)
        }
    }

    /// Soft wash rack hose bib
    private static func addWashRackHoseBib(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.6)
        let bib = SCNNode(geometry: SCNCylinder(radius: 0.035, height: 0.15))
        bib.geometry?.firstMaterial = metal
        bib.eulerAngles.z = .pi / 2
        bib.position = p + SCNVector3(1.8, 1.1, -0.3)
        bib.castsShadow = true
        root.addChildNode(bib)
        let handle = SCNNode(geometry: SCNTorus(ringRadius: 0.05, pipeRadius: 0.012))
        handle.geometry?.firstMaterial = metal
        handle.position = bib.position + SCNVector3(0, 0.08, 0)
        root.addChildNode(handle)
        let spout = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 0.12))
        spout.geometry?.firstMaterial = metal
        spout.position = bib.position + SCNVector3(0.08, -0.05, 0)
        root.addChildNode(spout)
    }

    /// Soft plaza cobble edge (B14)
    private static func addPlazaCobbleEdge(to root: SCNNode, at p: SCNVector3) {
        let stone = Materials3D.matte(RanchPalette.stone, roughness: 0.93)
        for i in 0..<12 {
            let ang = Float(i) * 0.524
            let cobble = SCNNode(geometry: SCNSphere(radius: 0.1))
            cobble.geometry?.firstMaterial = stone
            cobble.position = p + SCNVector3(cos(ang) * 4.5, 0.04, sin(ang) * 4.5)
            cobble.scale = SCNVector3(1.4, 0.45, 1.2)
            cobble.castsShadow = true
            root.addChildNode(cobble)
        }
    }

    /// Soft beach tide gauge
    private static func addBeachTideGauge(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let post = SCNNode(geometry: SCNBox(width: 0.08, height: 1.4, length: 0.04, chamferRadius: 0.01))
        post.geometry?.firstMaterial = wood
        post.position = p + SCNVector3(5.0, 0.7, -1.5)
        post.castsShadow = true
        root.addChildNode(post)
        for i in 0..<5 {
            let mark = SCNNode(geometry: SCNBox(width: 0.12, height: 0.02, length: 0.02, chamferRadius: 0.003))
            mark.geometry?.firstMaterial = Materials3D.matte(RanchPalette.cream, roughness: 0.85)
            mark.position = post.position + SCNVector3(0.08, -0.5 + Float(i) * 0.25, 0)
            root.addChildNode(mark)
        }
    }

    /// Soft Abby letter stake rings
    private static func addAbbyLetterStakeRing(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.55)
        for (dx, dz) in [(-10.0, 0.0), (10.0, 0.0)] as [(Float, Float)] {
            let ring = SCNNode(geometry: SCNTorus(ringRadius: 0.08, pipeRadius: 0.015))
            ring.geometry?.firstMaterial = metal
            ring.position = p + SCNVector3(dx, 0.4, dz)
            ring.castsShadow = true
            root.addChildNode(ring)
        }
    }

    /// Soft Gary saddle pad clips
    private static func addGarySaddlePadClip(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.6)
        for i in 0..<3 {
            let clip = SCNNode(geometry: SCNBox(width: 0.05, height: 0.08, length: 0.03, chamferRadius: 0.008))
            clip.geometry?.firstMaterial = metal
            clip.position = p + SCNVector3(-0.5 + Float(i) * 0.3, 1.2, 0.7)
            clip.castsShadow = true
            root.addChildNode(clip)
        }
    }

    /// Soft barn Dutch thumb latch (B11)
    private static func addBarnDutchThumbLatch(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.3, metalness: 0.7)
        let knob = SCNNode(geometry: SCNSphere(radius: 0.045))
        knob.geometry?.firstMaterial = metal
        knob.position = p + SCNVector3(1.6, 1.0, 2.08)
        knob.castsShadow = true
        root.addChildNode(knob)
        let stem = SCNNode(geometry: SCNCylinder(radius: 0.015, height: 0.08))
        stem.geometry?.firstMaterial = metal
        stem.eulerAngles.x = .pi / 2
        stem.position = knob.position + SCNVector3(0, 0, -0.04)
        root.addChildNode(stem)
        let thumb = SCNNode(geometry: SCNBox(width: 0.04, height: 0.1, length: 0.02, chamferRadius: 0.005))
        thumb.geometry?.firstMaterial = metal
        thumb.position = knob.position + SCNVector3(0, 0.06, 0)
        root.addChildNode(thumb)
    }

    /// Soft Frank seed row markers
    private static func addFrankSeedRowMarker(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        for i in 0..<5 {
            let stake = SCNNode(geometry: SCNCylinder(radius: 0.015, height: 0.4))
            stake.geometry?.firstMaterial = wood
            stake.position = p + SCNVector3(-1.8 + Float(i) * 0.7, 0.22, -0.5)
            stake.castsShadow = true
            root.addChildNode(stake)
            let tag = SCNNode(geometry: SCNBox(width: 0.1, height: 0.06, length: 0.012, chamferRadius: 0.003))
            tag.geometry?.firstMaterial = Materials3D.matte(RanchPalette.cream, roughness: 0.88)
            tag.position = stake.position + SCNVector3(0.04, 0.12, 0)
            root.addChildNode(tag)
        }
    }

    /// Soft Rosa hay fork
    private static func addRosaHayFork(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let shaft = SCNNode(geometry: SCNCylinder(radius: 0.025, height: 1.3))
        shaft.geometry?.firstMaterial = wood
        shaft.position = p + SCNVector3(2.2, 0.75, -0.8)
        shaft.castsShadow = true
        root.addChildNode(shaft)
        let head = SCNNode(geometry: SCNBox(width: 0.32, height: 0.05, length: 0.1, chamferRadius: 0.01))
        head.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.65)
        head.position = shaft.position + SCNVector3(0, -0.65, 0)
        root.addChildNode(head)
        for i in 0..<4 {
            let tine = SCNNode(geometry: SCNCylinder(radius: 0.01, height: 0.18))
            tine.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.65)
            tine.position = head.position + SCNVector3(-0.12 + Float(i) * 0.08, -0.1, 0)
            root.addChildNode(tine)
        }
    }

    /// Soft Mary lollipop jar
    private static func addMaryLollipopJar(to root: SCNNode, at p: SCNVector3) {
        let glass = Materials3D.satin(RanchPalette.skySoft, roughness: 0.2, metalness: 0.1)
        let jar = SCNNode(geometry: SCNCylinder(radius: 0.1, height: 0.28))
        jar.geometry?.firstMaterial = glass
        jar.position = p + SCNVector3(0.6, 0.95, 0.6)
        jar.castsShadow = true
        root.addChildNode(jar)
        let lid = SCNNode(geometry: SCNCylinder(radius: 0.105, height: 0.03))
        lid.geometry?.firstMaterial = Materials3D.matte(RanchPalette.clay, roughness: 0.8)
        lid.position = jar.position + SCNVector3(0, 0.15, 0)
        root.addChildNode(lid)
        for i in 0..<4 {
            let stick = SCNNode(geometry: SCNCylinder(radius: 0.008, height: 0.15))
            stick.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
            stick.position = jar.position + SCNVector3(-0.04 + Float(i % 2) * 0.08, 0.05, -0.03 + Float(i / 2) * 0.06)
            root.addChildNode(stick)
            let candy = SCNNode(geometry: SCNSphere(radius: 0.025))
            candy.geometry?.firstMaterial = Materials3D.matte(RanchPalette.clay, roughness: 0.75)
            candy.position = stick.position + SCNVector3(0, 0.08, 0)
            root.addChildNode(candy)
        }
    }

    /// Soft Mark tool pegboard
    private static func addMarkToolPegboard(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let board = SCNNode(geometry: SCNBox(width: 1.0, height: 0.7, length: 0.05, chamferRadius: 0.015))
        board.geometry?.firstMaterial = wood
        board.position = p + SCNVector3(0.5, 1.4, 0.9)
        board.castsShadow = true
        root.addChildNode(board)
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.6)
        for i in 0..<6 {
            let peg = SCNNode(geometry: SCNCylinder(radius: 0.015, height: 0.08))
            peg.geometry?.firstMaterial = metal
            peg.eulerAngles.x = .pi / 2
            peg.position = board.position + SCNVector3(-0.35 + Float(i) * 0.14, 0.15 - Float(i % 2) * 0.25, 0.04)
            root.addChildNode(peg)
        }
    }

    /// Soft Olivia brush cup
    private static func addOliviaBrushCup(to root: SCNNode, at p: SCNVector3) {
        let cup = SCNNode(geometry: SCNCylinder(radius: 0.1, height: 0.18))
        cup.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.5)
        cup.position = p + SCNVector3(-1.4, 0.9, 0.5)
        cup.castsShadow = true
        root.addChildNode(cup)
        for i in 0..<3 {
            let brush = SCNNode(geometry: SCNCylinder(radius: 0.015, height: 0.25))
            brush.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            brush.position = cup.position + SCNVector3(-0.04 + Float(i) * 0.04, 0.15, 0)
            brush.castsShadow = true
            root.addChildNode(brush)
            let bristle = SCNNode(geometry: SCNSphere(radius: 0.03))
            bristle.geometry?.firstMaterial = Materials3D.matte(RanchPalette.cream, roughness: 0.9)
            bristle.position = brush.position + SCNVector3(0, 0.12, 0)
            root.addChildNode(bristle)
        }
    }

    /// Soft race finish banner
    private static func addRaceFinishBanner(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for x in [-11.5, 11.5] as [Float] {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.06, height: 3.2))
            post.geometry?.firstMaterial = wood
            post.position = p + SCNVector3(x, 1.6, 14.0)
            post.castsShadow = true
            root.addChildNode(post)
        }
        let banner = SCNNode(geometry: SCNBox(width: 22.0, height: 0.5, length: 0.04, chamferRadius: 0.01))
        banner.geometry?.firstMaterial = Materials3D.matte(RanchPalette.clay, roughness: 0.8)
        banner.position = p + SCNVector3(0, 3.0, 14.0)
        root.addChildNode(banner)
    }

    /// Soft jump number plaques
    private static func addJumpNumberPlaque(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        for (dx, num) in [(-4.0, 0), (4.0, 1)] as [(Float, Int)] {
            let plaque = SCNNode(geometry: SCNBox(width: 0.35, height: 0.35, length: 0.04, chamferRadius: 0.015))
            plaque.geometry?.firstMaterial = wood
            plaque.position = p + SCNVector3(dx, 0.9, 1.2)
            plaque.castsShadow = true
            root.addChildNode(plaque)
            let face = SCNNode(geometry: SCNBox(width: 0.25, height: 0.25, length: 0.02, chamferRadius: 0.008))
            face.geometry?.firstMaterial = Materials3D.matte(RanchPalette.cream, roughness: 0.85)
            face.position = plaque.position + SCNVector3(0, 0, 0.03)
            root.addChildNode(face)
        }
    }

    /// Soft Juan stall clips
    private static func addJuanStallClip(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.3, metalness: 0.7)
        for i in 0..<3 {
            let clip = SCNNode(geometry: SCNBox(width: 0.06, height: 0.1, length: 0.03, chamferRadius: 0.008))
            clip.geometry?.firstMaterial = metal
            clip.position = p + SCNVector3(-1.0 + Float(i) * 0.5, 1.45, 1.85)
            clip.castsShadow = true
            root.addChildNode(clip)
        }
    }

    /// Soft dressage judge booth steps
    private static func addDressageJudgeBoothStep(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for i in 0..<3 {
            let step = SCNNode(geometry: SCNBox(width: 0.8, height: 0.12, length: 0.35, chamferRadius: 0.02))
            step.geometry?.firstMaterial = wood
            step.position = p + SCNVector3(14.0, 0.08 + Float(i) * 0.14, -2.0 + Float(i) * 0.2)
            step.castsShadow = true
            root.addChildNode(step)
        }
    }

    /// Soft barrel rail posts
    private static func addBarrelRailPost(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for z in [-8.0, 0.0, 8.0] as [Float] {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.08, height: 1.2))
            post.geometry?.firstMaterial = wood
            post.position = p + SCNVector3(-8.0, 0.6, z)
            post.castsShadow = true
            root.addChildNode(post)
            let cap = SCNNode(geometry: SCNSphere(radius: 0.1))
            cap.geometry?.firstMaterial = wood
            cap.position = post.position + SCNVector3(0, 0.65, 0)
            root.addChildNode(cap)
        }
    }

    /// Soft pasture shade poles
    private static func addPastureShadePole(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for x in [-2.0, 2.0] as [Float] {
            let pole = SCNNode(geometry: SCNCylinder(radius: 0.07, height: 2.4))
            pole.geometry?.firstMaterial = wood
            pole.position = p + SCNVector3(x, 1.2, 4.0)
            pole.castsShadow = true
            root.addChildNode(pole)
        }
        let beam = SCNNode(geometry: SCNBox(width: 4.5, height: 0.1, length: 0.12, chamferRadius: 0.02))
        beam.geometry?.firstMaterial = wood
        beam.position = p + SCNVector3(0, 2.35, 4.0)
        root.addChildNode(beam)
        let cloth = SCNNode(geometry: SCNBox(width: 4.2, height: 0.04, length: 2.5, chamferRadius: 0.01))
        cloth.geometry?.firstMaterial = Materials3D.matte(RanchPalette.cream, roughness: 0.88)
        cloth.position = p + SCNVector3(0, 2.3, 4.0)
        root.addChildNode(cloth)
    }

    /// Soft forest moss stones (B14)
    private static func addForestMossStone(to root: SCNNode, at p: SCNVector3) {
        let stone = Materials3D.matte(RanchPalette.stone, roughness: 0.93)
        let moss = Materials3D.foliage(RanchPalette.sage)
        for i in 0..<5 {
            let rock = SCNNode(geometry: SCNSphere(radius: CGFloat(0.2 + Float(i % 3) * 0.06)))
            rock.geometry?.firstMaterial = stone
            rock.position = p + SCNVector3(-2.5 + Float(i) * 1.0, 0.12, -1.5 + Float(i % 2) * 0.6)
            rock.scale = SCNVector3(1.4, 0.5, 1.2)
            rock.castsShadow = true
            root.addChildNode(rock)
            let patch = SCNNode(geometry: SCNSphere(radius: 0.08))
            patch.geometry?.firstMaterial = moss
            patch.position = rock.position + SCNVector3(0, 0.12, 0)
            patch.scale = SCNVector3(1.2, 0.4, 1.0)
            root.addChildNode(patch)
        }
    }

    /// Soft Ray scarf folds
    private static func addRayScarfFold(to root: SCNNode, at p: SCNVector3) {
        let cloth = Materials3D.matte(RanchPalette.clay, roughness: 0.85)
        for i in 0..<3 {
            let fold = SCNNode(geometry: SCNBox(width: 0.35, height: 0.04, length: 0.2, chamferRadius: 0.015))
            fold.geometry?.firstMaterial = cloth
            fold.position = p + SCNVector3(0.8, 0.95 + Float(i) * 0.05, 0.5)
            fold.eulerAngles.y = Float(i) * 0.2
            fold.castsShadow = true
            root.addChildNode(fold)
        }
    }

    /// Soft garden tomato cages
    private static func addGardenTomatoCage(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.5)
        for i in 0..<4 {
            let cage = SCNNode(geometry: SCNCylinder(radius: 0.2, height: 0.9))
            cage.geometry?.firstMaterial = metal
            cage.position = p + SCNVector3(-1.5 + Float(i) * 0.9, 0.5, -0.8)
            cage.castsShadow = true
            // Hollow look via thin cylinder ring bands
            root.addChildNode(cage)
            for h in [0.2, 0.5, 0.8] as [Float] {
                let ring = SCNNode(geometry: SCNTorus(ringRadius: 0.2, pipeRadius: 0.012))
                ring.geometry?.firstMaterial = metal
                ring.position = cage.position + SCNVector3(0, h - 0.5, 0)
                root.addChildNode(ring)
            }
        }
    }

    /// Soft lawn sprinkler valve
    private static func addLawnSprinklerValve(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.6)
        let box = SCNNode(geometry: SCNBox(width: 0.25, height: 0.15, length: 0.2, chamferRadius: 0.02))
        box.geometry?.firstMaterial = metal
        box.position = p + SCNVector3(-1.5, 0.1, -1.8)
        box.castsShadow = true
        root.addChildNode(box)
        let wheel = SCNNode(geometry: SCNTorus(ringRadius: 0.06, pipeRadius: 0.012))
        wheel.geometry?.firstMaterial = metal
        wheel.position = box.position + SCNVector3(0, 0.12, 0)
        root.addChildNode(wheel)
    }

    /// Soft orchard bird bath
    private static func addOrchardBirdBath(to root: SCNNode, at p: SCNVector3) {
        let stone = Materials3D.matte(RanchPalette.stone, roughness: 0.9)
        let pedestal = SCNNode(geometry: SCNCylinder(radius: 0.1, height: 0.7))
        pedestal.geometry?.firstMaterial = stone
        pedestal.position = p + SCNVector3(2.5, 0.4, 0.5)
        pedestal.castsShadow = true
        root.addChildNode(pedestal)
        let bowl = SCNNode(geometry: SCNCylinder(radius: 0.35, height: 0.08))
        bowl.geometry?.firstMaterial = stone
        bowl.position = pedestal.position + SCNVector3(0, 0.4, 0)
        root.addChildNode(bowl)
        let water = SCNNode(geometry: SCNCylinder(radius: 0.28, height: 0.03))
        water.geometry?.firstMaterial = Materials3D.water()
        water.position = bowl.position + SCNVector3(0, 0.04, 0)
        root.addChildNode(water)
    }

    /// Soft house chimney cap
    private static func addHouseChimneyCap(to root: SCNNode, at p: SCNVector3) {
        let brick = Materials3D.matte(RanchPalette.clay, roughness: 0.9)
        let stack = SCNNode(geometry: SCNBox(width: 0.45, height: 0.9, length: 0.45, chamferRadius: 0.02))
        stack.geometry?.firstMaterial = brick
        stack.position = p + SCNVector3(1.2, 4.2, -0.5)
        stack.castsShadow = true
        root.addChildNode(stack)
        let cap = SCNNode(geometry: SCNBox(width: 0.55, height: 0.08, length: 0.55, chamferRadius: 0.015))
        cap.geometry?.firstMaterial = Materials3D.matte(RanchPalette.stone, roughness: 0.88)
        cap.position = stack.position + SCNVector3(0, 0.5, 0)
        root.addChildNode(cap)
    }

    /// Soft wild meadow buttercups
    private static func addWildMeadowButtercup(to root: SCNNode, at p: SCNVector3) {
        let stemMat = Materials3D.foliage(RanchPalette.sage)
        let petal = Materials3D.matte(RanchPalette.cream, roughness: 0.85)
        for i in 0..<8 {
            let stem = SCNNode(geometry: SCNCylinder(radius: 0.01, height: 0.22))
            stem.geometry?.firstMaterial = stemMat
            stem.position = p + SCNVector3(-4.0 + Float(i) * 0.85, 0.12, 2.0 + Float(i % 3) * 0.35)
            stem.castsShadow = true
            root.addChildNode(stem)
            let flower = SCNNode(geometry: SCNSphere(radius: 0.04))
            flower.geometry?.firstMaterial = petal
            flower.position = stem.position + SCNVector3(0, 0.12, 0)
            root.addChildNode(flower)
        }
    }

    /// Soft barn straw bales
    private static func addBarnStrawBale(to root: SCNNode, at p: SCNVector3) {
        let hay = Materials3D.hay()
        for i in 0..<3 {
            let bale = SCNNode(geometry: SCNBox(width: 0.7, height: 0.4, length: 0.45, chamferRadius: 0.05))
            bale.geometry?.firstMaterial = hay
            bale.position = p + SCNVector3(-2.5, 0.25 + Float(i / 2) * 0.42, -1.5 + Float(i % 2) * 0.5)
            bale.castsShadow = true
            root.addChildNode(bale)
        }
    }

    /// Soft beach shell pile (B14)
    private static func addBeachShellPile(to root: SCNNode, at p: SCNVector3) {
        let shell = Materials3D.matte(RanchPalette.cream, roughness: 0.88)
        for i in 0..<10 {
            let s = SCNNode(geometry: SCNSphere(radius: CGFloat(0.04 + Float(i % 3) * 0.015)))
            s.geometry?.firstMaterial = shell
            s.position = p + SCNVector3(2.0 + Float(i % 5) * 0.15, 0.04, 1.5 + Float(i / 5) * 0.2)
            s.scale = SCNVector3(1.3, 0.4, 1.0)
            s.castsShadow = true
            root.addChildNode(s)
        }
    }

    /// Soft Gary bit polish rag
    private static func addGaryBitPolishRag(to root: SCNNode, at p: SCNVector3) {
        let rag = SCNNode(geometry: SCNBox(width: 0.2, height: 0.03, length: 0.15, chamferRadius: 0.01))
        rag.geometry?.firstMaterial = Materials3D.matte(RanchPalette.cream, roughness: 0.9)
        rag.position = p + SCNVector3(0.5, 0.92, 0.55)
        rag.castsShadow = true
        root.addChildNode(rag)
        let fold = SCNNode(geometry: SCNBox(width: 0.12, height: 0.025, length: 0.1, chamferRadius: 0.008))
        fold.geometry?.firstMaterial = Materials3D.matte(RanchPalette.skySoft, roughness: 0.88)
        fold.position = rag.position + SCNVector3(0.05, 0.02, 0)
        root.addChildNode(fold)
    }

    /// Soft Abby letter braces
    private static func addAbbyLetterBrace(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for (dx, dz) in [(-10.0, 0.0), (10.0, 0.0), (0.0, -18.0)] as [(Float, Float)] {
            let brace = SCNNode(geometry: SCNCylinder(radius: 0.025, height: 0.45))
            brace.geometry?.firstMaterial = wood
            brace.eulerAngles.z = 0.5
            brace.position = p + SCNVector3(dx + 0.15, 0.25, dz)
            brace.castsShadow = true
            root.addChildNode(brace)
        }
    }

    /// Soft town plaza seat rail
    private static func addTownPlazaSeatRail(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        let base = SCNNode(geometry: SCNBox(width: 1.5, height: 0.08, length: 0.45, chamferRadius: 0.02))
        base.geometry?.firstMaterial = wood
        base.position = p + SCNVector3(1.5, 0.45, -1.2)
        base.castsShadow = true
        root.addChildNode(base)
        for i in 0..<4 {
            let slat = SCNNode(geometry: SCNBox(width: 1.4, height: 0.04, length: 0.08, chamferRadius: 0.01))
            slat.geometry?.firstMaterial = wood
            slat.position = base.position + SCNVector3(0, 0.06, -0.15 + Float(i) * 0.1)
            root.addChildNode(slat)
        }
        for x in [-0.6, 0.6] as [Float] {
            let leg = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 0.42))
            leg.geometry?.firstMaterial = wood
            leg.position = base.position + SCNVector3(x, -0.25, 0)
            root.addChildNode(leg)
        }
    }

    /// Soft well winch knob
    private static func addWellWinchKnob(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let arm = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 0.5))
        arm.geometry?.firstMaterial = wood
        arm.eulerAngles.z = .pi / 2
        arm.position = p + SCNVector3(0.7, 1.5, 0.2)
        arm.castsShadow = true
        root.addChildNode(arm)
        let knob = SCNNode(geometry: SCNSphere(radius: 0.06))
        knob.geometry?.firstMaterial = wood
        knob.position = arm.position + SCNVector3(0.25, 0, 0)
        root.addChildNode(knob)
    }

    /// Soft wash rack drain cover
    private static func addWashRackDrainCover(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.6)
        let cover = SCNNode(geometry: SCNCylinder(radius: 0.22, height: 0.025))
        cover.geometry?.firstMaterial = metal
        cover.position = p + SCNVector3(0.3, 0.02, -0.5)
        cover.castsShadow = true
        root.addChildNode(cover)
        for i in 0..<6 {
            let slot = SCNNode(geometry: SCNBox(width: 0.3, height: 0.015, length: 0.02, chamferRadius: 0.003))
            slot.geometry?.firstMaterial = Materials3D.matte(RanchPalette.bark, roughness: 0.95)
            slot.position = cover.position + SCNVector3(0, 0.015, -0.1 + Float(i) * 0.04)
            root.addChildNode(slot)
        }
    }

    /// Soft plaza fountain lip
    private static func addPlazaFountainLip(to root: SCNNode, at p: SCNVector3) {
        let stone = Materials3D.matte(RanchPalette.stone, roughness: 0.9)
        let lip = SCNNode(geometry: SCNTorus(ringRadius: 1.2, pipeRadius: 0.08))
        lip.geometry?.firstMaterial = stone
        lip.position = p + SCNVector3(0, 0.35, 0)
        lip.castsShadow = true
        root.addChildNode(lip)
        let water = SCNNode(geometry: SCNCylinder(radius: 1.05, height: 0.05))
        water.geometry?.firstMaterial = Materials3D.water()
        water.position = p + SCNVector3(0, 0.32, 0)
        root.addChildNode(water)
    }

    /// Soft race paddock latch (B11)
    private static func addRacePaddockLatch(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.3, metalness: 0.7)
        let latch = SCNNode(geometry: SCNBox(width: 0.2, height: 0.05, length: 0.04, chamferRadius: 0.008))
        latch.geometry?.firstMaterial = metal
        latch.position = p + SCNVector3(-10.5, 1.0, -8.0)
        latch.castsShadow = true
        root.addChildNode(latch)
        let pivot = SCNNode(geometry: SCNCylinder(radius: 0.015, height: 0.06))
        pivot.geometry?.firstMaterial = metal
        pivot.eulerAngles.x = .pi / 2
        pivot.position = latch.position + SCNVector3(-0.08, 0, 0.02)
        root.addChildNode(pivot)
    }

    /// Soft jump wing sandbags
    private static func addJumpWingSandbag(to root: SCNNode, at p: SCNVector3) {
        let cloth = Materials3D.matte(RanchPalette.clay, roughness: 0.9)
        for x in [-3.5, 3.5] as [Float] {
            for i in 0..<2 {
                let bag = SCNNode(geometry: SCNBox(width: 0.35, height: 0.2, length: 0.25, chamferRadius: 0.04))
                bag.geometry?.firstMaterial = cloth
                bag.position = p + SCNVector3(x, 0.12 + Float(i) * 0.2, 0.6)
                bag.castsShadow = true
                root.addChildNode(bag)
            }
        }
    }

    /// Soft Olivia sponge rack
    private static func addOliviaSpongeRack(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        let rack = SCNNode(geometry: SCNBox(width: 0.45, height: 0.08, length: 0.25, chamferRadius: 0.02))
        rack.geometry?.firstMaterial = wood
        rack.position = p + SCNVector3(1.2, 1.0, 0.4)
        rack.castsShadow = true
        root.addChildNode(rack)
        for i in 0..<3 {
            let sponge = SCNNode(geometry: SCNBox(width: 0.1, height: 0.05, length: 0.08, chamferRadius: 0.015))
            sponge.geometry?.firstMaterial = Materials3D.matte(RanchPalette.skySoft, roughness: 0.9)
            sponge.position = rack.position + SCNVector3(-0.12 + Float(i) * 0.12, 0.06, 0)
            root.addChildNode(sponge)
        }
    }

    /// Soft pasture salt brick
    private static func addPastureSaltBrick(to root: SCNNode, at p: SCNVector3) {
        let brick = SCNNode(geometry: SCNBox(width: 0.3, height: 0.2, length: 0.2, chamferRadius: 0.03))
        brick.geometry?.firstMaterial = Materials3D.matte(RanchPalette.cream, roughness: 0.93)
        brick.position = p + SCNVector3(-4.0, 0.15, 3.0)
        brick.castsShadow = true
        root.addChildNode(brick)
        let holder = SCNNode(geometry: SCNBox(width: 0.4, height: 0.08, length: 0.3, chamferRadius: 0.02))
        holder.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        holder.position = brick.position + SCNVector3(0, -0.12, 0)
        root.addChildNode(holder)
    }

    /// Soft Frank compost mound (B15)
    private static func addFrankCompostMound(to root: SCNNode, at p: SCNVector3) {
        let dirt = Materials3D.dirt()
        dirt.roughness.contents = 0.97
        let pile = SCNNode(geometry: SCNSphere(radius: 0.45))
        pile.geometry?.firstMaterial = dirt
        pile.position = p + SCNVector3(-2.0, 0.2, 1.5)
        pile.scale = SCNVector3(1.5, 0.5, 1.2)
        pile.castsShadow = true
        root.addChildNode(pile)
    }

    /// Soft Rosa oat scoop
    private static func addRosaOatScoop(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        let scoop = SCNNode(geometry: SCNBox(width: 0.25, height: 0.08, length: 0.18, chamferRadius: 0.02))
        scoop.geometry?.firstMaterial = wood
        scoop.position = p + SCNVector3(1.5, 0.85, 0.6)
        scoop.castsShadow = true
        root.addChildNode(scoop)
        let handle = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 0.3))
        handle.geometry?.firstMaterial = wood
        handle.eulerAngles.z = .pi / 2
        handle.position = scoop.position + SCNVector3(-0.2, 0, 0)
        root.addChildNode(handle)
    }

    /// Soft Mary ribbon spool
    private static func addMaryRibbonSpool(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let spool = SCNNode(geometry: SCNCylinder(radius: 0.08, height: 0.12))
        spool.geometry?.firstMaterial = wood
        spool.eulerAngles.z = .pi / 2
        spool.position = p + SCNVector3(-0.5, 0.95, 0.7)
        spool.castsShadow = true
        root.addChildNode(spool)
        let ribbon = SCNNode(geometry: SCNTorus(ringRadius: 0.09, pipeRadius: 0.02))
        ribbon.geometry?.firstMaterial = Materials3D.matte(RanchPalette.clay, roughness: 0.8)
        ribbon.eulerAngles.z = .pi / 2
        ribbon.position = spool.position
        root.addChildNode(ribbon)
    }

    /// Soft Juan gate hinge (B11)
    private static func addJuanGateHinge(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.3, metalness: 0.7)
        for y in [0.6, 1.2] as [Float] {
            let hinge = SCNNode(geometry: SCNBox(width: 0.08, height: 0.14, length: 0.04, chamferRadius: 0.008))
            hinge.geometry?.firstMaterial = metal
            hinge.position = p + SCNVector3(2.2, y, 0.15)
            hinge.castsShadow = true
            root.addChildNode(hinge)
            let pin = SCNNode(geometry: SCNCylinder(radius: 0.015, height: 0.16))
            pin.geometry?.firstMaterial = metal
            pin.position = hinge.position + SCNVector3(0, 0, 0.03)
            root.addChildNode(pin)
        }
    }

    /// Soft Mark scuba mask hooks
    private static func addMarkScubaMaskHook(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.55)
        for i in 0..<3 {
            let hook = SCNNode(geometry: SCNCylinder(radius: 0.015, height: 0.1))
            hook.geometry?.firstMaterial = metal
            hook.eulerAngles.x = .pi / 2
            hook.position = p + SCNVector3(-0.8 + Float(i) * 0.35, 1.5, 0.85)
            hook.castsShadow = true
            root.addChildNode(hook)
            let mask = SCNNode(geometry: SCNSphere(radius: 0.08))
            mask.geometry?.firstMaterial = Materials3D.satin(RanchPalette.skySoft, roughness: 0.25, metalness: 0.2)
            mask.position = hook.position + SCNVector3(0, -0.08, 0.05)
            mask.scale = SCNVector3(1.2, 0.7, 0.5)
            root.addChildNode(mask)
        }
    }

    /// Soft dressage warmup cones
    private static func addDressageWarmupCone(to root: SCNNode, at p: SCNVector3) {
        let rubber = Materials3D.matte(RanchPalette.clay, roughness: 0.88)
        for i in 0..<4 {
            let cone = SCNNode(geometry: SCNCone(topRadius: 0.02, bottomRadius: 0.12, height: 0.4))
            cone.geometry?.firstMaterial = rubber
            cone.position = p + SCNVector3(-8.0 + Float(i) * 2.0, 0.22, -22.0)
            cone.castsShadow = true
            root.addChildNode(cone)
        }
    }

    /// Soft barrel timing gate
    private static func addBarrelTimingGate(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for x in [-3.0, 3.0] as [Float] {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.07, height: 2.0))
            post.geometry?.firstMaterial = wood
            post.position = p + SCNVector3(x, 1.0, -9.5)
            post.castsShadow = true
            root.addChildNode(post)
        }
        let beam = SCNNode(geometry: SCNBox(width: 6.2, height: 0.1, length: 0.1, chamferRadius: 0.02))
        beam.geometry?.firstMaterial = wood
        beam.position = p + SCNVector3(0, 1.9, -9.5)
        root.addChildNode(beam)
        let sensor = SCNNode(geometry: SCNBox(width: 0.2, height: 0.15, length: 0.08, chamferRadius: 0.015))
        sensor.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.5)
        sensor.position = p + SCNVector3(0, 1.7, -9.5)
        root.addChildNode(sensor)
    }

    /// Soft house rain barrel spigot
    private static func addHouseRainBarrelSpigot(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let barrel = SCNNode(geometry: SCNCylinder(radius: 0.4, height: 0.9))
        barrel.geometry?.firstMaterial = wood
        barrel.position = p + SCNVector3(-2.5, 0.5, 1.8)
        barrel.castsShadow = true
        root.addChildNode(barrel)
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.6)
        let spigot = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 0.15))
        spigot.geometry?.firstMaterial = metal
        spigot.eulerAngles.z = .pi / 2
        spigot.position = barrel.position + SCNVector3(0.42, -0.15, 0)
        root.addChildNode(spigot)
        let handle = SCNNode(geometry: SCNTorus(ringRadius: 0.04, pipeRadius: 0.01))
        handle.geometry?.firstMaterial = metal
        handle.position = spigot.position + SCNVector3(0, 0.06, 0)
        root.addChildNode(handle)
    }

    /// Soft lawn garden gnome
    private static func addLawnGardenGnome(to root: SCNNode, at p: SCNVector3) {
        let body = SCNNode(geometry: SCNCone(topRadius: 0.05, bottomRadius: 0.15, height: 0.4))
        body.geometry?.firstMaterial = Materials3D.matte(RanchPalette.clay, roughness: 0.85)
        body.position = p + SCNVector3(2.5, 0.25, 1.5)
        body.castsShadow = true
        root.addChildNode(body)
        let head = SCNNode(geometry: SCNSphere(radius: 0.08))
        head.geometry?.firstMaterial = Materials3D.matte(RanchPalette.cream, roughness: 0.85)
        head.position = body.position + SCNVector3(0, 0.25, 0)
        root.addChildNode(head)
        let hat = SCNNode(geometry: SCNCone(topRadius: 0.01, bottomRadius: 0.1, height: 0.18))
        hat.geometry?.firstMaterial = Materials3D.matte(RanchPalette.clay, roughness: 0.8)
        hat.position = head.position + SCNVector3(0, 0.12, 0)
        root.addChildNode(hat)
    }

    /// Soft forest trail blaze marks
    private static func addForestTrailBlaze(to root: SCNNode, at p: SCNVector3) {
        let paint = Materials3D.matte(RanchPalette.cream, roughness: 0.85)
        for i in 0..<4 {
            let blaze = SCNNode(geometry: SCNBox(width: 0.08, height: 0.2, length: 0.02, chamferRadius: 0.005))
            blaze.geometry?.firstMaterial = paint
            blaze.position = p + SCNVector3(-3.0 + Float(i) * 2.0, 1.4, 0.5)
            blaze.castsShadow = true
            root.addChildNode(blaze)
        }
    }

    /// Soft orchard ladder rungs (extra)
    private static func addOrchardPropLadderRung(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        let railA = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 2.0))
        railA.geometry?.firstMaterial = wood
        railA.eulerAngles.z = 0.12
        railA.position = p + SCNVector3(2.5, 1.0, -1.5)
        railA.castsShadow = true
        root.addChildNode(railA)
        let railB = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 2.0))
        railB.geometry?.firstMaterial = wood
        railB.eulerAngles.z = -0.12
        railB.position = p + SCNVector3(3.0, 1.0, -1.5)
        railB.castsShadow = true
        root.addChildNode(railB)
        for i in 0..<5 {
            let rung = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 0.5))
            rung.geometry?.firstMaterial = wood
            rung.eulerAngles.z = .pi / 2
            rung.position = p + SCNVector3(2.75, 0.25 + Float(i) * 0.35, -1.5)
            root.addChildNode(rung)
        }
    }

    /// Soft Ray hat box
    private static func addRayHatBox(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let box = SCNNode(geometry: SCNBox(width: 0.4, height: 0.25, length: 0.4, chamferRadius: 0.03))
        box.geometry?.firstMaterial = wood
        box.position = p + SCNVector3(1.0, 0.9, 0.6)
        box.castsShadow = true
        root.addChildNode(box)
        let lid = SCNNode(geometry: SCNCylinder(radius: 0.22, height: 0.05))
        lid.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        lid.position = box.position + SCNVector3(0, 0.15, 0)
        root.addChildNode(lid)
    }

    /// Soft plaza lamp brackets
    private static func addPlazaLampBracket(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.55)
        for (dx, dz) in [(-4.0, 0.0), (4.0, 0.0)] as [(Float, Float)] {
            let arm = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 0.5))
            arm.geometry?.firstMaterial = metal
            arm.eulerAngles.z = .pi / 2
            arm.position = p + SCNVector3(dx, 2.5, dz)
            arm.castsShadow = true
            root.addChildNode(arm)
            let globe = SCNNode(geometry: SCNSphere(radius: 0.12))
            globe.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.25, metalness: 0.1)
            globe.position = arm.position + SCNVector3(dx > 0 ? 0.25 : -0.25, -0.1, 0)
            root.addChildNode(globe)
        }
    }

    /// Soft beach oar rest
    private static func addBeachOarRest(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let rack = SCNNode(geometry: SCNBox(width: 0.8, height: 0.1, length: 0.15, chamferRadius: 0.02))
        rack.geometry?.firstMaterial = wood
        rack.position = p + SCNVector3(-2.5, 0.8, 0.5)
        rack.castsShadow = true
        root.addChildNode(rack)
        for i in 0..<2 {
            let oar = SCNNode(geometry: SCNCylinder(radius: 0.025, height: 1.6))
            oar.geometry?.firstMaterial = wood
            oar.eulerAngles.z = 0.3
            oar.position = rack.position + SCNVector3(-0.2 + Float(i) * 0.4, 0.3, 0)
            root.addChildNode(oar)
            let blade = SCNNode(geometry: SCNBox(width: 0.15, height: 0.35, length: 0.03, chamferRadius: 0.01))
            blade.geometry?.firstMaterial = wood
            blade.position = oar.position + SCNVector3(0, -0.7, 0)
            root.addChildNode(blade)
        }
    }

    /// Soft Gary saddle soap brush
    private static func addGarySaddleSoapBrush(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let handle = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 0.2))
        handle.geometry?.firstMaterial = wood
        handle.position = p + SCNVector3(-0.7, 0.95, 0.5)
        handle.castsShadow = true
        root.addChildNode(handle)
        let head = SCNNode(geometry: SCNBox(width: 0.08, height: 0.04, length: 0.05, chamferRadius: 0.01))
        head.geometry?.firstMaterial = Materials3D.matte(RanchPalette.cream, roughness: 0.9)
        head.position = handle.position + SCNVector3(0, -0.1, 0)
        root.addChildNode(head)
    }

    /// Soft barn Dutch top latch (B11)
    private static func addBarnDutchTopLatch(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.3, metalness: 0.7)
        let bar = SCNNode(geometry: SCNBox(width: 0.25, height: 0.04, length: 0.04, chamferRadius: 0.008))
        bar.geometry?.firstMaterial = metal
        bar.position = p + SCNVector3(1.55, 1.55, 2.05)
        bar.castsShadow = true
        root.addChildNode(bar)
        let catchPlate = SCNNode(geometry: SCNBox(width: 0.08, height: 0.1, length: 0.03, chamferRadius: 0.005))
        catchPlate.geometry?.firstMaterial = metal
        catchPlate.position = bar.position + SCNVector3(0.14, 0, 0)
        root.addChildNode(catchPlate)
    }

    /// Soft wash bucket stack
    private static func addWashBucketStack(to root: SCNNode, at p: SCNVector3) {
        let plastic = Materials3D.matte(RanchPalette.skySoft, roughness: 0.75)
        for i in 0..<3 {
            let bucket = SCNNode(geometry: SCNCylinder(radius: CGFloat(0.18 - Float(i) * 0.02), height: 0.25))
            bucket.geometry?.firstMaterial = plastic
            bucket.position = p + SCNVector3(-1.8, 0.15 + Float(i) * 0.12, 0.8)
            bucket.castsShadow = true
            root.addChildNode(bucket)
        }
    }

    /// Soft jump ground flags
    private static func addJumpGroundFlag(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for x in [-5.0, 5.0] as [Float] {
            let pole = SCNNode(geometry: SCNCylinder(radius: 0.025, height: 1.0))
            pole.geometry?.firstMaterial = wood
            pole.position = p + SCNVector3(x, 0.5, 2.0)
            pole.castsShadow = true
            root.addChildNode(pole)
            let flag = SCNNode(geometry: SCNBox(width: 0.3, height: 0.2, length: 0.02, chamferRadius: 0.005))
            flag.geometry?.firstMaterial = Materials3D.matte(RanchPalette.clay, roughness: 0.8)
            flag.position = pole.position + SCNVector3(0.15, 0.35, 0)
            root.addChildNode(flag)
        }
    }

    /// Soft race rail reflectors
    private static func addRaceRailReflector(to root: SCNNode, at p: SCNVector3) {
        let plastic = Materials3D.matte(RanchPalette.cream, roughness: 0.7)
        for z in [-10.0, 0.0, 10.0] as [Float] {
            let refl = SCNNode(geometry: SCNBox(width: 0.12, height: 0.08, length: 0.03, chamferRadius: 0.008))
            refl.geometry?.firstMaterial = plastic
            refl.position = p + SCNVector3(-12.0, 0.7, z)
            refl.castsShadow = true
            root.addChildNode(refl)
        }
    }

    /// Soft dressage letter stakes
    private static func addDressageLetterStake(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        for (dx, dz) in [(-10.0, 0.0), (10.0, 0.0), (0.0, -18.0), (0.0, 18.0)] as [(Float, Float)] {
            let stake = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 0.7))
            stake.geometry?.firstMaterial = wood
            stake.position = p + SCNVector3(dx, 0.4, dz)
            stake.castsShadow = true
            root.addChildNode(stake)
            let plate = SCNNode(geometry: SCNBox(width: 0.25, height: 0.3, length: 0.03, chamferRadius: 0.01))
            plate.geometry?.firstMaterial = Materials3D.matte(RanchPalette.cream, roughness: 0.85)
            plate.position = stake.position + SCNVector3(0, 0.35, 0)
            root.addChildNode(plate)
        }
    }

    /// Soft pasture hitch cleat
    private static func addPastureHitchCleat(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.6)
        let post = SCNNode(geometry: SCNCylinder(radius: 0.08, height: 1.2))
        post.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        post.position = p + SCNVector3(5.0, 0.6, -2.0)
        post.castsShadow = true
        root.addChildNode(post)
        let cleat = SCNNode(geometry: SCNBox(width: 0.2, height: 0.06, length: 0.08, chamferRadius: 0.015))
        cleat.geometry?.firstMaterial = metal
        cleat.position = post.position + SCNVector3(0, 0.3, 0.08)
        root.addChildNode(cleat)
        for dx in [-0.08, 0.08] as [Float] {
            let horn = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 0.1))
            horn.geometry?.firstMaterial = metal
            horn.eulerAngles.z = .pi / 2
            horn.position = cleat.position + SCNVector3(dx, 0.04, 0)
            root.addChildNode(horn)
        }
    }

    /// Soft wild meadow fern clumps
    private static func addWildMeadowFernClump(to root: SCNNode, at p: SCNVector3) {
        let fern = Materials3D.foliage(RanchPalette.sage)
        for i in 0..<6 {
            let clump = SCNNode(geometry: SCNSphere(radius: 0.2))
            clump.geometry?.firstMaterial = fern
            clump.position = p + SCNVector3(-5.0 + Float(i) * 1.2, 0.15, -2.5 + Float(i % 2) * 0.5)
            clump.scale = SCNVector3(1.3, 0.7, 1.0)
            clump.castsShadow = true
            root.addChildNode(clump)
        }
    }

    /// Soft Frank wheelbarrow
    private static func addFrankWheelbarrow(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let bed = SCNNode(geometry: SCNBox(width: 0.9, height: 0.25, length: 0.55, chamferRadius: 0.04))
        bed.geometry?.firstMaterial = wood
        bed.position = p + SCNVector3(2.0, 0.4, 0.8)
        bed.eulerAngles.x = -0.15
        bed.castsShadow = true
        root.addChildNode(bed)
        let wheel = SCNNode(geometry: SCNTorus(ringRadius: 0.2, pipeRadius: 0.04))
        wheel.geometry?.firstMaterial = Materials3D.matte(RanchPalette.bark, roughness: 0.9)
        wheel.eulerAngles.y = .pi / 2
        wheel.position = bed.position + SCNVector3(0.5, -0.2, 0)
        root.addChildNode(wheel)
        let handle = SCNNode(geometry: SCNCylinder(radius: 0.025, height: 0.7))
        handle.geometry?.firstMaterial = wood
        handle.eulerAngles.z = .pi / 2
        handle.position = bed.position + SCNVector3(-0.6, 0.1, 0)
        root.addChildNode(handle)
    }

    /// Soft Rosa stall broom
    private static func addRosaStallBroom(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let shaft = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 1.2))
        shaft.geometry?.firstMaterial = wood
        shaft.position = p + SCNVector3(-1.5, 0.7, 1.2)
        shaft.castsShadow = true
        root.addChildNode(shaft)
        let head = SCNNode(geometry: SCNBox(width: 0.35, height: 0.15, length: 0.08, chamferRadius: 0.02))
        head.geometry?.firstMaterial = Materials3D.hay()
        head.position = shaft.position + SCNVector3(0, -0.6, 0)
        root.addChildNode(head)
    }

    /// Soft Juan breeding gate hook (B11)
    private static func addJuanBreedingGateHook(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.3, metalness: 0.7)
        let hook = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 0.15))
        hook.geometry?.firstMaterial = metal
        hook.eulerAngles.x = .pi / 2
        hook.position = p + SCNVector3(2.3, 1.1, 0.3)
        hook.castsShadow = true
        root.addChildNode(hook)
        let tip = SCNNode(geometry: SCNSphere(radius: 0.03))
        tip.geometry?.firstMaterial = metal
        tip.position = hook.position + SCNVector3(0, -0.05, 0.06)
        root.addChildNode(tip)
    }

    /// Soft Mark wrench hooks
    private static func addMarkWrenchHook(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.6)
        for i in 0..<4 {
            let hook = SCNNode(geometry: SCNCylinder(radius: 0.012, height: 0.08))
            hook.geometry?.firstMaterial = metal
            hook.eulerAngles.x = .pi / 2
            hook.position = p + SCNVector3(0.8, 1.3 - Float(i) * 0.2, 0.9)
            hook.castsShadow = true
            root.addChildNode(hook)
            let wrench = SCNNode(geometry: SCNBox(width: 0.25, height: 0.03, length: 0.05, chamferRadius: 0.008))
            wrench.geometry?.firstMaterial = metal
            wrench.position = hook.position + SCNVector3(0.1, 0, 0.04)
            root.addChildNode(wrench)
        }
    }

    /// Soft Olivia hose nozzle
    private static func addOliviaHoseNozzle(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.6)
        let nozzle = SCNNode(geometry: SCNCone(topRadius: 0.02, bottomRadius: 0.045, height: 0.12))
        nozzle.geometry?.firstMaterial = metal
        nozzle.eulerAngles.z = .pi / 2
        nozzle.position = p + SCNVector3(1.6, 0.9, -0.4)
        nozzle.castsShadow = true
        root.addChildNode(nozzle)
        let hose = SCNNode(geometry: SCNTorus(ringRadius: 0.2, pipeRadius: 0.025))
        hose.geometry?.firstMaterial = Materials3D.matte(RanchPalette.bark, roughness: 0.9)
        hose.position = nozzle.position + SCNVector3(-0.25, -0.1, 0)
        root.addChildNode(hose)
    }

    /// Soft town clock numerals
    private static func addTownClockNumeral(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.5)
        for i in 0..<12 {
            let ang = Float(i) * 0.524
            let tick = SCNNode(geometry: SCNBox(width: 0.04, height: 0.1, length: 0.02, chamferRadius: 0.005))
            tick.geometry?.firstMaterial = metal
            tick.position = p + SCNVector3(cos(ang) * 0.35, 4.2 + sin(ang) * 0.35, 1.25)
            tick.castsShadow = true
            root.addChildNode(tick)
        }
    }

    /// Soft well bucket bail
    private static func addWellBucketBail(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.55)
        let bucket = SCNNode(geometry: SCNCylinder(radius: 0.18, height: 0.3))
        bucket.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        bucket.position = p + SCNVector3(0.6, 1.0, 0.1)
        bucket.castsShadow = true
        root.addChildNode(bucket)
        let bail = SCNNode(geometry: SCNTorus(ringRadius: 0.16, pipeRadius: 0.015))
        bail.geometry?.firstMaterial = metal
        bail.eulerAngles.x = .pi / 2
        bail.position = bucket.position + SCNVector3(0, 0.15, 0)
        root.addChildNode(bail)
    }

    /// Soft Mary treat weight
    private static func addMaryTreatWeight(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.55)
        let weight = SCNNode(geometry: SCNCylinder(radius: 0.08, height: 0.1))
        weight.geometry?.firstMaterial = metal
        weight.position = p + SCNVector3(0.4, 0.9, 0.55)
        weight.castsShadow = true
        root.addChildNode(weight)
        let knob = SCNNode(geometry: SCNSphere(radius: 0.03))
        knob.geometry?.firstMaterial = metal
        knob.position = weight.position + SCNVector3(0, 0.08, 0)
        root.addChildNode(knob)
    }

    /// Soft barrel arena cone nest
    private static func addBarrelArenaConeNest(to root: SCNNode, at p: SCNVector3) {
        let rubber = Materials3D.matte(RanchPalette.clay, roughness: 0.88)
        for i in 0..<5 {
            let cone = SCNNode(geometry: SCNCone(topRadius: 0.02, bottomRadius: 0.1, height: 0.35))
            cone.geometry?.firstMaterial = rubber
            cone.position = p + SCNVector3(7.0, 0.2, -4.0 + Float(i) * 0.35)
            cone.castsShadow = true
            root.addChildNode(cone)
        }
    }

    /// Soft garden plot edge stones (B14)
    private static func addGardenPlotEdgeStone(to root: SCNNode, at p: SCNVector3) {
        let stone = Materials3D.matte(RanchPalette.stone, roughness: 0.93)
        for i in 0..<8 {
            let rock = SCNNode(geometry: SCNSphere(radius: CGFloat(0.1 + Float(i % 3) * 0.03)))
            rock.geometry?.firstMaterial = stone
            rock.position = p + SCNVector3(-2.0 + Float(i) * 0.5, 0.06, 1.2)
            rock.scale = SCNVector3(1.3, 0.45, 1.1)
            rock.castsShadow = true
            root.addChildNode(rock)
        }
    }

    /// Soft lawn hose reel stand
    private static func addLawnHoseReelStand(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.55)
        let stand = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 0.7))
        stand.geometry?.firstMaterial = metal
        stand.position = p + SCNVector3(1.5, 0.35, -2.0)
        stand.castsShadow = true
        root.addChildNode(stand)
        let reel = SCNNode(geometry: SCNTorus(ringRadius: 0.25, pipeRadius: 0.05))
        reel.geometry?.firstMaterial = Materials3D.matte(RanchPalette.bark, roughness: 0.85)
        reel.eulerAngles.y = .pi / 2
        reel.position = stand.position + SCNVector3(0, 0.2, 0)
        root.addChildNode(reel)
    }

    /// Soft orchard crate stack
    private static func addOrchardPropCrateStack(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for i in 0..<3 {
            let crate = SCNNode(geometry: SCNBox(width: 0.5, height: 0.3, length: 0.4, chamferRadius: 0.02))
            crate.geometry?.firstMaterial = wood
            crate.position = p + SCNVector3(-2.5, 0.2 + Float(i) * 0.32, 0.8)
            crate.castsShadow = true
            root.addChildNode(crate)
        }
    }

    /// Soft house porch swing chains
    private static func addHousePorchSwingChain(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.55)
        for x in [-0.5, 0.5] as [Float] {
            let chain = SCNNode(geometry: SCNCylinder(radius: 0.015, height: 0.9))
            chain.geometry?.firstMaterial = metal
            chain.position = p + SCNVector3(x, 1.8, 2.3)
            chain.castsShadow = true
            root.addChildNode(chain)
        }
        let seat = SCNNode(geometry: SCNBox(width: 1.2, height: 0.06, length: 0.4, chamferRadius: 0.02))
        seat.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        seat.position = p + SCNVector3(0, 1.3, 2.3)
        root.addChildNode(seat)
    }

    /// Soft plaza cobble inset (B14)
    private static func addPlazaCobbleInset(to root: SCNNode, at p: SCNVector3) {
        let stone = Materials3D.matte(RanchPalette.stone, roughness: 0.93)
        for i in 0..<6 {
            let ang = Float(i) * 1.047
            let cobble = SCNNode(geometry: SCNSphere(radius: 0.14))
            cobble.geometry?.firstMaterial = stone
            cobble.position = p + SCNVector3(cos(ang) * 1.5, 0.05, sin(ang) * 1.5)
            cobble.scale = SCNVector3(1.4, 0.4, 1.2)
            cobble.castsShadow = true
            root.addChildNode(cobble)
        }
    }

    /// Soft Ray boutique drawer knobs
    private static func addRayBoutiqueDrawerKnob(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.55)
        for i in 0..<4 {
            let knob = SCNNode(geometry: SCNSphere(radius: 0.03))
            knob.geometry?.firstMaterial = metal
            knob.position = p + SCNVector3(-0.6 + Float(i) * 0.3, 0.7, 0.85)
            knob.castsShadow = true
            root.addChildNode(knob)
        }
    }

    /// Soft beach drift log
    private static func addBeachDriftLog(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let log = SCNNode(geometry: SCNCylinder(radius: 0.18, height: 2.2))
        log.geometry?.firstMaterial = wood
        log.eulerAngles.z = .pi / 2
        log.position = p + SCNVector3(1.5, 0.15, 2.5)
        log.castsShadow = true
        root.addChildNode(log)
        let knot = SCNNode(geometry: SCNSphere(radius: 0.08))
        knot.geometry?.firstMaterial = wood
        knot.position = log.position + SCNVector3(0.4, 0.1, 0)
        root.addChildNode(knot)
    }

    /// Soft Gary blanket clips
    private static func addGaryBlanketClip(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.6)
        for i in 0..<4 {
            let clip = SCNNode(geometry: SCNBox(width: 0.05, height: 0.08, length: 0.03, chamferRadius: 0.008))
            clip.geometry?.firstMaterial = metal
            clip.position = p + SCNVector3(-1.0 + Float(i) * 0.35, 1.4, 0.75)
            clip.castsShadow = true
            root.addChildNode(clip)
        }
    }

    /// Soft barn Dutch bottom latch (B11)
    private static func addBarnDutchBottomLatch(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.3, metalness: 0.7)
        let bar = SCNNode(geometry: SCNBox(width: 0.28, height: 0.04, length: 0.04, chamferRadius: 0.008))
        bar.geometry?.firstMaterial = metal
        bar.position = p + SCNVector3(1.55, 0.55, 2.05)
        bar.castsShadow = true
        root.addChildNode(bar)
        let catchPlate = SCNNode(geometry: SCNBox(width: 0.08, height: 0.1, length: 0.03, chamferRadius: 0.005))
        catchPlate.geometry?.firstMaterial = metal
        catchPlate.position = bar.position + SCNVector3(0.15, 0, 0)
        root.addChildNode(catchPlate)
    }

    /// Soft dressage warmup rail
    private static func addDressageWarmupRail(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let rail = SCNNode(geometry: SCNCylinder(radius: 0.05, height: 6.0))
        rail.geometry?.firstMaterial = wood
        rail.eulerAngles.z = .pi / 2
        rail.position = p + SCNVector3(0, 0.7, -24.0)
        rail.castsShadow = true
        root.addChildNode(rail)
        for x in [-2.8, 2.8] as [Float] {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.07, height: 1.0))
            post.geometry?.firstMaterial = wood
            post.position = p + SCNVector3(x, 0.5, -24.0)
            root.addChildNode(post)
        }
    }

    /// Soft forest campfire ring (B14)
    private static func addForestCampfireRing(to root: SCNNode, at p: SCNVector3) {
        let stone = Materials3D.matte(RanchPalette.stone, roughness: 0.93)
        for i in 0..<8 {
            let ang = Float(i) * 0.785
            let rock = SCNNode(geometry: SCNSphere(radius: 0.15))
            rock.geometry?.firstMaterial = stone
            rock.position = p + SCNVector3(cos(ang) * 0.7, 0.1, sin(ang) * 0.7 + 3.0)
            rock.scale = SCNVector3(1.3, 0.55, 1.1)
            rock.castsShadow = true
            root.addChildNode(rock)
        }
        let ash = Materials3D.dirt()
        ash.roughness.contents = 0.97
        let pit = SCNNode(geometry: SCNCylinder(radius: 0.45, height: 0.05))
        pit.geometry?.firstMaterial = ash
        pit.position = p + SCNVector3(0, 0.03, 3.0)
        root.addChildNode(pit)
    }

    /// Soft pasture water trough lip
    private static func addPastureWaterTroughLip(to root: SCNNode, at p: SCNVector3) {
        let trough = SCNNode(geometry: SCNBox(width: 1.4, height: 0.4, length: 0.5, chamferRadius: 0.05))
        trough.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.55)
        trough.position = p + SCNVector3(-5.0, 0.25, 1.0)
        trough.castsShadow = true
        root.addChildNode(trough)
        let lip = SCNNode(geometry: SCNBox(width: 1.5, height: 0.06, length: 0.55, chamferRadius: 0.02))
        lip.geometry?.firstMaterial = Materials3D.matte(RanchPalette.stone, roughness: 0.9)
        lip.position = trough.position + SCNVector3(0, 0.2, 0)
        root.addChildNode(lip)
        let water = SCNNode(geometry: SCNBox(width: 1.2, height: 0.05, length: 0.35, chamferRadius: 0.02))
        water.geometry?.firstMaterial = Materials3D.water()
        water.position = trough.position + SCNVector3(0, 0.12, 0)
        root.addChildNode(water)
    }

    /// Soft Abby letter shadow boards
    private static func addAbbyLetterShadowBoard(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for (dx, dz) in [(-10.0, 0.0), (10.0, 0.0)] as [(Float, Float)] {
            let board = SCNNode(geometry: SCNBox(width: 0.4, height: 0.5, length: 0.05, chamferRadius: 0.015))
            board.geometry?.firstMaterial = wood
            board.position = p + SCNVector3(dx, 0.7, dz + 0.2)
            board.castsShadow = true
            root.addChildNode(board)
        }
    }

    /// Soft wash rack sponge hooks
    private static func addWashRackSpongeHook(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.55)
        for i in 0..<3 {
            let hook = SCNNode(geometry: SCNCylinder(radius: 0.015, height: 0.1))
            hook.geometry?.firstMaterial = metal
            hook.eulerAngles.x = .pi / 2
            hook.position = p + SCNVector3(-0.8 + Float(i) * 0.3, 1.3, 0.7)
            hook.castsShadow = true
            root.addChildNode(hook)
            let sponge = SCNNode(geometry: SCNBox(width: 0.1, height: 0.05, length: 0.08, chamferRadius: 0.015))
            sponge.geometry?.firstMaterial = Materials3D.matte(RanchPalette.skySoft, roughness: 0.9)
            sponge.position = hook.position + SCNVector3(0, -0.08, 0.05)
            root.addChildNode(sponge)
        }
    }

    /// Soft race start chime
    private static func addRaceStartChime(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.3, metalness: 0.65)
        let pole = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 2.2))
        pole.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        pole.position = p + SCNVector3(-10.0, 1.1, -13.0)
        pole.castsShadow = true
        root.addChildNode(pole)
        let bell = SCNNode(geometry: SCNSphere(radius: 0.12))
        bell.geometry?.firstMaterial = metal
        bell.position = pole.position + SCNVector3(0.2, 0.8, 0)
        bell.scale = SCNVector3(1.0, 0.8, 1.0)
        root.addChildNode(bell)
        let clapper = SCNNode(geometry: SCNSphere(radius: 0.03))
        clapper.geometry?.firstMaterial = metal
        clapper.position = bell.position + SCNVector3(0, -0.1, 0)
        root.addChildNode(clapper)
    }

    /// Soft jump wing brace bolts
    private static func addJumpWingBraceBolt(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.3, metalness: 0.7)
        for x in [-3.3, 3.3] as [Float] {
            for y in [0.4, 0.9] as [Float] {
                let bolt = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 0.08))
                bolt.geometry?.firstMaterial = metal
                bolt.eulerAngles.x = .pi / 2
                bolt.position = p + SCNVector3(x, y, 0.45)
                bolt.castsShadow = true
                root.addChildNode(bolt)
                let nut = SCNNode(geometry: SCNSphere(radius: 0.03))
                nut.geometry?.firstMaterial = metal
                nut.position = bolt.position + SCNVector3(0, 0, 0.04)
                root.addChildNode(nut)
            }
        }
    }

    /// Soft Frank seed sacks
    private static func addFrankSeedSack(to root: SCNNode, at p: SCNVector3) {
        let cloth = Materials3D.matte(RanchPalette.cream, roughness: 0.9)
        for i in 0..<3 {
            let sack = SCNNode(geometry: SCNSphere(radius: 0.22))
            sack.geometry?.firstMaterial = cloth
            sack.position = p + SCNVector3(-1.0 + Float(i) * 0.5, 0.2, 1.5)
            sack.scale = SCNVector3(0.9, 1.1, 0.8)
            sack.castsShadow = true
            root.addChildNode(sack)
        }
    }

    /// Soft Rosa hay net ring
    private static func addRosaHayNetRing(to root: SCNNode, at p: SCNVector3) {
        let ring = SCNNode(geometry: SCNTorus(ringRadius: 0.3, pipeRadius: 0.025))
        ring.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.4)
        ring.position = p + SCNVector3(-1.8, 1.3, 0.5)
        ring.castsShadow = true
        root.addChildNode(ring)
        let hay = SCNNode(geometry: SCNSphere(radius: 0.22))
        hay.geometry?.firstMaterial = Materials3D.hay()
        hay.position = ring.position
        hay.scale = SCNVector3(1.0, 0.7, 1.0)
        root.addChildNode(hay)
    }

    /// Soft Juan stall water bowl
    private static func addJuanStallWaterBowl(to root: SCNNode, at p: SCNVector3) {
        let bowl = SCNNode(geometry: SCNCylinder(radius: 0.25, height: 0.2))
        bowl.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.5)
        bowl.position = p + SCNVector3(0.5, 0.15, 1.5)
        bowl.castsShadow = true
        root.addChildNode(bowl)
        let water = SCNNode(geometry: SCNCylinder(radius: 0.2, height: 0.04))
        water.geometry?.firstMaterial = Materials3D.water()
        water.position = bowl.position + SCNVector3(0, 0.08, 0)
        root.addChildNode(water)
    }

    /// Soft Olivia soap shelf
    private static func addOliviaSoapShelf(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        let shelf = SCNNode(geometry: SCNBox(width: 0.5, height: 0.05, length: 0.2, chamferRadius: 0.015))
        shelf.geometry?.firstMaterial = wood
        shelf.position = p + SCNVector3(-1.5, 1.2, 0.4)
        shelf.castsShadow = true
        root.addChildNode(shelf)
        for i in 0..<3 {
            let soap = SCNNode(geometry: SCNBox(width: 0.1, height: 0.04, length: 0.06, chamferRadius: 0.01))
            soap.geometry?.firstMaterial = Materials3D.matte(RanchPalette.cream, roughness: 0.85)
            soap.position = shelf.position + SCNVector3(-0.15 + Float(i) * 0.15, 0.04, 0)
            root.addChildNode(soap)
        }
    }

    /// Soft Mark scuba mask shelf
    private static func addMarkScubaMaskShelf(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let shelf = SCNNode(geometry: SCNBox(width: 0.8, height: 0.06, length: 0.3, chamferRadius: 0.02))
        shelf.geometry?.firstMaterial = wood
        shelf.position = p + SCNVector3(-0.5, 1.2, 0.9)
        shelf.castsShadow = true
        root.addChildNode(shelf)
        for i in 0..<3 {
            let mask = SCNNode(geometry: SCNSphere(radius: 0.08))
            mask.geometry?.firstMaterial = Materials3D.satin(RanchPalette.skySoft, roughness: 0.25, metalness: 0.2)
            mask.position = shelf.position + SCNVector3(-0.25 + Float(i) * 0.25, 0.08, 0)
            mask.scale = SCNVector3(1.2, 0.7, 0.5)
            root.addChildNode(mask)
        }
    }

    /// Soft barrel practice cones
    private static func addBarrelPracticeCone(to root: SCNNode, at p: SCNVector3) {
        let rubber = Materials3D.matte(RanchPalette.clay, roughness: 0.88)
        for i in 0..<4 {
            let cone = SCNNode(geometry: SCNCone(topRadius: 0.02, bottomRadius: 0.12, height: 0.4))
            cone.geometry?.firstMaterial = rubber
            cone.position = p + SCNVector3(-7.0 + Float(i) * 1.5, 0.22, 9.0)
            cone.castsShadow = true
            root.addChildNode(cone)
        }
    }

    /// Soft Mary ribbon tin
    private static func addMaryRibbonTin(to root: SCNNode, at p: SCNVector3) {
        let tin = SCNNode(geometry: SCNCylinder(radius: 0.1, height: 0.15))
        tin.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.5)
        tin.position = p + SCNVector3(0.7, 0.92, 0.5)
        tin.castsShadow = true
        root.addChildNode(tin)
        let lid = SCNNode(geometry: SCNCylinder(radius: 0.105, height: 0.02))
        lid.geometry?.firstMaterial = Materials3D.matte(RanchPalette.clay, roughness: 0.8)
        lid.position = tin.position + SCNVector3(0, 0.085, 0)
        root.addChildNode(lid)
    }

    /// Soft town planter brackets
    private static func addTownPlanterBracket(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.55)
        for i in 0..<3 {
            let bracket = SCNNode(geometry: SCNBox(width: 0.15, height: 0.08, length: 0.2, chamferRadius: 0.015))
            bracket.geometry?.firstMaterial = metal
            bracket.position = p + SCNVector3(-1.5 + Float(i) * 1.2, 1.0, 1.4)
            bracket.castsShadow = true
            root.addChildNode(bracket)
            let pot = SCNNode(geometry: SCNCylinder(radius: 0.12, height: 0.2))
            pot.geometry?.firstMaterial = Materials3D.matte(RanchPalette.clay, roughness: 0.88)
            pot.position = bracket.position + SCNVector3(0, 0.15, 0)
            root.addChildNode(pot)
        }
    }

    /// Soft well stone coping (B14)
    private static func addWellStoneCoping(to root: SCNNode, at p: SCNVector3) {
        let stone = Materials3D.matte(RanchPalette.stone, roughness: 0.93)
        for i in 0..<10 {
            let ang = Float(i) * 0.628
            let rock = SCNNode(geometry: SCNSphere(radius: 0.12))
            rock.geometry?.firstMaterial = stone
            rock.position = p + SCNVector3(cos(ang) * 0.85, 0.9, sin(ang) * 0.85)
            rock.scale = SCNVector3(1.3, 0.5, 1.1)
            rock.castsShadow = true
            root.addChildNode(rock)
        }
    }

    /// Soft house doormat brush
    private static func addHouseDoormatBrush(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let handle = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 0.5))
        handle.geometry?.firstMaterial = wood
        handle.eulerAngles.z = .pi / 3
        handle.position = p + SCNVector3(0.8, 0.3, 2.3)
        handle.castsShadow = true
        root.addChildNode(handle)
        let bristles = SCNNode(geometry: SCNBox(width: 0.2, height: 0.08, length: 0.05, chamferRadius: 0.01))
        bristles.geometry?.firstMaterial = Materials3D.matte(RanchPalette.cream, roughness: 0.9)
        bristles.position = handle.position + SCNVector3(0.15, -0.15, 0)
        root.addChildNode(bristles)
    }

    /// Soft lawn bird feeder pole
    private static func addLawnBirdFeederPole(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let pole = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 1.8))
        pole.geometry?.firstMaterial = wood
        pole.position = p + SCNVector3(-2.5, 0.9, 2.0)
        pole.castsShadow = true
        root.addChildNode(pole)
        let house = SCNNode(geometry: SCNBox(width: 0.25, height: 0.2, length: 0.2, chamferRadius: 0.02))
        house.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        house.position = pole.position + SCNVector3(0, 0.95, 0)
        root.addChildNode(house)
        let roof = SCNNode(geometry: SCNCone(topRadius: 0.01, bottomRadius: 0.2, height: 0.12))
        roof.geometry?.firstMaterial = Materials3D.matte(RanchPalette.clay, roughness: 0.85)
        roof.position = house.position + SCNVector3(0, 0.15, 0)
        root.addChildNode(roof)
    }

    /// Soft orchard bee brick
    private static func addOrchardPropBeeBrick(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let brick = SCNNode(geometry: SCNBox(width: 0.4, height: 0.25, length: 0.25, chamferRadius: 0.02))
        brick.geometry?.firstMaterial = wood
        brick.position = p + SCNVector3(1.8, 0.8, 1.0)
        brick.castsShadow = true
        root.addChildNode(brick)
        for i in 0..<6 {
            let hole = SCNNode(geometry: SCNCylinder(radius: 0.015, height: 0.05))
            hole.geometry?.firstMaterial = Materials3D.matte(RanchPalette.bark, roughness: 0.95)
            hole.eulerAngles.x = .pi / 2
            hole.position = brick.position + SCNVector3(-0.12 + Float(i % 3) * 0.12, -0.04 + Float(i / 3) * 0.1, 0.13)
            root.addChildNode(hole)
        }
    }

    /// Soft Ray scarf hooks extra
    private static func addRayScarfHookExtra(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.55)
        for i in 0..<4 {
            let hook = SCNNode(geometry: SCNCylinder(radius: 0.015, height: 0.12))
            hook.geometry?.firstMaterial = metal
            hook.eulerAngles.x = .pi / 2
            hook.position = p + SCNVector3(-1.0 + Float(i) * 0.4, 1.55, 0.65)
            hook.castsShadow = true
            root.addChildNode(hook)
        }
    }

    /// Soft plaza bench back
    private static func addPlazaBenchBack(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let seat = SCNNode(geometry: SCNBox(width: 1.6, height: 0.08, length: 0.45, chamferRadius: 0.02))
        seat.geometry?.firstMaterial = wood
        seat.position = p + SCNVector3(-3.0, 0.45, 2.0)
        seat.castsShadow = true
        root.addChildNode(seat)
        let back = SCNNode(geometry: SCNBox(width: 1.6, height: 0.45, length: 0.06, chamferRadius: 0.015))
        back.geometry?.firstMaterial = wood
        back.position = seat.position + SCNVector3(0, 0.25, -0.2)
        root.addChildNode(back)
        for x in [-0.65, 0.65] as [Float] {
            let leg = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 0.42))
            leg.geometry?.firstMaterial = wood
            leg.position = seat.position + SCNVector3(x, -0.25, 0)
            root.addChildNode(leg)
        }
    }

    /// Soft beach tide line (B14)
    private static func addBeachTideLine(to root: SCNNode, at p: SCNVector3) {
        let sand = Materials3D.dirt()
        sand.roughness.contents = 0.97
        for i in 0..<12 {
            let pebble = SCNNode(geometry: SCNSphere(radius: CGFloat(0.04 + Float(i % 3) * 0.015)))
            pebble.geometry?.firstMaterial = Materials3D.matte(RanchPalette.stone, roughness: 0.92)
            pebble.position = p + SCNVector3(-4.0 + Float(i) * 0.7, 0.03, 3.5 + Float(i % 2) * 0.15)
            pebble.scale = SCNVector3(1.4, 0.35, 1.1)
            pebble.castsShadow = true
            root.addChildNode(pebble)
        }
    }

    /// Soft Gary oil bottle
    private static func addGaryOilBottle(to root: SCNNode, at p: SCNVector3) {
        let glass = Materials3D.satin(RanchPalette.skySoft, roughness: 0.2, metalness: 0.1)
        let bottle = SCNNode(geometry: SCNCylinder(radius: 0.05, height: 0.18))
        bottle.geometry?.firstMaterial = glass
        bottle.position = p + SCNVector3(0.9, 0.95, 0.4)
        bottle.castsShadow = true
        root.addChildNode(bottle)
        let neck = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 0.06))
        neck.geometry?.firstMaterial = glass
        neck.position = bottle.position + SCNVector3(0, 0.11, 0)
        root.addChildNode(neck)
        let cap = SCNNode(geometry: SCNCylinder(radius: 0.025, height: 0.02))
        cap.geometry?.firstMaterial = Materials3D.matte(RanchPalette.clay, roughness: 0.8)
        cap.position = neck.position + SCNVector3(0, 0.04, 0)
        root.addChildNode(cap)
    }

    /// Soft barn pitchfork tines
    private static func addBarnPitchforkTines(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.65)
        let wood = Materials3D.wood(RanchPalette.bark)
        let shaft = SCNNode(geometry: SCNCylinder(radius: 0.025, height: 1.3))
        shaft.geometry?.firstMaterial = wood
        shaft.position = p + SCNVector3(2.0, 0.8, -1.0)
        shaft.castsShadow = true
        root.addChildNode(shaft)
        for i in 0..<4 {
            let tine = SCNNode(geometry: SCNCylinder(radius: 0.012, height: 0.25))
            tine.geometry?.firstMaterial = metal
            tine.position = shaft.position + SCNVector3(-0.09 + Float(i) * 0.06, -0.7, 0)
            root.addChildNode(tine)
        }
    }

    /// Soft dressage mirror braces
    private static func addDressageMirrorBrace(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.55)
        for z in [-5.0, 5.0] as [Float] {
            let brace = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 0.8))
            brace.geometry?.firstMaterial = metal
            brace.eulerAngles.z = 0.4
            brace.position = p + SCNVector3(12.5, 1.0, z)
            brace.castsShadow = true
            root.addChildNode(brace)
        }
    }

    /// Soft forest lantern glass
    private static func addForestLanternGlass(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.5)
        for i in 0..<2 {
            let frame = SCNNode(geometry: SCNBox(width: 0.18, height: 0.28, length: 0.18, chamferRadius: 0.02))
            frame.geometry?.firstMaterial = metal
            frame.position = p + SCNVector3(-1.5 + Float(i) * 3.0, 1.8, 1.5)
            frame.castsShadow = true
            root.addChildNode(frame)
            let glass = SCNNode(geometry: SCNBox(width: 0.12, height: 0.2, length: 0.12, chamferRadius: 0.01))
            glass.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.2, metalness: 0.1)
            glass.position = frame.position
            root.addChildNode(glass)
        }
    }

    /// Soft pasture fence wire
    private static func addPastureFenceWire(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.5)
        for y in [0.4, 0.8] as [Float] {
            let wire = SCNNode(geometry: SCNCylinder(radius: 0.01, height: 14.0))
            wire.geometry?.firstMaterial = metal
            wire.eulerAngles.z = .pi / 2
            wire.position = p + SCNVector3(-3.0, y, -6.0)
            wire.castsShadow = true
            root.addChildNode(wire)
        }
    }

    /// Soft jump number stakes
    private static func addJumpNumberStake(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        for (dx, _) in [(-5.0, 1), (5.0, 2)] as [(Float, Int)] {
            let stake = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 0.8))
            stake.geometry?.firstMaterial = wood
            stake.position = p + SCNVector3(dx, 0.45, 1.8)
            stake.castsShadow = true
            root.addChildNode(stake)
            let plate = SCNNode(geometry: SCNBox(width: 0.2, height: 0.25, length: 0.03, chamferRadius: 0.01))
            plate.geometry?.firstMaterial = Materials3D.matte(RanchPalette.cream, roughness: 0.85)
            plate.position = stake.position + SCNVector3(0, 0.4, 0)
            root.addChildNode(plate)
        }
    }

    /// Soft race winner rosettes
    private static func addRaceWinnerRosette(to root: SCNNode, at p: SCNVector3) {
        let cloth = Materials3D.matte(RanchPalette.clay, roughness: 0.8)
        for i in 0..<3 {
            let center = SCNNode(geometry: SCNSphere(radius: 0.07))
            center.geometry?.firstMaterial = Materials3D.matte(RanchPalette.cream, roughness: 0.75)
            center.position = p + SCNVector3(-0.3 + Float(i) * 0.3, 1.8, -11.5)
            center.castsShadow = true
            root.addChildNode(center)
            let ribbon = SCNNode(geometry: SCNBox(width: 0.06, height: 0.35, length: 0.015, chamferRadius: 0.005))
            ribbon.geometry?.firstMaterial = cloth
            ribbon.position = center.position + SCNVector3(0, -0.25, 0)
            root.addChildNode(ribbon)
        }
    }

    /// Soft wild meadow Queen Anne lace
    private static func addWildMeadowQueenAnne(to root: SCNNode, at p: SCNVector3) {
        let stemMat = Materials3D.foliage(RanchPalette.sage)
        for i in 0..<6 {
            let stem = SCNNode(geometry: SCNCylinder(radius: 0.012, height: 0.5))
            stem.geometry?.firstMaterial = stemMat
            stem.position = p + SCNVector3(-3.0 + Float(i) * 1.0, 0.28, 3.0 + Float(i % 2) * 0.4)
            stem.castsShadow = true
            root.addChildNode(stem)
            let head = SCNNode(geometry: SCNSphere(radius: 0.08))
            head.geometry?.firstMaterial = Materials3D.matte(RanchPalette.cream, roughness: 0.9)
            head.position = stem.position + SCNVector3(0, 0.28, 0)
            head.scale = SCNVector3(1.4, 0.5, 1.4)
            root.addChildNode(head)
        }
    }

    /// Soft wash rack drain trap
    private static func addWashRackDrainTrap(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.6)
        let trap = SCNNode(geometry: SCNCylinder(radius: 0.15, height: 0.12))
        trap.geometry?.firstMaterial = metal
        trap.position = p + SCNVector3(0.4, 0.08, -0.6)
        trap.castsShadow = true
        root.addChildNode(trap)
        let lid = SCNNode(geometry: SCNCylinder(radius: 0.16, height: 0.02))
        lid.geometry?.firstMaterial = metal
        lid.position = trap.position + SCNVector3(0, 0.07, 0)
        root.addChildNode(lid)
    }

    /// Soft house chimney flue
    private static func addHouseChimneyFlue(to root: SCNNode, at p: SCNVector3) {
        let brick = Materials3D.matte(RanchPalette.clay, roughness: 0.9)
        let flue = SCNNode(geometry: SCNCylinder(radius: 0.12, height: 0.4))
        flue.geometry?.firstMaterial = brick
        flue.position = p + SCNVector3(1.2, 4.7, -0.5)
        flue.castsShadow = true
        root.addChildNode(flue)
        let rim = SCNNode(geometry: SCNTorus(ringRadius: 0.14, pipeRadius: 0.025))
        rim.geometry?.firstMaterial = Materials3D.matte(RanchPalette.stone, roughness: 0.88)
        rim.position = flue.position + SCNVector3(0, 0.2, 0)
        root.addChildNode(rim)
    }

    /// Soft garden plot trellis
    private static func addGardenPlotTrellis(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        for x in [-0.6, 0.6] as [Float] {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 1.4))
            post.geometry?.firstMaterial = wood
            post.position = p + SCNVector3(x, 0.7, -1.2)
            post.castsShadow = true
            root.addChildNode(post)
        }
        for i in 0..<4 {
            let cross = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 1.3))
            cross.geometry?.firstMaterial = wood
            cross.eulerAngles.z = .pi / 2
            cross.position = p + SCNVector3(0, 0.3 + Float(i) * 0.3, -1.2)
            root.addChildNode(cross)
        }
        let vine = SCNNode(geometry: SCNSphere(radius: 0.15))
        vine.geometry?.firstMaterial = Materials3D.foliage(RanchPalette.sage)
        vine.position = p + SCNVector3(0, 1.0, -1.2)
        vine.scale = SCNVector3(1.5, 0.8, 0.6)
        root.addChildNode(vine)
    }

    /// Soft barrel rail caps
    private static func addBarrelRailCap(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for z in [-8.0, 0.0, 8.0] as [Float] {
            let cap = SCNNode(geometry: SCNSphere(radius: 0.1))
            cap.geometry?.firstMaterial = wood
            cap.position = p + SCNVector3(-8.0, 1.25, z)
            cap.castsShadow = true
            root.addChildNode(cap)
        }
    }

    /// Soft Frank compost fork
    private static func addFrankCompostFork(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let shaft = SCNNode(geometry: SCNCylinder(radius: 0.025, height: 1.2))
        shaft.geometry?.firstMaterial = wood
        shaft.position = p + SCNVector3(-2.2, 0.7, 0.5)
        shaft.castsShadow = true
        root.addChildNode(shaft)
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.65)
        for i in 0..<4 {
            let tine = SCNNode(geometry: SCNCylinder(radius: 0.012, height: 0.22))
            tine.geometry?.firstMaterial = metal
            tine.position = shaft.position + SCNVector3(-0.09 + Float(i) * 0.06, -0.65, 0)
            root.addChildNode(tine)
        }
    }

    /// Soft Rosa bridle name tags
    private static func addRosaBridleNameTag(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.55)
        for i in 0..<3 {
            let tag = SCNNode(geometry: SCNBox(width: 0.12, height: 0.06, length: 0.015, chamferRadius: 0.005))
            tag.geometry?.firstMaterial = Materials3D.matte(RanchPalette.cream, roughness: 0.85)
            tag.position = p + SCNVector3(-0.8 + Float(i) * 0.4, 1.5, 0.95)
            tag.castsShadow = true
            root.addChildNode(tag)
            let ring = SCNNode(geometry: SCNTorus(ringRadius: 0.02, pipeRadius: 0.006))
            ring.geometry?.firstMaterial = metal
            ring.position = tag.position + SCNVector3(0, 0.04, 0)
            root.addChildNode(ring)
        }
    }

    /// Soft Mary treat scoop extra
    private static func addMaryTreatScoopExtra(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        let scoop = SCNNode(geometry: SCNBox(width: 0.2, height: 0.06, length: 0.14, chamferRadius: 0.02))
        scoop.geometry?.firstMaterial = wood
        scoop.position = p + SCNVector3(-0.9, 0.92, 0.6)
        scoop.castsShadow = true
        root.addChildNode(scoop)
        let handle = SCNNode(geometry: SCNCylinder(radius: 0.015, height: 0.22))
        handle.geometry?.firstMaterial = wood
        handle.eulerAngles.z = .pi / 2
        handle.position = scoop.position + SCNVector3(-0.15, 0, 0)
        root.addChildNode(handle)
    }

    /// Soft Juan gate spring (B11)
    private static func addJuanGateSpring(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.3, metalness: 0.7)
        let spring = SCNNode(geometry: SCNCylinder(radius: 0.025, height: 0.35))
        spring.geometry?.firstMaterial = metal
        spring.eulerAngles.z = .pi / 2
        spring.position = p + SCNVector3(2.25, 0.9, 0.2)
        spring.castsShadow = true
        root.addChildNode(spring)
        for i in 0..<5 {
            let coil = SCNNode(geometry: SCNTorus(ringRadius: 0.03, pipeRadius: 0.008))
            coil.geometry?.firstMaterial = metal
            coil.eulerAngles.z = .pi / 2
            coil.position = spring.position + SCNVector3(-0.12 + Float(i) * 0.06, 0, 0)
            root.addChildNode(coil)
        }
    }

    /// Soft Mark tool oil can
    private static func addMarkToolOilCan(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.55)
        let can = SCNNode(geometry: SCNCylinder(radius: 0.08, height: 0.2))
        can.geometry?.firstMaterial = metal
        can.position = p + SCNVector3(1.0, 0.75, 0.7)
        can.castsShadow = true
        root.addChildNode(can)
        let spout = SCNNode(geometry: SCNCylinder(radius: 0.015, height: 0.15))
        spout.geometry?.firstMaterial = metal
        spout.eulerAngles.z = .pi / 3
        spout.position = can.position + SCNVector3(0.1, 0.08, 0)
        root.addChildNode(spout)
    }

    /// Soft Olivia wash mitts
    private static func addOliviaWashMitt(to root: SCNNode, at p: SCNVector3) {
        let cloth = Materials3D.matte(RanchPalette.skySoft, roughness: 0.9)
        for i in 0..<2 {
            let mitt = SCNNode(geometry: SCNBox(width: 0.12, height: 0.08, length: 0.15, chamferRadius: 0.03))
            mitt.geometry?.firstMaterial = cloth
            mitt.position = p + SCNVector3(1.0 + Float(i) * 0.2, 0.95, 0.5)
            mitt.castsShadow = true
            root.addChildNode(mitt)
        }
    }

    /// Soft town notice board rail
    private static func addTownNoticeBoardRail(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let board = SCNNode(geometry: SCNBox(width: 1.2, height: 0.9, length: 0.06, chamferRadius: 0.015))
        board.geometry?.firstMaterial = wood
        board.position = p + SCNVector3(0, 1.4, 1.0)
        board.castsShadow = true
        root.addChildNode(board)
        let rail = SCNNode(geometry: SCNBox(width: 1.3, height: 0.05, length: 0.08, chamferRadius: 0.01))
        rail.geometry?.firstMaterial = wood
        rail.position = board.position + SCNVector3(0, 0.5, 0)
        root.addChildNode(rail)
        for i in 0..<2 {
            let paper = SCNNode(geometry: SCNBox(width: 0.35, height: 0.45, length: 0.01, chamferRadius: 0.002))
            paper.geometry?.firstMaterial = Materials3D.matte(RanchPalette.cream, roughness: 0.9)
            paper.position = board.position + SCNVector3(-0.3 + Float(i) * 0.6, 0, 0.04)
            root.addChildNode(paper)
        }
    }

    /// Soft well rope pulley
    private static func addWellRopePulley(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.6)
        let pulley = SCNNode(geometry: SCNTorus(ringRadius: 0.12, pipeRadius: 0.03))
        pulley.geometry?.firstMaterial = metal
        pulley.eulerAngles.y = .pi / 2
        pulley.position = p + SCNVector3(0, 1.8, 0)
        pulley.castsShadow = true
        root.addChildNode(pulley)
        let axle = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 0.2))
        axle.geometry?.firstMaterial = metal
        axle.eulerAngles.z = .pi / 2
        axle.position = pulley.position
        root.addChildNode(axle)
    }

    /// Soft dressage warmup blocks
    private static func addDressageWarmupBlock(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for i in 0..<3 {
            let block = SCNNode(geometry: SCNBox(width: 0.6, height: 0.35, length: 0.4, chamferRadius: 0.04))
            block.geometry?.firstMaterial = wood
            block.position = p + SCNVector3(-6.0 + Float(i) * 0.8, 0.2, -22.0)
            block.castsShadow = true
            root.addChildNode(block)
        }
    }

    /// Soft Gary curry comb
    private static func addGaryCurryComb(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.5)
        let comb = SCNNode(geometry: SCNCylinder(radius: 0.07, height: 0.04))
        comb.geometry?.firstMaterial = metal
        comb.position = p + SCNVector3(-0.6, 0.95, 0.55)
        comb.castsShadow = true
        root.addChildNode(comb)
        let handle = SCNNode(geometry: SCNBox(width: 0.08, height: 0.03, length: 0.1, chamferRadius: 0.01))
        handle.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        handle.position = comb.position + SCNVector3(0, 0.03, 0)
        root.addChildNode(handle)
    }

    /// Soft barn Dutch hinge leaf (B11)
    private static func addBarnDutchHingeLeaf(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.3, metalness: 0.7)
        for y in [0.65, 1.4] as [Float] {
            let leaf = SCNNode(geometry: SCNBox(width: 0.1, height: 0.16, length: 0.03, chamferRadius: 0.008))
            leaf.geometry?.firstMaterial = metal
            leaf.position = p + SCNVector3(1.35, y, 2.02)
            leaf.castsShadow = true
            root.addChildNode(leaf)
            let pin = SCNNode(geometry: SCNCylinder(radius: 0.015, height: 0.18))
            pin.geometry?.firstMaterial = metal
            pin.position = leaf.position + SCNVector3(0.05, 0, 0.02)
            root.addChildNode(pin)
        }
    }

    /// Soft orchard apple basket
    private static func addOrchardPropAppleBasket(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        let basket = SCNNode(geometry: SCNCylinder(radius: 0.28, height: 0.3))
        basket.geometry?.firstMaterial = wood
        basket.position = p + SCNVector3(-1.0, 0.2, -1.2)
        basket.castsShadow = true
        root.addChildNode(basket)
        for i in 0..<5 {
            let apple = SCNNode(geometry: SCNSphere(radius: 0.07))
            apple.geometry?.firstMaterial = Materials3D.matte(RanchPalette.clay, roughness: 0.8)
            apple.position = basket.position + SCNVector3(-0.1 + Float(i % 3) * 0.1, 0.15, -0.08 + Float(i / 3) * 0.12)
            root.addChildNode(apple)
        }
    }

    /// Soft Ray hat stand base
    private static func addRayHatStandBase(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let base = SCNNode(geometry: SCNCylinder(radius: 0.25, height: 0.08))
        base.geometry?.firstMaterial = wood
        base.position = p + SCNVector3(-1.5, 0.05, 0.7)
        base.castsShadow = true
        root.addChildNode(base)
        let pole = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 1.5))
        pole.geometry?.firstMaterial = wood
        pole.position = base.position + SCNVector3(0, 0.8, 0)
        root.addChildNode(pole)
        let top = SCNNode(geometry: SCNSphere(radius: 0.08))
        top.geometry?.firstMaterial = wood
        top.position = pole.position + SCNVector3(0, 0.8, 0)
        root.addChildNode(top)
    }

    /// Soft plaza fountain spout
    private static func addPlazaFountainSpout(to root: SCNNode, at p: SCNVector3) {
        let stone = Materials3D.matte(RanchPalette.stone, roughness: 0.88)
        let column = SCNNode(geometry: SCNCylinder(radius: 0.15, height: 1.0))
        column.geometry?.firstMaterial = stone
        column.position = p + SCNVector3(0, 0.7, 0)
        column.castsShadow = true
        root.addChildNode(column)
        let spout = SCNNode(geometry: SCNCone(topRadius: 0.02, bottomRadius: 0.06, height: 0.15))
        spout.geometry?.firstMaterial = stone
        spout.position = column.position + SCNVector3(0, 0.55, 0)
        root.addChildNode(spout)
    }

    /// Soft lawn sprinkler arc
    private static func addLawnSprinklerArc(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.6)
        let base = SCNNode(geometry: SCNCylinder(radius: 0.08, height: 0.1))
        base.geometry?.firstMaterial = metal
        base.position = p + SCNVector3(2.0, 0.06, 1.0)
        base.castsShadow = true
        root.addChildNode(base)
        let arm = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 0.35))
        arm.geometry?.firstMaterial = metal
        arm.eulerAngles.z = .pi / 4
        arm.position = base.position + SCNVector3(0.1, 0.15, 0)
        root.addChildNode(arm)
    }

    /// Soft beach sand comb
    private static func addBeachSandComb(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let handle = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 0.8))
        handle.geometry?.firstMaterial = wood
        handle.eulerAngles.z = .pi / 2
        handle.position = p + SCNVector3(-1.5, 0.1, 2.0)
        handle.castsShadow = true
        root.addChildNode(handle)
        for i in 0..<5 {
            let tine = SCNNode(geometry: SCNCylinder(radius: 0.01, height: 0.15))
            tine.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.5)
            tine.position = handle.position + SCNVector3(0.35, -0.05, -0.08 + Float(i) * 0.04)
            root.addChildNode(tine)
        }
    }

    /// Soft jump wing sandbag straps
    private static func addJumpWingSandbagStrap(to root: SCNNode, at p: SCNVector3) {
        let cloth = Materials3D.matte(RanchPalette.bark, roughness: 0.9)
        for x in [-3.5, 3.5] as [Float] {
            let strap = SCNNode(geometry: SCNBox(width: 0.04, height: 0.35, length: 0.02, chamferRadius: 0.005))
            strap.geometry?.firstMaterial = cloth
            strap.position = p + SCNVector3(x, 0.35, 0.6)
            strap.castsShadow = true
            root.addChildNode(strap)
        }
    }

    /// Soft race rail spacers
    private static func addRaceRailSpacer(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        for z in [-8.0, 0.0, 8.0] as [Float] {
            let spacer = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 0.25))
            spacer.geometry?.firstMaterial = wood
            spacer.eulerAngles.x = .pi / 2
            spacer.position = p + SCNVector3(-12.0, 0.6, z)
            spacer.castsShadow = true
            root.addChildNode(spacer)
        }
    }

    /// Soft pasture shade cloth ties
    private static func addPastureShadeClothTie(to root: SCNNode, at p: SCNVector3) {
        let rope = Materials3D.matte(RanchPalette.woodLight, roughness: 0.9)
        for x in [-2.0, 2.0] as [Float] {
            let tie = SCNNode(geometry: SCNTorus(ringRadius: 0.06, pipeRadius: 0.015))
            tie.geometry?.firstMaterial = rope
            tie.position = p + SCNVector3(x, 2.3, 4.0)
            tie.castsShadow = true
            root.addChildNode(tie)
        }
    }

    /// Soft forest trail log seat
    private static func addForestTrailLogSeat(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let log = SCNNode(geometry: SCNCylinder(radius: 0.22, height: 1.4))
        log.geometry?.firstMaterial = wood
        log.eulerAngles.z = .pi / 2
        log.position = p + SCNVector3(2.0, 0.25, -1.5)
        log.castsShadow = true
        root.addChildNode(log)
        let ring = SCNNode(geometry: SCNTorus(ringRadius: 0.18, pipeRadius: 0.02))
        ring.geometry?.firstMaterial = wood
        ring.eulerAngles.y = .pi / 2
        ring.position = log.position + SCNVector3(0.5, 0, 0)
        root.addChildNode(ring)
    }

    /// Soft Abby letter stake feet
    private static func addAbbyLetterStakeFoot(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for (dx, dz) in [(-10.0, 0.0), (10.0, 0.0), (0.0, -18.0), (0.0, 18.0)] as [(Float, Float)] {
            let foot = SCNNode(geometry: SCNCylinder(radius: 0.14, height: 0.06))
            foot.geometry?.firstMaterial = wood
            foot.position = p + SCNVector3(dx, 0.04, dz)
            foot.castsShadow = true
            root.addChildNode(foot)
        }
    }

    /// Soft house porch light
    private static func addHousePorchLight(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.55)
        let arm = SCNNode(geometry: SCNCylinder(radius: 0.025, height: 0.35))
        arm.geometry?.firstMaterial = metal
        arm.eulerAngles.z = .pi / 2
        arm.position = p + SCNVector3(0, 2.4, 2.15)
        arm.castsShadow = true
        root.addChildNode(arm)
        let globe = SCNNode(geometry: SCNSphere(radius: 0.1))
        globe.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.25, metalness: 0.1)
        globe.position = arm.position + SCNVector3(0.2, -0.08, 0)
        root.addChildNode(globe)
    }

    /// Soft wash rack brush rack
    private static func addWashRackBrushRack(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        let rack = SCNNode(geometry: SCNBox(width: 0.5, height: 0.08, length: 0.2, chamferRadius: 0.015))
        rack.geometry?.firstMaterial = wood
        rack.position = p + SCNVector3(-1.6, 1.15, 0.3)
        rack.castsShadow = true
        root.addChildNode(rack)
        for i in 0..<4 {
            let brush = SCNNode(geometry: SCNCylinder(radius: 0.015, height: 0.22))
            brush.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            brush.position = rack.position + SCNVector3(-0.15 + Float(i) * 0.1, 0.12, 0)
            root.addChildNode(brush)
        }
    }

    /// Soft barrel start line
    private static func addBarrelStartLine(to root: SCNNode, at p: SCNVector3) {
        let chalk = Materials3D.matte(RanchPalette.cream, roughness: 0.92)
        let line = SCNNode(geometry: SCNBox(width: 6.0, height: 0.02, length: 0.12, chamferRadius: 0.01))
        line.geometry?.firstMaterial = chalk
        line.position = p + SCNVector3(0, 0.02, -9.2)
        line.castsShadow = true
        root.addChildNode(line)
    }

    /// Soft wild meadow clover patch
    private static func addWildMeadowCloverPatch(to root: SCNNode, at p: SCNVector3) {
        let foliage = Materials3D.foliage(RanchPalette.sage)
        for i in 0..<10 {
            let leaf = SCNNode(geometry: SCNSphere(radius: 0.06))
            leaf.geometry?.firstMaterial = foliage
            leaf.position = p + SCNVector3(-2.0 + Float(i % 5) * 0.5, 0.05, -3.0 + Float(i / 5) * 0.4)
            leaf.scale = SCNVector3(1.3, 0.35, 1.2)
            leaf.castsShadow = true
            root.addChildNode(leaf)
        }
    }

    /// Soft Gary saddle rack pins
    private static func addGarySaddleRackPin(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.6)
        for i in 0..<3 {
            let pin = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 0.15))
            pin.geometry?.firstMaterial = metal
            pin.eulerAngles.x = .pi / 2
            pin.position = p + SCNVector3(-0.8 + Float(i) * 0.5, 1.2, 0.7)
            pin.castsShadow = true
            root.addChildNode(pin)
        }
    }

    /// Soft dressage center marker
    private static func addDressageCenterMarker(to root: SCNNode, at p: SCNVector3) {
        let chalk = Materials3D.matte(RanchPalette.cream, roughness: 0.92)
        let ring = SCNNode(geometry: SCNTorus(ringRadius: 0.8, pipeRadius: 0.03))
        ring.geometry?.firstMaterial = chalk
        ring.position = p + SCNVector3(0, 0.03, 0)
        ring.castsShadow = true
        root.addChildNode(ring)
        let x = SCNNode(geometry: SCNBox(width: 0.6, height: 0.02, length: 0.08, chamferRadius: 0.01))
        x.geometry?.firstMaterial = chalk
        x.position = p + SCNVector3(0, 0.02, 0)
        root.addChildNode(x)
        let x2 = SCNNode(geometry: SCNBox(width: 0.08, height: 0.02, length: 0.6, chamferRadius: 0.01))
        x2.geometry?.firstMaterial = chalk
        x2.position = p + SCNVector3(0, 0.02, 0)
        root.addChildNode(x2)
    }

    /// Soft town clock face rim
    private static func addTownClockFaceRim(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.55)
        let rim = SCNNode(geometry: SCNTorus(ringRadius: 0.5, pipeRadius: 0.04))
        rim.geometry?.firstMaterial = metal
        rim.eulerAngles.x = .pi / 2
        rim.position = p + SCNVector3(0, 4.2, 1.25)
        rim.castsShadow = true
        root.addChildNode(rim)
    }

    /// Soft Frank seed tray lids
    private static func addFrankSeedTrayLid(to root: SCNNode, at p: SCNVector3) {
        let plastic = Materials3D.satin(RanchPalette.skySoft, roughness: 0.4)
        for i in 0..<3 {
            let tray = SCNNode(geometry: SCNBox(width: 0.4, height: 0.06, length: 0.3, chamferRadius: 0.015))
            tray.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.55)
            tray.position = p + SCNVector3(0.5 + Float(i) * 0.5, 0.4, 1.0)
            tray.castsShadow = true
            root.addChildNode(tray)
            let lid = SCNNode(geometry: SCNBox(width: 0.42, height: 0.02, length: 0.32, chamferRadius: 0.01))
            lid.geometry?.firstMaterial = plastic
            lid.position = tray.position + SCNVector3(0, 0.04, 0)
            lid.eulerAngles.z = Float(i) * 0.05
            root.addChildNode(lid)
        }
    }

    /// Soft Rosa stall latch (B11)
    private static func addRosaStallLatch(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.3, metalness: 0.7)
        let latch = SCNNode(geometry: SCNBox(width: 0.2, height: 0.05, length: 0.04, chamferRadius: 0.008))
        latch.geometry?.firstMaterial = metal
        latch.position = p + SCNVector3(1.8, 1.1, 1.0)
        latch.castsShadow = true
        root.addChildNode(latch)
        let pivot = SCNNode(geometry: SCNCylinder(radius: 0.015, height: 0.06))
        pivot.geometry?.firstMaterial = metal
        pivot.eulerAngles.x = .pi / 2
        pivot.position = latch.position + SCNVector3(-0.08, 0, 0.02)
        root.addChildNode(pivot)
    }

    /// Soft Mary jar lids
    private static func addMaryJarLid(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.45)
        for i in 0..<3 {
            let lid = SCNNode(geometry: SCNCylinder(radius: 0.09, height: 0.025))
            lid.geometry?.firstMaterial = metal
            lid.position = p + SCNVector3(-0.5 + Float(i) * 0.25, 1.05, 0.85)
            lid.castsShadow = true
            root.addChildNode(lid)
        }
    }

    /// Soft Juan feed bucket
    private static func addJuanFeedBucket(to root: SCNNode, at p: SCNVector3) {
        let bucket = SCNNode(geometry: SCNCylinder(radius: 0.2, height: 0.3))
        bucket.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.5)
        bucket.position = p + SCNVector3(-0.8, 0.2, 1.2)
        bucket.castsShadow = true
        root.addChildNode(bucket)
        let handle = SCNNode(geometry: SCNTorus(ringRadius: 0.18, pipeRadius: 0.015))
        handle.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.55)
        handle.eulerAngles.x = .pi / 2
        handle.position = bucket.position + SCNVector3(0, 0.15, 0)
        root.addChildNode(handle)
        let grain = SCNNode(geometry: SCNCylinder(radius: 0.16, height: 0.08))
        grain.geometry?.firstMaterial = Materials3D.hay()
        grain.position = bucket.position + SCNVector3(0, 0.1, 0)
        root.addChildNode(grain)
    }

    /// Soft Mark scuba hose coil
    private static func addMarkScubaHoseCoil(to root: SCNNode, at p: SCNVector3) {
        let rubber = Materials3D.matte(RanchPalette.bark, roughness: 0.85)
        let coil = SCNNode(geometry: SCNTorus(ringRadius: 0.25, pipeRadius: 0.04))
        coil.geometry?.firstMaterial = rubber
        coil.position = p + SCNVector3(1.5, 0.3, 1.0)
        coil.castsShadow = true
        root.addChildNode(coil)
        let coil2 = SCNNode(geometry: SCNTorus(ringRadius: 0.18, pipeRadius: 0.035))
        coil2.geometry?.firstMaterial = rubber
        coil2.position = coil.position + SCNVector3(0, 0.05, 0)
        root.addChildNode(coil2)
    }

    /// Soft Olivia towel hooks
    private static func addOliviaTowelHook(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.55)
        for i in 0..<3 {
            let hook = SCNNode(geometry: SCNCylinder(radius: 0.015, height: 0.1))
            hook.geometry?.firstMaterial = metal
            hook.eulerAngles.x = .pi / 2
            hook.position = p + SCNVector3(1.4, 1.4 - Float(i) * 0.25, -0.2)
            hook.castsShadow = true
            root.addChildNode(hook)
            let towel = SCNNode(geometry: SCNBox(width: 0.25, height: 0.35, length: 0.03, chamferRadius: 0.01))
            towel.geometry?.firstMaterial = Materials3D.matte(RanchPalette.cream, roughness: 0.88)
            towel.position = hook.position + SCNVector3(0, -0.15, 0.05)
            root.addChildNode(towel)
        }
    }

    /// Soft jump ground pole cups
    private static func addJumpGroundPoleCup(to root: SCNNode, at p: SCNVector3) {
        let plastic = Materials3D.matte(RanchPalette.clay, roughness: 0.85)
        for x in [-1.5, 1.5] as [Float] {
            let cup = SCNNode(geometry: SCNCylinder(radius: 0.08, height: 0.12))
            cup.geometry?.firstMaterial = plastic
            cup.position = p + SCNVector3(x, 0.08, 0.8)
            cup.castsShadow = true
            root.addChildNode(cup)
        }
    }

    /// Soft race paddock post caps
    private static func addRacePaddockPostCap(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for z in [-6.0, 0.0, 6.0] as [Float] {
            let cap = SCNNode(geometry: SCNSphere(radius: 0.09))
            cap.geometry?.firstMaterial = wood
            cap.position = p + SCNVector3(-10.5, 1.3, z)
            cap.castsShadow = true
            root.addChildNode(cap)
        }
    }

    /// Soft pasture salt holder
    private static func addPastureSaltHolder(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        let holder = SCNNode(geometry: SCNBox(width: 0.45, height: 0.15, length: 0.35, chamferRadius: 0.03))
        holder.geometry?.firstMaterial = wood
        holder.position = p + SCNVector3(3.5, 0.12, 2.0)
        holder.castsShadow = true
        root.addChildNode(holder)
        let salt = SCNNode(geometry: SCNBox(width: 0.3, height: 0.18, length: 0.22, chamferRadius: 0.03))
        salt.geometry?.firstMaterial = Materials3D.matte(RanchPalette.cream, roughness: 0.93)
        salt.position = holder.position + SCNVector3(0, 0.15, 0)
        root.addChildNode(salt)
    }

    /// Soft beach shell scatter (B14)
    private static func addBeachShellScatter(to root: SCNNode, at p: SCNVector3) {
        let shell = Materials3D.matte(RanchPalette.cream, roughness: 0.88)
        for i in 0..<12 {
            let s = SCNNode(geometry: SCNSphere(radius: CGFloat(0.035 + Float(i % 4) * 0.012)))
            s.geometry?.firstMaterial = shell
            s.position = p + SCNVector3(-5.0 + Float(i) * 0.6, 0.03, 0.5 + Float(i % 3) * 0.25)
            s.scale = SCNVector3(1.4, 0.35, 1.0)
            s.castsShadow = true
            root.addChildNode(s)
        }
    }

    /// Soft house window latch bar
    private static func addHouseWindowLatchBar(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.3, metalness: 0.7)
        for x in [-1.8, 1.8] as [Float] {
            let bar = SCNNode(geometry: SCNCylinder(radius: 0.015, height: 0.2))
            bar.geometry?.firstMaterial = metal
            bar.eulerAngles.z = .pi / 2
            bar.position = p + SCNVector3(x, 1.6, 2.08)
            bar.castsShadow = true
            root.addChildNode(bar)
        }
    }

    /// Soft garden plot hose guide
    private static func addGardenPlotHoseGuide(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.5)
        for i in 0..<4 {
            let guide = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 0.35))
            guide.geometry?.firstMaterial = metal
            guide.position = p + SCNVector3(-2.0 + Float(i) * 1.0, 0.2, 1.5)
            guide.castsShadow = true
            root.addChildNode(guide)
            let eye = SCNNode(geometry: SCNTorus(ringRadius: 0.04, pipeRadius: 0.01))
            eye.geometry?.firstMaterial = metal
            eye.position = guide.position + SCNVector3(0, 0.15, 0)
            root.addChildNode(eye)
        }
    }

    /// Soft lawn croquet mallets
    private static func addLawnCroquetMallet(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for i in 0..<2 {
            let shaft = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 0.7))
            shaft.geometry?.firstMaterial = wood
            shaft.position = p + SCNVector3(-1.5 + Float(i) * 0.4, 0.4, 2.5)
            shaft.castsShadow = true
            root.addChildNode(shaft)
            let head = SCNNode(geometry: SCNCylinder(radius: 0.05, height: 0.15))
            head.geometry?.firstMaterial = wood
            head.eulerAngles.z = .pi / 2
            head.position = shaft.position + SCNVector3(0, -0.35, 0)
            root.addChildNode(head)
        }
    }

    /// Soft orchard ladder feet
    private static func addOrchardPropLadderFoot(to root: SCNNode, at p: SCNVector3) {
        let rubber = Materials3D.matte(RanchPalette.bark, roughness: 0.9)
        for x in [2.5, 3.0] as [Float] {
            let foot = SCNNode(geometry: SCNSphere(radius: 0.05))
            foot.geometry?.firstMaterial = rubber
            foot.position = p + SCNVector3(x, 0.05, -1.5)
            foot.scale = SCNVector3(1.3, 0.5, 1.2)
            foot.castsShadow = true
            root.addChildNode(foot)
        }
    }

    /// Soft plaza lamp post bases
    private static func addPlazaLampPostBase(to root: SCNNode, at p: SCNVector3) {
        let stone = Materials3D.matte(RanchPalette.stone, roughness: 0.9)
        for (dx, dz) in [(-3.5, -3.5), (3.5, -3.5), (-3.5, 3.5), (3.5, 3.5)] as [(Float, Float)] {
            let base = SCNNode(geometry: SCNCylinder(radius: 0.18, height: 0.15))
            base.geometry?.firstMaterial = stone
            base.position = p + SCNVector3(dx, 0.08, dz)
            base.castsShadow = true
            root.addChildNode(base)
        }
    }

    /// Soft forest fern bed
    private static func addForestFernBed(to root: SCNNode, at p: SCNVector3) {
        let fern = Materials3D.foliage(RanchPalette.sage)
        for i in 0..<7 {
            let clump = SCNNode(geometry: SCNSphere(radius: 0.12))
            clump.geometry?.firstMaterial = fern
            clump.position = p + SCNVector3(-4.0 + Float(i) * 0.9, 0.08, 2.5 + Float(i % 2) * 0.4)
            clump.scale = SCNVector3(1.4, 0.4, 1.2)
            clump.castsShadow = true
            root.addChildNode(clump)
        }
    }

    /// Soft barn Dutch bolt catch (B11)
    private static func addBarnDutchBoltCatch(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.3, metalness: 0.7)
        let catchPlate = SCNNode(geometry: SCNBox(width: 0.1, height: 0.12, length: 0.04, chamferRadius: 0.01))
        catchPlate.geometry?.firstMaterial = metal
        catchPlate.position = p + SCNVector3(1.7, 1.15, 2.05)
        catchPlate.castsShadow = true
        root.addChildNode(catchPlate)
        let slot = SCNNode(geometry: SCNBox(width: 0.04, height: 0.06, length: 0.02, chamferRadius: 0.005))
        slot.geometry?.firstMaterial = Materials3D.matte(RanchPalette.bark, roughness: 0.95)
        slot.position = catchPlate.position + SCNVector3(0, 0, 0.03)
        root.addChildNode(slot)
    }

    /// Soft Gary pad clips extra
    private static func addGaryPadClipExtra(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.6)
        for i in 0..<4 {
            let clip = SCNNode(geometry: SCNBox(width: 0.04, height: 0.07, length: 0.025, chamferRadius: 0.006))
            clip.geometry?.firstMaterial = metal
            clip.position = p + SCNVector3(0.4 + Float(i) * 0.25, 1.15, 0.75)
            clip.castsShadow = true
            root.addChildNode(clip)
        }
    }

    /// Soft dressage rail braces
    private static func addDressageRailBrace(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for (dx, dz) in [(-12.0, -10.0), (12.0, -10.0), (-12.0, 10.0), (12.0, 10.0)] as [(Float, Float)] {
            let brace = SCNNode(geometry: SCNCylinder(radius: 0.035, height: 0.9))
            brace.geometry?.firstMaterial = wood
            brace.eulerAngles.z = 0.35
            brace.position = p + SCNVector3(dx, 0.45, dz)
            brace.castsShadow = true
            root.addChildNode(brace)
        }
    }

    /// Soft wash soap dish extra
    private static func addWashSoapDishExtra(to root: SCNNode, at p: SCNVector3) {
        let dish = SCNNode(geometry: SCNCylinder(radius: 0.12, height: 0.03))
        dish.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.5)
        dish.position = p + SCNVector3(-0.5, 0.9, 0.7)
        dish.castsShadow = true
        root.addChildNode(dish)
        let soap = SCNNode(geometry: SCNBox(width: 0.1, height: 0.04, length: 0.06, chamferRadius: 0.015))
        soap.geometry?.firstMaterial = Materials3D.matte(RanchPalette.cream, roughness: 0.85)
        soap.position = dish.position + SCNVector3(0, 0.03, 0)
        root.addChildNode(soap)
    }

    /// Soft barrel cone stack
    private static func addBarrelConeStack(to root: SCNNode, at p: SCNVector3) {
        let rubber = Materials3D.matte(RanchPalette.clay, roughness: 0.88)
        for i in 0..<4 {
            let cone = SCNNode(geometry: SCNCone(topRadius: 0.02, bottomRadius: 0.11, height: 0.38))
            cone.geometry?.firstMaterial = rubber
            cone.position = p + SCNVector3(8.0, 0.22 + Float(i) * 0.08, -2.0 + Float(i) * 0.05)
            cone.castsShadow = true
            root.addChildNode(cone)
        }
    }

    /// Soft Ray drawer pulls
    private static func addRayDrawerPull(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.55)
        for i in 0..<4 {
            let pull = SCNNode(geometry: SCNCylinder(radius: 0.015, height: 0.1))
            pull.geometry?.firstMaterial = metal
            pull.eulerAngles.z = .pi / 2
            pull.position = p + SCNVector3(-0.6 + Float(i) * 0.3, 0.55, 0.88)
            pull.castsShadow = true
            root.addChildNode(pull)
        }
    }

    /// Soft well bucket spout
    private static func addWellBucketSpout(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.55)
        let spout = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 0.18))
        spout.geometry?.firstMaterial = metal
        spout.eulerAngles.z = .pi / 2
        spout.position = p + SCNVector3(0.75, 1.0, 0.1)
        spout.castsShadow = true
        root.addChildNode(spout)
        let lip = SCNNode(geometry: SCNTorus(ringRadius: 0.04, pipeRadius: 0.01))
        lip.geometry?.firstMaterial = metal
        lip.position = spout.position + SCNVector3(0.1, 0, 0)
        root.addChildNode(lip)
    }

    /// Soft town bench feet
    private static func addTownBenchFoot(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for x in [-0.55, 0.55] as [Float] {
            let foot = SCNNode(geometry: SCNBox(width: 0.12, height: 0.06, length: 0.35, chamferRadius: 0.015))
            foot.geometry?.firstMaterial = wood
            foot.position = p + SCNVector3(1.5 + x, 0.05, -1.2)
            foot.castsShadow = true
            root.addChildNode(foot)
        }
    }

    /// Soft jump wing flag holders
    private static func addJumpWingFlagHolder(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.55)
        for x in [-4.5, 4.5] as [Float] {
            let tube = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 0.2))
            tube.geometry?.firstMaterial = metal
            tube.position = p + SCNVector3(x, 1.1, 1.0)
            tube.castsShadow = true
            root.addChildNode(tube)
            let flag = SCNNode(geometry: SCNBox(width: 0.25, height: 0.18, length: 0.02, chamferRadius: 0.005))
            flag.geometry?.firstMaterial = Materials3D.matte(RanchPalette.clay, roughness: 0.8)
            flag.position = tube.position + SCNVector3(0.15, 0.15, 0)
            root.addChildNode(flag)
        }
    }

    /// Soft race finish post caps
    private static func addRaceFinishPostCap(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.bark)
        for x in [-11.5, 11.5] as [Float] {
            let cap = SCNNode(geometry: SCNSphere(radius: 0.1))
            cap.geometry?.firstMaterial = wood
            cap.position = p + SCNVector3(x, 3.3, 14.0)
            cap.castsShadow = true
            root.addChildNode(cap)
        }
    }

    /// Soft pasture hitch rope
    private static func addPastureHitchRope(to root: SCNNode, at p: SCNVector3) {
        let rope = Materials3D.matte(RanchPalette.woodLight, roughness: 0.9)
        let coil = SCNNode(geometry: SCNTorus(ringRadius: 0.15, pipeRadius: 0.025))
        coil.geometry?.firstMaterial = rope
        coil.position = p + SCNVector3(5.0, 0.9, -2.0)
        coil.castsShadow = true
        root.addChildNode(coil)
        let hang = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 0.4))
        hang.geometry?.firstMaterial = rope
        hang.position = coil.position + SCNVector3(0, -0.25, 0)
        root.addChildNode(hang)
    }

    /// Soft Frank hoe blade
    private static func addFrankHoeBlade(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.65)
        let blade = SCNNode(geometry: SCNBox(width: 0.25, height: 0.08, length: 0.03, chamferRadius: 0.008))
        blade.geometry?.firstMaterial = metal
        blade.position = p + SCNVector3(-1.5, 0.35, 0.6)
        blade.castsShadow = true
        root.addChildNode(blade)
        let shaft = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 0.9))
        shaft.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        shaft.position = blade.position + SCNVector3(0, 0.5, 0)
        root.addChildNode(shaft)
    }

    /// Soft Rosa grain lid ring
    private static func addRosaGrainLidRing(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.55)
        let ring = SCNNode(geometry: SCNTorus(ringRadius: 0.38, pipeRadius: 0.02))
        ring.geometry?.firstMaterial = metal
        ring.position = p + SCNVector3(1.8, 0.8, -1.2)
        ring.castsShadow = true
        root.addChildNode(ring)
    }

    /// Soft Mary candy scoop rest
    private static func addMaryCandyScoopRest(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        let rest = SCNNode(geometry: SCNBox(width: 0.25, height: 0.04, length: 0.15, chamferRadius: 0.01))
        rest.geometry?.firstMaterial = wood
        rest.position = p + SCNVector3(0.5, 0.9, 0.75)
        rest.castsShadow = true
        root.addChildNode(rest)
        let scoop = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 0.12))
        scoop.geometry?.firstMaterial = wood
        scoop.eulerAngles.z = .pi / 2
        scoop.position = rest.position + SCNVector3(0, 0.04, 0)
        root.addChildNode(scoop)
    }

    /// Soft Juan gate stop (B11)
    private static func addJuanGateStop(to root: SCNNode, at p: SCNVector3) {
        let rubber = Materials3D.matte(RanchPalette.bark, roughness: 0.9)
        let stop = SCNNode(geometry: SCNSphere(radius: 0.05))
        stop.geometry?.firstMaterial = rubber
        stop.position = p + SCNVector3(2.1, 0.15, 0.4)
        stop.castsShadow = true
        root.addChildNode(stop)
        let plate = SCNNode(geometry: SCNBox(width: 0.1, height: 0.08, length: 0.04, chamferRadius: 0.01))
        plate.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.6)
        plate.position = stop.position + SCNVector3(0, 0.08, 0)
        root.addChildNode(plate)
    }

    /// Soft Mark scuba gauge
    private static func addMarkScubaGauge(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.55)
        let gauge = SCNNode(geometry: SCNCylinder(radius: 0.06, height: 0.04))
        gauge.geometry?.firstMaterial = metal
        gauge.eulerAngles.x = .pi / 2
        gauge.position = p + SCNVector3(-1.6, 0.85, 1.2)
        gauge.castsShadow = true
        root.addChildNode(gauge)
        let face = SCNNode(geometry: SCNCylinder(radius: 0.05, height: 0.01))
        face.geometry?.firstMaterial = Materials3D.matte(RanchPalette.cream, roughness: 0.8)
        face.eulerAngles.x = .pi / 2
        face.position = gauge.position + SCNVector3(0, 0, 0.025)
        root.addChildNode(face)
    }

    /// Soft Olivia sponge clips
    private static func addOliviaSpongeClip(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.55)
        for i in 0..<3 {
            let clip = SCNNode(geometry: SCNBox(width: 0.04, height: 0.06, length: 0.025, chamferRadius: 0.006))
            clip.geometry?.firstMaterial = metal
            clip.position = p + SCNVector3(1.0 + Float(i) * 0.15, 1.05, 0.4)
            clip.castsShadow = true
            root.addChildNode(clip)
        }
    }

    /// Soft house stoop boot scraper
    private static func addHouseStoopBootScraper(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.6)
        let bar = SCNNode(geometry: SCNCylinder(radius: 0.025, height: 0.5))
        bar.geometry?.firstMaterial = metal
        bar.eulerAngles.z = .pi / 2
        bar.position = p + SCNVector3(0.5, 0.12, 2.5)
        bar.castsShadow = true
        root.addChildNode(bar)
        for x in [-0.2, 0.2] as [Float] {
            let leg = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 0.15))
            leg.geometry?.firstMaterial = metal
            leg.position = bar.position + SCNVector3(x, -0.08, 0)
            root.addChildNode(leg)
        }
    }

    /// Soft lawn hose bib guard
    private static func addLawnHoseBibGuard(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.5)
        let guard = SCNNode(geometry: SCNBox(width: 0.2, height: 0.25, length: 0.15, chamferRadius: 0.02))
        guard.geometry?.firstMaterial = metal
        guard.position = p + SCNVector3(1.8, 0.2, -1.2)
        guard.castsShadow = true
        root.addChildNode(guard)
    }

    /// Soft orchard crate labels
    private static func addOrchardPropCrateLabel(to root: SCNNode, at p: SCNVector3) {
        let paper = Materials3D.matte(RanchPalette.cream, roughness: 0.9)
        for i in 0..<3 {
            let label = SCNNode(geometry: SCNBox(width: 0.15, height: 0.08, length: 0.01, chamferRadius: 0.003))
            label.geometry?.firstMaterial = paper
            label.position = p + SCNVector3(-2.5, 0.35 + Float(i) * 0.32, 0.95)
            label.castsShadow = true
            root.addChildNode(label)
        }
    }

    /// Soft beach tide staff rings
    private static func addBeachTideStaffRing(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.5)
        for i in 0..<4 {
            let ring = SCNNode(geometry: SCNTorus(ringRadius: 0.06, pipeRadius: 0.012))
            ring.geometry?.firstMaterial = metal
            ring.position = p + SCNVector3(4.5, 0.3 + Float(i) * 0.25, -2.0)
            ring.castsShadow = true
            root.addChildNode(ring)
        }
    }

    /// Soft plaza cobble center (B14)
    private static func addPlazaCobbleCenter(to root: SCNNode, at p: SCNVector3) {
        let stone = Materials3D.matte(RanchPalette.stone, roughness: 0.93)
        for i in 0..<6 {
            let ang = Float(i) * 1.047
            let cobble = SCNNode(geometry: SCNSphere(radius: 0.1))
            cobble.geometry?.firstMaterial = stone
            cobble.position = p + SCNVector3(cos(ang) * 0.8, 0.04, sin(ang) * 0.8)
            cobble.scale = SCNVector3(1.3, 0.4, 1.1)
            cobble.castsShadow = true
            root.addChildNode(cobble)
        }
    }

    /// Soft wild meadow thistle extra
    private static func addWildMeadowThistleExtra(to root: SCNNode, at p: SCNVector3) {
        let stemMat = Materials3D.foliage(RanchPalette.sage)
        for i in 0..<5 {
            let stem = SCNNode(geometry: SCNCylinder(radius: 0.012, height: 0.4))
            stem.geometry?.firstMaterial = stemMat
            stem.position = p + SCNVector3(1.0 + Float(i) * 0.7, 0.22, -3.0 + Float(i % 2) * 0.3)
            stem.castsShadow = true
            root.addChildNode(stem)
            let head = SCNNode(geometry: SCNSphere(radius: 0.05))
            head.geometry?.firstMaterial = Materials3D.matte(RanchPalette.clay, roughness: 0.85)
            head.position = stem.position + SCNVector3(0, 0.22, 0)
            root.addChildNode(head)
        }
    }

    /// Soft Abby letter clips extra
    private static func addAbbyLetterClipExtra(to root: SCNNode, at p: SCNVector3) {
        let metal = Materials3D.satin(RanchPalette.stone, roughness: 0.35, metalness: 0.6)
        for (dx, dz) in [(0.0, -18.0), (0.0, 18.0)] as [(Float, Float)] {
            let clip = SCNNode(geometry: SCNBox(width: 0.05, height: 0.07, length: 0.025, chamferRadius: 0.006))
            clip.geometry?.firstMaterial = metal
            clip.position = p + SCNVector3(dx, 0.55, dz)
            clip.castsShadow = true
            root.addChildNode(clip)
        }
    }

    private static func addPond(to root: SCNNode, at p: SCNVector3) {
        let water = SCNNode(geometry: SCNCylinder(radius: 2.8, height: 0.1))
        water.geometry?.firstMaterial = Materials3D.water()
        water.position = p + SCNVector3(0, 0.05, 0)
        root.addChildNode(water)
        let rim = SCNNode(geometry: SCNTorus(ringRadius: 2.95, pipeRadius: 0.14))
        rim.geometry?.firstMaterial = Materials3D.matte(RanchPalette.stone, roughness: 0.88)
        rim.position = p + SCNVector3(0, 0.1, 0)
        root.addChildNode(rim)
        // Irregular shoreline rocks (HT — not evenly spaced spheres)
        for i in 0..<10 {
            let rock = SCNNode(geometry: SCNSphere(radius: CGFloat(0.16 + Float(i % 4) * 0.07)))
            rock.geometry?.firstMaterial = Materials3D.matte(RanchPalette.stone, roughness: 0.92)
            let a = Float(i) / 10 * (.pi * 2) + Float(i % 3) * 0.12
            let rad: Float = 2.85 + Float(i % 3) * 0.35
            rock.position = p + SCNVector3(cos(a) * rad, 0.08 + Float(i % 3) * 0.04, sin(a) * rad)
            rock.scale = SCNVector3(1.15 + Float(i % 3) * 0.2, 0.55 + Float(i % 2) * 0.15, 1.0)
            rock.castsShadow = true
            root.addChildNode(rock)
        }
        // Soft reed blades at water edge
        let reedMat = Materials3D.foliage(RanchPalette.sageDeep)
        reedMat.isDoubleSided = true
        for i in 0..<16 {
            let a = Float(i) / 16 * (.pi * 2)
            let blade = GeometryKit3D.taperedBlade(
                width: 0.05, height: CGFloat(0.45 + Float(i % 4) * 0.12),
                material: reedMat, curve: 0.14
            )
            blade.position = p + SCNVector3(cos(a) * 2.55, 0.05, sin(a) * 2.55)
            blade.eulerAngles.y = a
            blade.castsShadow = false
            root.addChildNode(blade)
        }
        // Soft lily pads — HT pond life, not empty water disc
        let padMat = Materials3D.foliage(RanchPalette.sage)
        padMat.isDoubleSided = true
        for i in 0..<5 {
            let pad = SCNNode(geometry: SCNCylinder(radius: CGFloat(0.22 + Float(i % 3) * 0.06), height: 0.02))
            pad.geometry?.firstMaterial = padMat
            let a = Float(i) * 1.35 + 0.4
            let r: Float = 0.6 + Float(i) * 0.28
            pad.position = p + SCNVector3(cos(a) * r, 0.12, sin(a) * r)
            root.addChildNode(pad)
        }
    }

    /// Soft packed-earth yard path — house porch to barn aisle (HT homestead)
    private static func addYardPath(to root: SCNNode, from a: SCNVector3, to b: SCNVector3) {
        let steps = 14
        let dirt = Materials3D.matte(RanchPalette.dirt, roughness: 0.95, map: TextureFactory3D.dirt)
        dirt.diffuse.contentsTransform = SCNMatrix4MakeScale(2, 2, 1)
        for i in 1..<steps {
            let t = Float(i) / Float(steps)
            let x = a.x + (b.x - a.x) * t
            let z = a.z + (b.z - a.z) * t
            // Slight weave so path is not a laser line
            let weave = sin(t * .pi * 3) * 0.35
            let stone = SCNNode(geometry: SCNCylinder(radius: CGFloat(0.42 + Float(i % 3) * 0.08), height: 0.04))
            stone.geometry?.firstMaterial = dirt
            stone.position = SCNVector3(x + weave, 0.02, z)
            stone.eulerAngles.y = Float(i) * 0.4
            root.addChildNode(stone)
        }
    }

    private static func addArena(to root: SCNNode, at p: SCNVector3, color: UIColor, wide: Bool = false) {
        let w: CGFloat = wide ? 20 : 11
        let l: CGFloat = wide ? 9 : 9
        let padMat = Materials3D.matte(color, roughness: 0.92, map: TextureFactory3D.dirt)
        padMat.diffuse.contentsTransform = SCNMatrix4MakeScale(Float(6), Float(6), 1)
        let pad = SCNNode(geometry: SCNBox(width: w, height: 0.06, length: l, chamferRadius: 0.08))
        pad.geometry?.firstMaterial = padMat
        pad.position = p + SCNVector3(0, 0.03, 0)
        root.addChildNode(pad)
        // Soft dirt feather at arena lip
        let stampImg = TextureFactory3D.dirtStamp
        for i in 0..<12 {
            let t = Float(i) / 11
            let stampMat = SCNMaterial()
            stampMat.lightingModel = .constant
            stampMat.diffuse.contents = stampImg
            stampMat.transparent.contents = stampImg
            stampMat.transparencyMode = .aOne
            stampMat.writesToDepthBuffer = false
            stampMat.transparency = 0.4
            let stamp = SCNNode(geometry: SCNPlane(width: 1.4, height: 1.1))
            stamp.geometry?.firstMaterial = stampMat
            stamp.eulerAngles.x = -.pi / 2
            stamp.position = p + SCNVector3(
                Float(w) * 0.5 * (i % 2 == 0 ? 1 : -1) + Float.random(in: -0.2...0.2),
                0.035,
                -Float(l) * 0.45 + t * Float(l) * 0.9
            )
            root.addChildNode(stamp)
        }
        for dx in [-w / 2, w / 2] {
            // Round arena posts + rails (HT timber)
            for z: Float in [Float(-l / 2), 0, Float(l / 2)] {
                let post = SCNNode(geometry: SCNCylinder(radius: 0.07, height: 1.05))
                post.geometry?.firstMaterial = Materials3D.wood(RanchPalette.cream)
                post.position = p + SCNVector3(Float(dx), 0.52, z)
                post.castsShadow = true
                root.addChildNode(post)
            }
            for y: Float in [0.35, 0.75] {
                let rail = SCNNode(geometry: SCNCylinder(radius: 0.04, height: l + 0.35))
                rail.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
                rail.eulerAngles.x = Float.pi / 2
                rail.position = p + SCNVector3(Float(dx), y, 0)
                rail.castsShadow = true
                root.addChildNode(rail)
            }
        }
        // End rails close the rectangle
        for dz in [-l / 2, l / 2] {
            for x: Float in [Float(-w / 2), 0, Float(w / 2)] {
                let post = SCNNode(geometry: SCNCylinder(radius: 0.065, height: 1.0))
                post.geometry?.firstMaterial = Materials3D.wood(RanchPalette.cream)
                post.position = p + SCNVector3(x, 0.5, Float(dz))
                root.addChildNode(post)
            }
            for y: Float in [0.35, 0.75] {
                let rail = SCNNode(geometry: SCNCylinder(radius: 0.038, height: w + 0.2))
                rail.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
                rail.eulerAngles.z = Float.pi / 2
                rail.position = p + SCNVector3(0, y, Float(dz))
                root.addChildNode(rail)
            }
        }
    }

    /// HT jump standards + round rails (not empty dirt pad)
    private static func addJumpCourse(to root: SCNNode, at p: SCNVector3) {
        let wood = Materials3D.wood(RanchPalette.woodLight)
        let paint = Materials3D.satin(RanchPalette.cream, roughness: 0.55)
        for (ox, oz, h) in [(-2.5, -1.5, 0.85), (0.5, 0.8, 1.05), (2.8, -0.6, 0.95)] as [(Float, Float, Float)] {
            for xSign: Float in [-1, 1] {
                let std = SCNNode(geometry: SCNCylinder(radius: 0.06, height: CGFloat(h + 0.35)))
                std.geometry?.firstMaterial = wood
                std.position = p + SCNVector3(ox + xSign * 1.35, (h + 0.35) * 0.5, oz)
                std.castsShadow = true
                root.addChildNode(std)
            }
            for railI in 0..<2 {
                let rail = SCNNode(geometry: SCNCylinder(radius: 0.05, height: 2.6))
                rail.geometry?.firstMaterial = railI == 0 ? paint : wood
                rail.eulerAngles.z = Float.pi / 2
                rail.position = p + SCNVector3(ox, 0.35 + Float(railI) * h * 0.45, oz)
                rail.castsShadow = true
                root.addChildNode(rail)
            }
            // Soft ground line / takeoff strip under each fence
            let strip = SCNNode(geometry: SCNBox(width: 2.8, height: 0.04, length: 0.35, chamferRadius: 0.02))
            strip.geometry?.firstMaterial = Materials3D.matte(RanchPalette.sand, roughness: 0.9)
            strip.position = p + SCNVector3(ox, 0.03, oz)
            root.addChildNode(strip)
        }
    }

    /// Cloverleaf barrel markers
    private static func addBarrelPattern(to root: SCNNode, at p: SCNVector3) {
        let barrelMat = Materials3D.satin(RanchPalette.terracotta, roughness: 0.7, map: TextureFactory3D.wood)
        for (ox, oz) in [(-2.2, 1.8), (2.2, 1.8), (0, -2.4)] as [(Float, Float)] {
            let barrel = SCNNode(geometry: SCNCylinder(radius: 0.38, height: 0.95))
            barrel.geometry?.firstMaterial = barrelMat
            barrel.position = p + SCNVector3(ox, 0.48, oz)
            barrel.castsShadow = true
            root.addChildNode(barrel)
            let rim = SCNNode(geometry: SCNTorus(ringRadius: 0.38, pipeRadius: 0.03))
            rim.geometry?.firstMaterial = Materials3D.satin(RanchPalette.bark, roughness: 0.5, metalness: 0.2)
            rim.position = p + SCNVector3(ox, 0.92, oz)
            root.addChildNode(rim)
            // Mid hoop band — HT barrel read
            let mid = SCNNode(geometry: SCNTorus(ringRadius: 0.39, pipeRadius: 0.025))
            mid.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.55)
            mid.position = p + SCNVector3(ox, 0.48, oz)
            root.addChildNode(mid)
        }
    }

    /// Soft dressage arena letters A/C/E/B
    private static func addDressageLetters(to root: SCNNode, at p: SCNVector3) {
        let letters: [(String, Float, Float)] = [("A", 0, 4.2), ("C", 0, -4.2), ("E", -5.0, 0), ("B", 5.0, 0)]
        for (ch, x, z) in letters {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.08, height: 1.1))
            post.geometry?.firstMaterial = Materials3D.wood(RanchPalette.cream)
            post.position = p + SCNVector3(x, 0.55, z)
            root.addChildNode(post)
            let text = SCNText(string: ch, extrusionDepth: 0.04)
            text.font = UIFont(name: "Georgia-Bold", size: 0.38) ?? .systemFont(ofSize: 0.38, weight: .bold)
            text.firstMaterial = Materials3D.satin(RanchPalette.hudInk, roughness: 0.45)
            let label = SCNNode(geometry: text)
            let (bmin, bmax) = label.boundingBox
            label.pivot = SCNMatrix4MakeTranslation((bmin.x + bmax.x) / 2, bmin.y, 0)
            label.position = p + SCNVector3(x, 1.15, z)
            label.eulerAngles.y = atan2(-x, -z)
            root.addChildNode(label)
            // Soft base cone under letter post
            let cone = SCNNode(geometry: SCNCone(topRadius: 0.02, bottomRadius: 0.16, height: 0.22))
            cone.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.7)
            cone.position = p + SCNVector3(x, 0.12, z)
            root.addChildNode(cone)
        }
    }

    /// Soft race start/finish posts
    private static func addRaceGates(to root: SCNNode, at p: SCNVector3) {
        let stripe = Materials3D.satin(RanchPalette.accent, roughness: 0.5)
        for xSign: Float in [-1, 1] {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.09, height: 2.4))
            post.geometry?.firstMaterial = Materials3D.wood(RanchPalette.cream)
            post.position = p + SCNVector3(xSign * 4.2, 1.2, -3.5)
            post.castsShadow = true
            root.addChildNode(post)
        }
        let beam = SCNNode(geometry: SCNCylinder(radius: 0.06, height: 8.5))
        beam.geometry?.firstMaterial = stripe
        beam.eulerAngles.z = Float.pi / 2
        beam.position = p + SCNVector3(0, 2.25, -3.5)
        root.addChildNode(beam)
        // Soft finish pennants on gate posts
        for xSign: Float in [-1, 1] {
            let flag = SCNNode(geometry: SCNBox(width: 0.55, height: 0.35, length: 0.03, chamferRadius: 0.01))
            flag.geometry?.firstMaterial = Materials3D.satin(RanchPalette.terracotta, roughness: 0.6)
            flag.position = p + SCNVector3(xSign * 4.2 + xSign * 0.35, 2.15, -3.5)
            root.addChildNode(flag)
        }
    }

    /// Wash rack — round posts, soft pad, hanging hose (HT barn-yard prop)
    private static func addWashRack(to root: SCNNode, at p: SCNVector3) {
        let pad = SCNNode(geometry: SCNCylinder(radius: 2.2, height: 0.08))
        pad.geometry?.firstMaterial = Materials3D.matte(RanchPalette.stone, roughness: 0.9, map: TextureFactory3D.dirt)
        pad.position = p + SCNVector3(0, 0.04, 0)
        root.addChildNode(pad)
        for i in 0..<4 {
            let a = Float(i) / 4 * (.pi * 2) + 0.4
            let post = SCNNode(geometry: SCNCylinder(radius: 0.08, height: 2.2))
            post.geometry?.firstMaterial = Materials3D.wood(RanchPalette.cream)
            post.position = p + SCNVector3(cos(a) * 1.6, 1.1, sin(a) * 1.6)
            post.castsShadow = true
            root.addChildNode(post)
        }
        let cross = SCNNode(geometry: SCNCylinder(radius: 0.05, height: 3.2))
        cross.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
        cross.eulerAngles.z = Float.pi / 2
        cross.position = p + SCNVector3(0, 2.05, 0)
        root.addChildNode(cross)
        let trough = SCNNode(geometry: SCNCylinder(radius: 0.45, height: 0.35))
        trough.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        trough.position = p + SCNVector3(0.9, 0.22, 0.6)
        root.addChildNode(trough)
        let water = SCNNode(geometry: SCNCylinder(radius: 0.36, height: 0.06))
        water.geometry?.firstMaterial = Materials3D.water()
        water.position = p + SCNVector3(0.9, 0.38, 0.6)
        root.addChildNode(water)
        // Soft hanging hose from crossbeam (HT wash rack)
        let hoseMat = Materials3D.satin(
            UIColor(red: 0.22, green: 0.38, blue: 0.55, alpha: 1),
            roughness: 0.65
        )
        let hose = SCNNode(geometry: SCNCylinder(radius: 0.035, height: 1.35))
        hose.geometry?.firstMaterial = hoseMat
        hose.position = p + SCNVector3(-0.55, 1.35, 0.15)
        hose.eulerAngles.x = 0.35
        root.addChildNode(hose)
        let nozzle = SCNNode(geometry: SCNCylinder(radius: 0.045, height: 0.18))
        nozzle.geometry?.firstMaterial = Materials3D.satin(RanchPalette.stone, roughness: 0.4, metalness: 0.35)
        nozzle.position = p + SCNVector3(-0.55, 0.72, 0.35)
        root.addChildNode(nozzle)
    }

    /// Soft garden beds — photo dirt + foliage rows (not empty lawn)
    private static func addGardenPlots(to root: SCNNode, at p: SCNVector3) {
        let dirt = Materials3D.dirt()
        for row in 0..<3 {
            let bed = SCNNode(geometry: SCNBox(width: 4.2, height: 0.14, length: 1.1, chamferRadius: 0.05))
            bed.geometry?.firstMaterial = dirt
            bed.position = p + SCNVector3(0, 0.08, Float(row) * 1.4 - 1.4)
            bed.castsShadow = true
            root.addChildNode(bed)
            let plantMat = Materials3D.foliage(
                [RanchPalette.meadow, RanchPalette.sage, RanchPalette.ochre][row]
            )
            for c in 0..<8 {
                let plant = GeometryKit3D.taperedBlade(
                    width: 0.08, height: CGFloat(0.28 + Float(c % 3) * 0.08),
                    material: plantMat, curve: 0.1
                )
                plant.position = p + SCNVector3(
                    Float(c) * 0.5 - 1.75,
                    0.12,
                    Float(row) * 1.4 - 1.4
                )
                plant.eulerAngles.y = Float(c) * 0.4
                root.addChildNode(plant)
            }
        }
        // Low garden rail posts (HT plot edge)
        for (x, z) in [(-2.3, -2.2), (2.3, -2.2), (-2.3, 2.2), (2.3, 2.2)] as [(Float, Float)] {
            let post = SCNNode(geometry: SCNCylinder(radius: 0.05, height: 0.7))
            post.geometry?.firstMaterial = Materials3D.wood()
            post.position = p + SCNVector3(x, 0.35, z)
            root.addChildNode(post)
        }
        for z: Float in [-2.2, 2.2] {
            let rail = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 4.6))
            rail.geometry?.firstMaterial = Materials3D.wood(RanchPalette.woodLight)
            rail.eulerAngles.z = Float.pi / 2
            rail.position = p + SCNVector3(0, 0.55, z)
            root.addChildNode(rail)
        }
    }

    /// Soft orchard fruit spheres in canopy — HT orchard read
    private static func addOrchardFruit(to root: SCNNode, at p: SCNVector3) {
        let fruitMat = Materials3D.satin(
            UIColor(red: 0.78, green: 0.22, blue: 0.18, alpha: 1),
            roughness: 0.55
        )
        for i in 0..<18 {
            let a = Float(i) * 0.9
            let rad: Float = 1.2 + Float(i % 5) * 0.55
            let fruit = SCNNode(geometry: SCNSphere(radius: 0.07))
            fruit.geometry?.firstMaterial = fruitMat
            fruit.position = p + SCNVector3(
                cos(a) * rad,
                1.6 + Float(i % 4) * 0.35,
                sin(a) * rad * 0.85
            )
            root.addChildNode(fruit)
        }
    }

    private static func addTownShops(to root: SCNNode) {
        let shops: [(WorldPlace, UIColor)] = [
            (.maryTreats, RanchPalette.cream), (.garyTack, RanchPalette.woodLight),
            (.rayBoutique, RanchPalette.ochre), (.markEquipment, RanchPalette.stone),
            (.frankGarden, RanchPalette.sage), (.rosaHorses, RanchPalette.terracotta),
            (.juanBreeding, RanchPalette.ochre)
        ]
        for (place, color) in shops {
            let p = WorldCoords3D.place(place)
            let shop = SCNNode(geometry: SCNBox(width: 3.4, height: 2.8, length: 3.8, chamferRadius: 0.12))
            shop.geometry?.firstMaterial = Materials3D.satin(color, roughness: 0.62, map: TextureFactory3D.wood)
            shop.position = p + SCNVector3(0, 1.4, 0)
            shop.castsShadow = true
            root.addChildNode(shop)
            // Soft pitched roof pair (HT town — not flat slab)
            let roofL = SCNNode(geometry: SCNBox(width: 2.2, height: 0.2, length: 4.3, chamferRadius: 0.03))
            roofL.geometry?.firstMaterial = Materials3D.shingles()
            roofL.position = p + SCNVector3(-0.85, 3.15, 0)
            roofL.eulerAngles.z = 0.32
            root.addChildNode(roofL)
            let roofR = roofL.clone()
            roofR.position = p + SCNVector3(0.85, 3.15, 0)
            roofR.eulerAngles.z = -0.32
            root.addChildNode(roofR)
            let awning = SCNNode(geometry: SCNBox(width: 2.4, height: 0.08, length: 1.1, chamferRadius: 0.02))
            awning.geometry?.firstMaterial = Materials3D.satin(RanchPalette.cream, roughness: 0.7)
            awning.position = p + SCNVector3(0, 2.05, 2.15)
            awning.eulerAngles.x = -0.18
            root.addChildNode(awning)
            let win = SCNNode(geometry: SCNBox(width: 0.9, height: 0.7, length: 0.06, chamferRadius: 0.02))
            win.geometry?.firstMaterial = Materials3D.satin(
                UIColor(red: 0.55, green: 0.72, blue: 0.88, alpha: 0.5),
                roughness: 0.2, metalness: 0.12
            )
            win.position = p + SCNVector3(0, 1.55, 1.92)
            root.addChildNode(win)
            // Soft shop door under awning
            let door = SCNNode(geometry: SCNBox(width: 0.85, height: 1.55, length: 0.07, chamferRadius: 0.02))
            door.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
            door.position = p + SCNVector3(-0.85, 0.8, 1.92)
            root.addChildNode(door)
        }
        let plazaCenter = WorldCoords3D.place(.townPlaza)
        let plazaMat = Materials3D.matte(RanchPalette.stone, roughness: 0.9, map: TextureFactory3D.dirt)
        plazaMat.multiply.contents = RanchPalette.stone
        plazaMat.diffuse.contentsTransform = SCNMatrix4MakeScale(Float(8), Float(8), 1)
        let plaza = SCNNode(geometry: SCNCylinder(radius: 7, height: 0.07))
        plaza.geometry?.firstMaterial = plazaMat
        plaza.position = plazaCenter + SCNVector3(0, 0.035, 0)
        root.addChildNode(plaza)
        // Soft cobble mottling — not a blank stone disk
        for i in 0..<24 {
            let a = Float(i) / 24 * (.pi * 2)
            let rad: Float = 1.5 + Float(i % 5) * 0.9
            let cobble = SCNNode(geometry: SCNSphere(radius: CGFloat(0.22 + Float(i % 3) * 0.06)))
            cobble.geometry?.firstMaterial = Materials3D.matte(RanchPalette.stone, roughness: 0.95)
            cobble.scale = SCNVector3(1.4, 0.18, 1.2)
            cobble.position = plazaCenter + SCNVector3(cos(a) * rad, 0.05, sin(a) * rad)
            root.addChildNode(cobble)
        }
        // Market crates / barrels at plaza edge (HT town life)
        let crateMat = Materials3D.wood(RanchPalette.woodLight)
        for i in 0..<6 {
            let a = Float(i) / 6 * (.pi * 2) + 0.25
            let crate = SCNNode(geometry: SCNBox(
                width: CGFloat(0.55 + Float(i % 2) * 0.15),
                height: CGFloat(0.4 + Float(i % 3) * 0.1),
                length: 0.5,
                chamferRadius: 0.03
            ))
            crate.geometry?.firstMaterial = crateMat
            crate.position = plazaCenter + SCNVector3(cos(a) * 5.4, 0.25, sin(a) * 5.4)
            crate.eulerAngles.y = a
            crate.castsShadow = true
            root.addChildNode(crate)
        }
    }

    private static func addLushVegetation(to root: SCNNode) {
        // Dense grove belts toward world-map-render canopy density (HT)
        var spots: [(SCNVector3, Float, Bool)] = [
            (WorldCoords3D.place(.forest) + SCNVector3(-3, 0, 2), 1.3, true),
            (WorldCoords3D.place(.forest) + SCNVector3(4, 0, -1), 1.5, true),
            (WorldCoords3D.place(.forest) + SCNVector3(1, 0, 5), 1.2, true),
            (WorldCoords3D.place(.forest) + SCNVector3(-1, 0, -4), 1.4, true),
            (WorldCoords3D.place(.forest) + SCNVector3(-6, 0, -2), 1.35, true),
            (WorldCoords3D.place(.forest) + SCNVector3(6, 0, 3), 1.25, true),
            (WorldCoords3D.place(.forest) + SCNVector3(2, 0, -6), 1.45, true),
            (WorldCoords3D.place(.forest) + SCNVector3(-4, 0, 6), 1.15, true),
            (WorldCoords3D.place(.forest) + SCNVector3(-8, 0, 4), 1.2, true),
            (WorldCoords3D.place(.forest) + SCNVector3(8, 0, -4), 1.3, true),
            (WorldCoords3D.place(.forest) + SCNVector3(0, 0, 0), 1.55, true),
            (WorldCoords3D.place(.orchard) + SCNVector3(-2, 0, 0), 1.0, false),
            (WorldCoords3D.place(.orchard) + SCNVector3(2, 0, 1.5), 1.05, false),
            (WorldCoords3D.place(.orchard) + SCNVector3(0, 0, -2), 0.95, false),
            (WorldCoords3D.place(.orchard) + SCNVector3(3.5, 0, -1), 0.9, false),
            (WorldCoords3D.place(.orchard) + SCNVector3(-3.2, 0, 1.2), 1.0, false),
            (WorldCoords3D.place(.orchard) + SCNVector3(1.2, 0, 3.0), 0.98, false),
            (WorldCoords3D.place(.house) + SCNVector3(-5, 0, 4), 1.15, false),
            (WorldCoords3D.place(.house) + SCNVector3(-7, 0, 1), 1.05, false),
            (WorldCoords3D.place(.house) + SCNVector3(-3.5, 0, 6.5), 1.1, false),
            (WorldCoords3D.place(.pasture) + SCNVector3(12, 0, 5), 1.2, true),
            (WorldCoords3D.place(.pasture) + SCNVector3(-11, 0, 3), 1.1, false),
            (WorldCoords3D.place(.pasture) + SCNVector3(14, 0, -2), 1.15, true),
            (WorldCoords3D.place(.pasture) + SCNVector3(-13, 0, -4), 1.05, true),
            (WorldCoords3D.place(.pasture) + SCNVector3(10, 0, 9), 1.0, false),
            (WorldCoords3D.place(.pasture) + SCNVector3(-8, 0, 8), 1.08, true),
            (WorldCoords3D.place(.wildMeadow) + SCNVector3(-4, 0, 2), 1.25, true),
            (WorldCoords3D.place(.wildMeadow) + SCNVector3(3, 0, -3), 1.2, true),
            (WorldCoords3D.place(.wildMeadow) + SCNVector3(-1, 0, 5), 1.1, false),
            (WorldCoords3D.place(.wildMeadow) + SCNVector3(5, 0, 2), 1.15, true),
            (WorldCoords3D.place(.barn) + SCNVector3(8, 0, -6), 1.0, false),
            (WorldCoords3D.place(.barn) + SCNVector3(-7, 0, -5), 1.1, true),
            (WorldCoords3D.place(.barn) + SCNVector3(5, 0, -9), 0.95, false),
            (WorldCoords3D.place(.beach) + SCNVector3(-6, 0, 2), 0.9, false),
        ]
        // Double ring around pasture for continuous canopy mass (HT / map-art)
        let pasture = WorldCoords3D.place(.pasture)
        for i in 0..<18 {
            let a = Float(i) / 18 * (.pi * 2)
            let rad: Float = 15.0 + Float(i % 3) * 1.4
            spots.append((
                pasture + SCNVector3(cos(a) * rad, 0, sin(a) * rad),
                0.95 + Float(i % 4) * 0.12,
                i % 2 == 0
            ))
        }
        for i in 0..<10 {
            let a = Float(i) / 10 * (.pi * 2) + 0.31
            let rad: Float = 19.5 + Float(i % 2) * 1.1
            spots.append((
                pasture + SCNVector3(cos(a) * rad, 0, sin(a) * rad),
                1.05 + Float(i % 3) * 0.1,
                i % 3 != 1
            ))
        }
        for (p, scale, pine) in spots {
            addTree(to: root, at: p, scale: scale, pine: pine)
        }
        // Meadow clumps as shrubs
        for i in 0..<36 {
            let base = WorldCoords3D.place(i % 2 == 0 ? .pasture : .lawn)
            let pos = base + SCNVector3(Float((i * 37) % 28) - 14, 0, Float((i * 19) % 24) - 12)
            addShrub(to: root, at: pos, scale: 0.75 + Float(i % 4) * 0.12)
        }
        // Beach — soft irregular sand lobes + water (HARD BAN: hard cuboid shoreline)
        let beach = WorldCoords3D.place(.beach)
        let sandMat = Materials3D.matte(RanchPalette.sand, roughness: 0.95)
        for i in 0..<14 {
            let a = Float(i) / 14 * (.pi * 2)
            let rad: Float = 2.2 + Float(i % 4) * 0.55
            let lobe = SCNNode(geometry: SCNSphere(radius: CGFloat(1.4 + Float(i % 3) * 0.25)))
            lobe.geometry?.firstMaterial = sandMat
            lobe.scale = SCNVector3(1.6, 0.12, 1.35)
            lobe.position = beach + SCNVector3(cos(a) * rad * 1.8, -0.05, sin(a) * rad * 0.9)
            root.addChildNode(lobe)
        }
        let waterDisk = SCNNode(geometry: SCNCylinder(radius: 5.5, height: 0.05))
        waterDisk.geometry?.firstMaterial = Materials3D.water()
        waterDisk.position = beach + SCNVector3(0, 0.03, 4.2)
        root.addChildNode(waterDisk)
        // Soft forest-floor rocks near grove (HT undergrowth)
        let forest = WorldCoords3D.place(.forest)
        for i in 0..<10 {
            let rock = SCNNode(geometry: SCNSphere(radius: CGFloat(0.18 + Float(i % 4) * 0.08)))
            rock.geometry?.firstMaterial = Materials3D.matte(RanchPalette.stone, roughness: 0.94)
            let a = Float(i) * 0.85
            rock.position = forest + SCNVector3(cos(a) * (3.5 + Float(i % 3)), 0.1, sin(a) * (2.8 + Float(i % 4) * 0.4))
            rock.scale = SCNVector3(1.3, 0.55, 1.1)
            rock.castsShadow = true
            root.addChildNode(rock)
        }
    }

    // MARK: - Authored vegetation (Models/) — HARD BAN runtime capsule/plane egg trees

    private static let treePrototype: SCNNode? = BundledModel3D.node(named: "tree")
    private static let clumpPrototype: SCNNode? = BundledModel3D.node(named: "meadow_clump")

    /// Place Models/tree + photo canopy lobes (thicken low-poly kit toward HT / world-map-render).
    private static func addTree(to root: SCNNode, at p: SCNVector3, scale: Float, pine: Bool) {
        if let proto = treePrototype {
            let tree = proto.clone()
            tree.name = "ranchTree"
            let (bmin, bmax) = tree.boundingBox
            let h = max(Float(0.01), bmax.y - bmin.y)
            let target: Float = pine ? 5.8 : 5.0
            let s = (target / h) * scale
            let yScale: Float = pine ? 1.25 : 1.1
            tree.scale = SCNVector3(s, s * yScale, s)
            tree.eulerAngles.y = Float.random(in: 0...(2 * Float.pi))
            tree.position = SCNVector3(p.x, -bmin.y * s * yScale, p.z)
            skinTreeMaterials(tree, pine: pine)
            tree.castsShadow = true
            tree.enumerateChildNodes { n, _ in n.castsShadow = true }
            root.addChildNode(tree)
            // Volumetric photo canopy lobes on top of authored mesh (fills sparse kit silhouette)
            addCanopyLobes(to: root, at: p, scale: scale, pine: pine, crownY: target * 0.58)
            // Extra leaf-mesh clones slightly offset for density (same Models/tree foliage)
            for k in 0..<5 {
                let lobe = proto.clone()
                skinTreeMaterials(lobe, pine: pine)
                let (lmin, lmax) = lobe.boundingBox
                let lh = max(Float(0.01), lmax.y - lmin.y)
                let ls = (target * (0.42 + Float(k) * 0.07) / lh) * scale
                let ly: Float = pine ? 1.12 : 0.88
                lobe.scale = SCNVector3(ls * 1.22, ls * ly, ls * 1.22)
                lobe.eulerAngles.y = Float(k) * 1.35 + Float.random(in: Float(-0.2)...Float(0.2))
                let a = Float(k) * 1.85
                let r = (0.28 + Float(k) * 0.08) * scale
                lobe.position = SCNVector3(
                    p.x + cos(a) * r,
                    target * (0.32 + Float(k) * 0.07) * scale - lmin.y * ls * 0.28,
                    p.z + sin(a) * r
                )
                lobe.castsShadow = true
                root.addChildNode(lobe)
            }
            for i in 0..<6 {
                addMeadowClump(
                    to: root,
                    at: p + SCNVector3(
                        cos(Float(i) * 1.45) * (0.55 + Float(i) * 0.2) * scale,
                        0,
                        sin(Float(i) * 1.45) * (0.55 + Float(i) * 0.2) * scale
                    ),
                    scale: 0.48 + Float(i) * 0.09
                )
            }
            return
        }
        // Last-resort fallback only if Models/tree missing from bundle
        let trunk = SCNNode(geometry: SCNCylinder(radius: CGFloat(0.14 * scale), height: CGFloat(2.6 * scale)))
        trunk.geometry?.firstMaterial = Materials3D.wood(RanchPalette.bark)
        trunk.position = p + SCNVector3(0, 1.3 * scale, 0)
        trunk.castsShadow = true
        root.addChildNode(trunk)
        let canopy = SCNNode(geometry: SCNSphere(radius: CGFloat(1.1 * scale)))
        canopy.geometry?.firstMaterial = Materials3D.foliage(pine ? RanchPalette.sageDeep : RanchPalette.meadow)
        canopy.position = p + SCNVector3(0, 2.8 * scale, 0)
        canopy.scale = SCNVector3(Float(1.1), pine ? Float(1.4) : Float(0.9), Float(1.1))
        canopy.castsShadow = true
        root.addChildNode(canopy)
    }

    private static func skinTreeMaterials(_ tree: SCNNode, pine: Bool) {
        let leafTint = pine ? RanchPalette.sageDeep : RanchPalette.meadow
        let bark = Materials3D.wood(RanchPalette.bark)
        let leaves = Materials3D.foliage(leafTint)
        tree.enumerateChildNodes { node, _ in
            guard let geo = node.geometry else { return }
            let name = ((geo.firstMaterial?.name ?? node.name) ?? "").lowercased()
            let useBark = name.contains("tree") || name.contains("bark") || name.contains("trunk") || name.contains("wood")
            for i in 0..<geo.materials.count {
                geo.materials[i] = useBark && !name.contains("leaf") ? bark : leaves
            }
            if geo.materials.isEmpty {
                geo.firstMaterial = name.contains("leaf") ? leaves : bark
            }
        }
        if let geo = tree.geometry {
            geo.firstMaterial = leaves
        }
    }

    /// Soft photo-textured canopy lobes + tapered needles — volume toward HT / world-map-render.
    private static func addCanopyLobes(to root: SCNNode, at p: SCNVector3, scale: Float, pine: Bool, crownY: Float) {
        let tints = pine
            ? [RanchPalette.sageDeep, RanchPalette.sage, UIColor(red: 0.22, green: 0.38, blue: 0.20, alpha: 1)]
            : [RanchPalette.meadow, RanchPalette.sage, RanchPalette.sageDeep]
        let count = pine ? 14 : 12
        for i in 0..<count {
            let u = Float(i) / Float(max(1, count - 1))
            let mat = Materials3D.foliage(tints[i % tints.count])
            let radMul: Float = pine ? (1.55 - u * 0.95) : (1.38 - u * 0.58)
            let rad = CGFloat(radMul * scale)
            let lobe = SCNNode(geometry: SCNSphere(radius: rad))
            lobe.geometry?.firstMaterial = mat
            lobe.name = "canopyLobe"
            let a = Float(i) * 2.399963
            let spreadMul: Float = pine ? 0.38 : 0.55
            let spread = spreadMul * scale * (1 - u * 0.45)
            let yMul: Float = 0.42 + u * 0.62
            lobe.position = SCNVector3(
                p.x + cos(a) * spread,
                crownY * scale * yMul,
                p.z + sin(a) * spread
            )
            let sx: Float = pine ? 1.15 : 1.38
            let sy: Float = pine ? (1.48 - u * 0.48) : 0.68
            let sz: Float = pine ? 1.15 : 1.32
            lobe.scale = SCNVector3(sx, sy, sz)
            lobe.castsShadow = true
            root.addChildNode(lobe)
        }
        // Edge needle/leaf blades for fir silhouette (photo foliage, tapered not flat cards)
        let ribbonCount = pine ? 36 : 24
        for i in 0..<ribbonCount {
            let u = Float(i) / Float(max(1, ribbonCount - 1))
            let a = Float(i) * 0.78 + u
            let rad: Float = (pine ? (1.35 - u * 1.0) : (1.1 - u * 0.55)) * scale
            let mat = Materials3D.foliage(tints[i % tints.count])
            mat.isDoubleSided = true
            let w = CGFloat((0.28 + Float(i % 3) * 0.07) * scale)
            let h = CGFloat((0.62 + Float(i % 4) * 0.12) * scale)
            let card = (i % 2 == 0)
                ? GeometryKit3D.taperedBlade(width: w, height: h, material: mat, curve: pine ? 0.08 : 0.16)
                : GeometryKit3D.ribbonCard(width: w, height: h, material: mat)
            card.name = "canopyRibbon"
            card.position = SCNVector3(
                p.x + cos(a) * rad * 0.78,
                crownY * scale * (0.36 + u * 0.74),
                p.z + sin(a) * rad * 0.78
            )
            card.eulerAngles = SCNVector3(Float(0.28), a, pine ? Float(0.12) : Float(0.38))
            card.castsShadow = false
            root.addChildNode(card)
        }
    }

    private static func addMeadowClump(to root: SCNNode, at p: SCNVector3, scale: Float) {
        guard let proto = clumpPrototype else { return }
        let clump = proto.clone()
        clump.name = "meadowClump"
        let (bmin, bmax) = clump.boundingBox
        let h = max(Float(0.01), bmax.y - bmin.y)
        let s = (0.55 / h) * scale
        clump.scale = SCNVector3(s, s, s)
        clump.eulerAngles.y = Float.random(in: 0...(2 * Float.pi))
        clump.position = SCNVector3(p.x, -bmin.y * s, p.z)
        clump.enumerateChildNodes { n, _ in
            if let geo = n.geometry {
                geo.firstMaterial = Materials3D.foliage(
                    [RanchPalette.meadow, RanchPalette.sage, RanchPalette.sageDeep].randomElement()!
                )
            }
            n.castsShadow = false
        }
        root.addChildNode(clump)
    }

    private static func addHubMarkers(to root: SCNNode) {
        // Soft moss rings — HT waypoint hint, not neon discs
        for place in WorldPlace.allCases {
            let disc = SCNNode(geometry: SCNCylinder(radius: 0.38, height: 0.028))
            let mat = Materials3D.foliage(RanchPalette.sage)
            mat.transparency = 0.35
            mat.writesToDepthBuffer = false
            disc.geometry?.firstMaterial = mat
            disc.position = WorldCoords3D.place(place) + SCNVector3(0, 0.03, 0)
            disc.name = "hub-\(place.rawValue)"
            root.addChildNode(disc)
        }
    }
}

private extension SCNVector3 {
    static func + (lhs: SCNVector3, rhs: SCNVector3) -> SCNVector3 {
        SCNVector3(lhs.x + rhs.x, lhs.y + rhs.y, lhs.z + rhs.z)
    }
}

