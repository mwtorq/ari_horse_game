import SceneKit
import UIKit

/// Horse Tales Emerald Valley Ranch look pass — materials, lighting, camera.
/// Applied after RanchSCNWorld.build so densify can own world geometry without fighting this track.
enum HorseTalesLook3D {

    /// Soft warm key + cool fill — matches HT box-art midday (no harsh black shadows).
    static func retuneLighting(in scene: SCNScene) {
        scene.lightingEnvironment.contents = TextureFactory3D.sky
        scene.lightingEnvironment.intensity = 0.32
        scene.fogStartDistance = 85
        scene.fogEndDistance = 210
        scene.fogColor = RanchPalette.htHaze
        scene.background.contents = TextureFactory3D.sky

        if let sun = scene.rootNode.childNode(withName: "sunKey", recursively: true) {
            sun.light?.color = RanchPalette.htSunKey
            sun.light?.intensity = 780
            sun.light?.shadowColor = RanchPalette.htCoolShadow
            sun.light?.shadowRadius = 28
            sun.light?.shadowSampleCount = 32
            sun.light?.shadowMapSize = CGSize(width: 4096, height: 4096)
            sun.light?.orthographicScale = 78
            sun.eulerAngles = SCNVector3(-0.72, 0.58, 0.04)
        } else {
            let sun = SCNNode()
            sun.name = "sunKey"
            sun.light = SCNLight()
            sun.light?.type = .directional
            sun.light?.color = RanchPalette.htSunKey
            sun.light?.intensity = 780
            sun.light?.castsShadow = true
            sun.light?.shadowMode = .deferred
            sun.light?.shadowSampleCount = 32
            sun.light?.shadowMapSize = CGSize(width: 4096, height: 4096)
            sun.light?.shadowColor = RanchPalette.htCoolShadow
            sun.light?.shadowRadius = 28
            sun.light?.orthographicScale = 78
            sun.eulerAngles = SCNVector3(-0.72, 0.58, 0.04)
            scene.rootNode.addChildNode(sun)
        }

        ensureNamedLight(
            in: scene,
            name: "htAmbientFill",
            type: .ambient,
            color: RanchPalette.htSkyFill,
            intensity: 560
        )
        ensureNamedLight(
            in: scene,
            name: "htSkyRim",
            type: .directional,
            color: RanchPalette.htRim,
            intensity: 340,
            euler: SCNVector3(0.22, -2.4, 0)
        )
        ensureNamedLight(
            in: scene,
            name: "htMeadowBounce",
            type: .directional,
            color: RanchPalette.htMeadowBounce,
            intensity: 420,
            euler: SCNVector3(0.55, -0.28, 0)
        )
        if scene.rootNode.childNode(withName: "htWarmBounce", recursively: true) == nil {
            let bounce = SCNNode()
            bounce.name = "htWarmBounce"
            bounce.light = SCNLight()
            bounce.light?.type = .omni
            bounce.light?.color = RanchPalette.htWarmBounce
            bounce.light?.intensity = 520
            bounce.light?.attenuationStartDistance = 6
            bounce.light?.attenuationEndDistance = 110
            bounce.position = SCNVector3(6, 18, 12)
            scene.rootNode.addChildNode(bounce)
        }
    }

    /// Soft cinematic ranch cam — painterly bloom, gentle saturation (not plastic HDR).
    static func tuneCamera(_ cameraNode: SCNNode) {
        guard let cam = cameraNode.camera else { return }
        cam.fieldOfView = 48
        cam.zFar = 240
        cam.zNear = 0.06
        cam.wantsHDR = true
        cam.wantsExposureAdaptation = true
        cam.exposureOffset = 0.12
        cam.minimumExposure = -1.2
        cam.maximumExposure = 2.0
        cam.bloomIntensity = 0.22
        cam.bloomThreshold = 0.78
        cam.bloomBlurRadius = 10
        cam.contrast = 1.02
        cam.saturation = 1.16
        cam.colorFringeIntensity = 0.015
        cam.vignettingIntensity = 0.10
        cam.vignettingPower = 0.65
        cam.motionBlurIntensity = 0
    }

    /// Walk horse/rider trees: matte coat sheen, no plastic metal, soft fabric.
    static func polishCharacterMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let geo = node.geometry else { return }
            let name = (node.name ?? "").lowercased()
            for mat in geo.materials {
                // Keep photo albedo; kill toy specular
                mat.lightingModel = .physicallyBased
                if mat.metalness.contents == nil {
                    mat.metalness.contents = NSNumber(value: 0.0)
                } else if let n = mat.metalness.contents as? NSNumber, n.doubleValue > 0.15 {
                    mat.metalness.contents = NSNumber(value: 0.04)
                }
                let rough: Double
                if name.contains("eye") {
                    rough = 0.22
                } else if name.contains("mane") || name.contains("hair") || name.contains("tail") || name.contains("crest") {
                    rough = 0.82
                } else if name.contains("hoof") || name.contains("boot") {
                    rough = 0.55
                } else if name.contains("leather") || name.contains("saddle") || name.contains("bridle") {
                    rough = 0.72
                } else {
                    rough = 0.88
                }
                if mat.roughness.contents == nil {
                    mat.roughness.contents = NSNumber(value: rough)
                } else if let n = mat.roughness.contents as? NSNumber, n.doubleValue < 0.55, !name.contains("eye") {
                    mat.roughness.contents = NSNumber(value: max(0.72, rough))
                }
                mat.fresnelExponent = name.contains("eye") ? 1.1 : 0.45
                // Soft cool multiply for coat read under HT sun (never pink)
                if name.contains("coat") || name.contains("morgan") || name.contains("body") {
                    if mat.multiply.contents == nil {
                        mat.multiply.contents = UIColor(red: 0.96, green: 0.97, blue: 0.94, alpha: 1)
                    }
                }
            }
        }
    }

    /// Emerald meadow multiply + dry matte turf — ban pond-green wet gloss.
    static func polishEnvironmentMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let geo = node.geometry else { return }
            let name = (node.name ?? "").lowercased()
            for mat in geo.materials {
                if name.contains("lawn") || name.contains("ground") || name.contains("meadow") || name.contains("turf") || name.contains("hill") {
                    mat.lightingModel = .lambert
                    mat.metalness.contents = NSNumber(value: 0.0)
                    mat.roughness.contents = NSNumber(value: 0.98)
                    if mat.multiply.contents == nil {
                        mat.multiply.contents = RanchPalette.htGrassMultiply
                    }
                }
                if name.contains("foliage") || name.contains("canopy") || name.contains("leaf") || name.contains("bush") || name.contains("tree") {
                    mat.lightingModel = .lambert
                    mat.metalness.contents = NSNumber(value: 0.0)
                    mat.roughness.contents = NSNumber(value: 0.94)
                    if mat.multiply.contents == nil {
                        mat.multiply.contents = RanchPalette.htFoliageMultiply
                    }
                }
                if name.contains("water") || name.contains("pond") {
                    // Contained water only — bright HT stream blue, not green ground
                    mat.diffuse.contents = RanchPalette.water
                    mat.roughness.contents = NSNumber(value: 0.18)
                    mat.metalness.contents = NSNumber(value: 0.35)
                    mat.transparency = 0.72
                }
                if name.contains("wood") || name.contains("fence") || name.contains("rail") || name.contains("post") {
                    mat.roughness.contents = NSNumber(value: 0.78)
                    mat.metalness.contents = NSNumber(value: 0.02)
                }
                if name.contains("barn") || name.contains("siding") {
                    mat.roughness.contents = NSNumber(value: 0.74)
                }
            }
        }
        // Floor / unnamed ground plane
        if let floor = root.childNodes.first(where: { $0.geometry is SCNFloor }) {
            let m = Materials3D.grass()
            m.diffuse.contentsTransform = SCNMatrix4MakeScale(56, 56, 1)
            m.multiply.contents = RanchPalette.htGrassMultiply
            floor.geometry?.firstMaterial = m
            if let f = floor.geometry as? SCNFloor { f.reflectivity = 0.008 }
        }
    }

    /// Soft contact AO disk under characters — cool HT shadow, not green blob.
    static func ensureContactAO(under character: SCNNode, width: CGFloat = 1.9, length: CGFloat = 2.8) {
        if character.childNode(withName: "htContactAO", recursively: false) != nil { return }
        let aoImg = TextureFactory3D.htSoftContactAO
        let plane = SCNNode(geometry: SCNPlane(width: width, height: length))
        let mat = SCNMaterial()
        mat.lightingModel = .constant
        mat.diffuse.contents = aoImg
        mat.transparent.contents = aoImg
        mat.transparencyMode = .aOne
        mat.writesToDepthBuffer = false
        plane.geometry?.firstMaterial = mat
        plane.eulerAngles.x = -.pi / 2
        plane.position = SCNVector3(0, 0.012, 0.04)
        plane.name = "htContactAO"
        plane.renderingOrder = -2
        character.addChildNode(plane)
    }

    static func applyFullLook(
        scene: SCNScene,
        ranchRoot: SCNNode,
        camera: SCNNode,
        horse: SCNNode,
        rider: SCNNode?,
        wilds: [SCNNode] = []
    ) {
        retuneLighting(in: scene)
        tuneCamera(camera)
        polishEnvironmentMaterials(on: ranchRoot)
        polishFenceAndWood(on: ranchRoot)
        polishBarnAndRoof(on: ranchRoot)
        polishTreesAndBark(on: ranchRoot)
        polishWaterBodies(on: ranchRoot)
        scatterMeadowAccents(on: ranchRoot)
        scatterTrailAccents(on: ranchRoot)
        scatterTownPlanters(on: ranchRoot)
        tintDistantHills(on: ranchRoot)
        scatterSoftClouds(on: ranchRoot)
        HorseTalesEnvAccents3D.applyAll(on: ranchRoot)
        HorseTalesShopLook3D.applyAll(on: ranchRoot)
        HorseTalesArenaLook3D.applyAll(on: ranchRoot)
        HorseTalesNatureLook3D.applyAll(on: ranchRoot)
        HorseTalesAtmosphereLook3D.applyAll(on: ranchRoot)
        HorseTalesFenceLook3D.applyAll(on: ranchRoot)
        HorseTalesWaterLook3D.applyAll(on: ranchRoot)
        HorseTalesBuildingLook3D.applyAll(on: ranchRoot)
        HorseTalesPropLook3D.applyAll(on: ranchRoot)
        HorseTalesTrailLook3D.applyAll(on: ranchRoot)
        HorseTalesGardenLook3D.applyAll(on: ranchRoot)
        HorseTalesStableLook3D.applyAll(on: ranchRoot)
        HorseTalesBeachLook3D.applyAll(on: ranchRoot)
        HorseTalesForestLook3D.applyAll(on: ranchRoot)
        HorseTalesOrchardLook3D.applyAll(on: ranchRoot)
        HorseTalesMeadowLook3D.applyAll(on: ranchRoot)
        HorseTalesTownLook3D.applyAll(on: ranchRoot)
        HorseTalesWellLook3D.applyAll(on: ranchRoot)
        HorseTalesRaceLook3D.applyAll(on: ranchRoot)
        HorseTalesDressageLook3D.applyAll(on: ranchRoot)
        HorseTalesJumpLook3D.applyAll(on: ranchRoot)
        HorseTalesBarrelLook3D.applyAll(on: ranchRoot)
        HorseTalesWashLook3D.applyAll(on: ranchRoot)
        HorseTalesTackRoomLook3D.applyAll(on: ranchRoot)
        HorseTalesNightLook3D.applyAll(on: ranchRoot)
        HorseTalesBreedingLook3D.applyAll(on: ranchRoot)
        HorseTalesFarrierLook3D.applyAll(on: ranchRoot)
        HorseTalesPastureLook3D.applyAll(on: ranchRoot)
        HorseTalesPorchLook3D.applyAll(on: ranchRoot)
        HorseTalesHayLoftLook3D.applyAll(on: ranchRoot)
        HorseTalesLawnLook3D.applyAll(on: ranchRoot)
        HorseTalesFeedRoomLook3D.applyAll(on: ranchRoot)
        HorseTalesGroomingLook3D.applyAll(on: ranchRoot)
        HorseTalesCrossCountryLook3D.applyAll(on: ranchRoot)
        HorseTalesBridgeLook3D.applyAll(on: ranchRoot)
        HorseTalesGreenhouseLook3D.applyAll(on: ranchRoot)
        HorseTalesPondLook3D.applyAll(on: ranchRoot)
        HorseTalesMarketLook3D.applyAll(on: ranchRoot)
        HorseTalesCampLook3D.applyAll(on: ranchRoot)
        HorseTalesCarriageLook3D.applyAll(on: ranchRoot)
        HorseTalesKennelLook3D.applyAll(on: ranchRoot)
        HorseTalesSmithyLook3D.applyAll(on: ranchRoot)
        HorseTalesGazeboLook3D.applyAll(on: ranchRoot)
        HorseTalesSiloLook3D.applyAll(on: ranchRoot)
        HorseTalesWindmillLook3D.applyAll(on: ranchRoot)
        HorseTalesChapelLook3D.applyAll(on: ranchRoot)
        HorseTalesIceHouseLook3D.applyAll(on: ranchRoot)
        HorseTalesCoachHouseLook3D.applyAll(on: ranchRoot)
        HorseTalesBoathouseLook3D.applyAll(on: ranchRoot)
        HorseTalesApiaryLook3D.applyAll(on: ranchRoot)
        HorseTalesVineyardLook3D.applyAll(on: ranchRoot)
        HorseTalesDairyLook3D.applyAll(on: ranchRoot)
        HorseTalesSmokehouseLook3D.applyAll(on: ranchRoot)
        HorseTalesLumberYardLook3D.applyAll(on: ranchRoot)
        HorseTalesPotteryLook3D.applyAll(on: ranchRoot)
        HorseTalesCorncribLook3D.applyAll(on: ranchRoot)
        HorseTalesRootCellarLook3D.applyAll(on: ranchRoot)
        HorseTalesBlacksmithExpandLook3D.applyAll(on: ranchRoot)
        HorseTalesMillLook3D.applyAll(on: ranchRoot)
        HorseTalesCiderPressLook3D.applyAll(on: ranchRoot)
        HorseTalesChickenCoopLook3D.applyAll(on: ranchRoot)
        HorseTalesSheepFoldLook3D.applyAll(on: ranchRoot)
        HorseTalesGranaryLook3D.applyAll(on: ranchRoot)
        HorseTalesPumpHouseLook3D.applyAll(on: ranchRoot)
        HorseTalesToolShedLook3D.applyAll(on: ranchRoot)
        HorseTalesWagonShopLook3D.applyAll(on: ranchRoot)
        HorseTalesIceCreamStandLook3D.applyAll(on: ranchRoot)
        HorseTalesFlowerShopLook3D.applyAll(on: ranchRoot)
        HorseTalesMailboxLook3D.applyAll(on: ranchRoot)
        HorseTalesSchoolHouseLook3D.applyAll(on: ranchRoot)
        HorseTalesFirewoodLook3D.applyAll(on: ranchRoot)
        HorseTalesClotheslineLook3D.applyAll(on: ranchRoot)
        HorseTalesPicnicLook3D.applyAll(on: ranchRoot)
        HorseTalesBirdBathLook3D.applyAll(on: ranchRoot)
        HorseTalesSundialLook3D.applyAll(on: ranchRoot)
        HorseTalesHerbGardenLook3D.applyAll(on: ranchRoot)
        HorseTalesScarecrowLook3D.applyAll(on: ranchRoot)
        HorseTalesCompostLook3D.applyAll(on: ranchRoot)
        HorseTalesBeehiveExpandLook3D.applyAll(on: ranchRoot)
        HorseTalesRainBarrelLook3D.applyAll(on: ranchRoot)
        HorseTalesTrellisLook3D.applyAll(on: ranchRoot)
        HorseTalesPottingShedLook3D.applyAll(on: ranchRoot)
        HorseTalesStoneWallLook3D.applyAll(on: ranchRoot)
        HorseTalesGateArchLook3D.applyAll(on: ranchRoot)
        HorseTalesWeathervaneLook3D.applyAll(on: ranchRoot)
        HorseTalesWaterTowerLook3D.applyAll(on: ranchRoot)
        HorseTalesFlagPoleLook3D.applyAll(on: ranchRoot)
        HorseTalesWheelbarrowLook3D.applyAll(on: ranchRoot)
        HorseTalesVegetablePatchLook3D.applyAll(on: ranchRoot)
        HorseTalesBerryPatchLook3D.applyAll(on: ranchRoot)
        HorseTalesPumpkinPatchLook3D.applyAll(on: ranchRoot)
        HorseTalesFarmStandLook3D.applyAll(on: ranchRoot)
        HorseTalesMountingBlockLook3D.applyAll(on: ranchRoot)
        HorseTalesTackTrunkLook3D.applyAll(on: ranchRoot)
        HorseTalesFeedBinLook3D.applyAll(on: ranchRoot)
        HorseTalesSaltBlockLook3D.applyAll(on: ranchRoot)
        HorseTalesHitchRailLook3D.applyAll(on: ranchRoot)
        HorseTalesWaterTroughExpandLook3D.applyAll(on: ranchRoot)
        HorseTalesHayNetLook3D.applyAll(on: ranchRoot)
        HorseTalesBlanketRackLook3D.applyAll(on: ranchRoot)
        HorseTalesGroomingBoxLook3D.applyAll(on: ranchRoot)
        HorseTalesBootJackLook3D.applyAll(on: ranchRoot)
        HorseTalesHelmetPegLook3D.applyAll(on: ranchRoot)
        HorseTalesLeadHookLook3D.applyAll(on: ranchRoot)
        HorseTalesStallNamePlateLook3D.applyAll(on: ranchRoot)
        HorseTalesGrainScoopLook3D.applyAll(on: ranchRoot)
        HorseTalesPitchforkLook3D.applyAll(on: ranchRoot)
        HorseTalesWheelbarrowExpandLook3D.applyAll(on: ranchRoot)
        HorseTalesStallDoorLook3D.applyAll(on: ranchRoot)
        HorseTalesCrossTiesLook3D.applyAll(on: ranchRoot)
        HorseTalesWashBucketLook3D.applyAll(on: ranchRoot)
        HorseTalesSweatScraperLook3D.applyAll(on: ranchRoot)
        HorseTalesArenaGateLook3D.applyAll(on: ranchRoot)
        HorseTalesJumpStandardLook3D.applyAll(on: ranchRoot)
        HorseTalesBarrelPadLook3D.applyAll(on: ranchRoot)
        HorseTalesDressageLetterLook3D.applyAll(on: ranchRoot)
        HorseTalesRaceStartingGateLook3D.applyAll(on: ranchRoot)
        HorseTalesFinishPostLook3D.applyAll(on: ranchRoot)
        HorseTalesPaddockShelterLook3D.applyAll(on: ranchRoot)
        HorseTalesRoundPenLook3D.applyAll(on: ranchRoot)
        HorseTalesTrailMarkerLook3D.applyAll(on: ranchRoot)
        HorseTalesBridgeRailLook3D.applyAll(on: ranchRoot)
        HorseTalesPicnicOverlookLook3D.applyAll(on: ranchRoot)
        HorseTalesMeadowBenchLook3D.applyAll(on: ranchRoot)
        HorseTalesOrchardLadderLook3D.applyAll(on: ranchRoot)
        HorseTalesBeeSkepLook3D.applyAll(on: ranchRoot)
        HorseTalesGardenHoseLook3D.applyAll(on: ranchRoot)
        HorseTalesPottingBenchLook3D.applyAll(on: ranchRoot)
        HorseTalesForestLanternLook3D.applyAll(on: ranchRoot)
        HorseTalesCreekSteppingLook3D.applyAll(on: ranchRoot)
        HorseTalesScarecrowExpandLook3D.applyAll(on: ranchRoot)
        HorseTalesMilkCanLook3D.applyAll(on: ranchRoot)
        HorseTalesButterChurnLook3D.applyAll(on: ranchRoot)
        HorseTalesWellBucketLook3D.applyAll(on: ranchRoot)
        HorseTalesClotheslineExpandLook3D.applyAll(on: ranchRoot)
        HorseTalesFirewoodStackLook3D.applyAll(on: ranchRoot)
        HorseTalesWoodpileLook3D.applyAll(on: ranchRoot)
        HorseTalesCompostBinLook3D.applyAll(on: ranchRoot)
        HorseTalesChickenCoopExpandLook3D.applyAll(on: ranchRoot)
        HorseTalesRainBarrelExpandLook3D.applyAll(on: ranchRoot)
        HorseTalesSmokehouseExpandLook3D.applyAll(on: ranchRoot)
        HorseTalesGrainSackLook3D.applyAll(on: ranchRoot)
        HorseTalesHerbDryingLook3D.applyAll(on: ranchRoot)
        HorseTalesBeeHiveExpandLook3D.applyAll(on: ranchRoot)
        HorseTalesRootCellarExpandLook3D.applyAll(on: ranchRoot)
        HorseTalesMapBoardLook3D.applyAll(on: ranchRoot)
        HorseTalesSignPostLook3D.applyAll(on: ranchRoot)
        HorseTalesWagonWheelLook3D.applyAll(on: ranchRoot)
        HorseTalesHorseShoeLook3D.applyAll(on: ranchRoot)
        HorseTalesPostboxLook3D.applyAll(on: ranchRoot)
        HorseTalesLanternPostLook3D.applyAll(on: ranchRoot)
        HorseTalesFenceGateExpandLook3D.applyAll(on: ranchRoot)
        HorseTalesBirdHouseLook3D.applyAll(on: ranchRoot)
        HorseTalesWindChimeLook3D.applyAll(on: ranchRoot)
        HorseTalesBirdFeederLook3D.applyAll(on: ranchRoot)
        HorseTalesSundialExpandLook3D.applyAll(on: ranchRoot)
        HorseTalesPicnicBasketLook3D.applyAll(on: ranchRoot)
        HorseTalesHammockLook3D.applyAll(on: ranchRoot)
        HorseTalesSwingSetLook3D.applyAll(on: ranchRoot)
        HorseTalesSteppingStonesLook3D.applyAll(on: ranchRoot)
        HorseTalesCampfireRingLook3D.applyAll(on: ranchRoot)
        HorseTalesCanvasTentLook3D.applyAll(on: ranchRoot)
        HorseTalesFishingRodLook3D.applyAll(on: ranchRoot)
        HorseTalesBoatDockExpandLook3D.applyAll(on: ranchRoot)
        HorseTalesArborArchLook3D.applyAll(on: ranchRoot)
        HorseTalesMarketAwningLook3D.applyAll(on: ranchRoot)
        HorseTalesCattailReedLook3D.applyAll(on: ranchRoot)
        HorseTalesPlayhouseExpandLook3D.applyAll(on: ranchRoot)
        HorseTalesSeesawLook3D.applyAll(on: ranchRoot)
        HorseTalesGardenPlanterLook3D.applyAll(on: ranchRoot)
        HorseTalesBannerBuntingLook3D.applyAll(on: ranchRoot)
        HorseTalesPergolaExpandLook3D.applyAll(on: ranchRoot)
        HorseTalesOwlNestLook3D.applyAll(on: ranchRoot)
        HorseTalesTreeHouseExpandLook3D.applyAll(on: ranchRoot)
        HorseTalesMaypoleLook3D.applyAll(on: ranchRoot)
        HorseTalesSandboxLook3D.applyAll(on: ranchRoot)
        HorseTalesCarouselLook3D.applyAll(on: ranchRoot)
        HorseTalesRaftDockLook3D.applyAll(on: ranchRoot)
        HorseTalesFlowerBoxExpandLook3D.applyAll(on: ranchRoot)
        HorseTalesWaterwheelLook3D.applyAll(on: ranchRoot)
        HorseTalesPaddleBoardLook3D.applyAll(on: ranchRoot)
        HorseTalesCanoeRackLook3D.applyAll(on: ranchRoot)
        HorseTalesStoneBenchLook3D.applyAll(on: ranchRoot)
        HorseTalesGardenGateExpandLook3D.applyAll(on: ranchRoot)
        HorseTalesHopscotchLook3D.applyAll(on: ranchRoot)
        HorseTalesTireSwingLook3D.applyAll(on: ranchRoot)
        HorseTalesPottingShelfLook3D.applyAll(on: ranchRoot)
        HorseTalesWishingWellExpandLook3D.applyAll(on: ranchRoot)
        HorseTalesLemonadeStandLook3D.applyAll(on: ranchRoot)
        HorseTalesKiteRackLook3D.applyAll(on: ranchRoot)
        HorseTalesWindSockLook3D.applyAll(on: ranchRoot)
        HorseTalesStorybookNookLook3D.applyAll(on: ranchRoot)
        HorseTalesBubbleTrayLook3D.applyAll(on: ranchRoot)
        HorseTalesMarshmallowRoastLook3D.applyAll(on: ranchRoot)
        HorseTalesScarecrowHatLook3D.applyAll(on: ranchRoot)
        HorseTalesBirdBathExpandLook3D.applyAll(on: ranchRoot)
        HorseTalesPicnicTableExpandLook3D.applyAll(on: ranchRoot)
        HorseTalesWagonCartLook3D.applyAll(on: ranchRoot)
        HorseTalesHayBaleStackLook3D.applyAll(on: ranchRoot)
        HorseTalesPumpkinCartLook3D.applyAll(on: ranchRoot)
        HorseTalesCornStalkLook3D.applyAll(on: ranchRoot)
        HorseTalesAppleCrateLook3D.applyAll(on: ranchRoot)
        HorseTalesMilkPailLook3D.applyAll(on: ranchRoot)
        HorseTalesEggBasketLook3D.applyAll(on: ranchRoot)
        HorseTalesHoneyJarLook3D.applyAll(on: ranchRoot)
        HorseTalesBreadLoafLook3D.applyAll(on: ranchRoot)
        HorseTalesCheeseWheelLook3D.applyAll(on: ranchRoot)
        HorseTalesJamJarLook3D.applyAll(on: ranchRoot)
        HorseTalesPieTinLook3D.applyAll(on: ranchRoot)
        HorseTalesCookieJarLook3D.applyAll(on: ranchRoot)
        HorseTalesButterDishLook3D.applyAll(on: ranchRoot)
        HorseTalesTeaPotLook3D.applyAll(on: ranchRoot)
        HorseTalesFlourSackLook3D.applyAll(on: ranchRoot)
        HorseTalesRollingPinLook3D.applyAll(on: ranchRoot)
        HorseTalesWhiskBowlLook3D.applyAll(on: ranchRoot)
        HorseTalesMixingBowlLook3D.applyAll(on: ranchRoot)
        HorseTalesCakeStandLook3D.applyAll(on: ranchRoot)
        HorseTalesCupcakeTrayLook3D.applyAll(on: ranchRoot)
        HorseTalesRecipeBookLook3D.applyAll(on: ranchRoot)
        HorseTalesOvenMittLook3D.applyAll(on: ranchRoot)
        HorseTalesCuttingBoardLook3D.applyAll(on: ranchRoot)
        HorseTalesSpiceRackLook3D.applyAll(on: ranchRoot)
        HorseTalesPantryShelfLook3D.applyAll(on: ranchRoot)
        HorseTalesSkilletRackLook3D.applyAll(on: ranchRoot)
        HorseTalesWateringCanLook3D.applyAll(on: ranchRoot)
        HorseTalesGardenTrowelLook3D.applyAll(on: ranchRoot)
        HorseTalesSeedPacketLook3D.applyAll(on: ranchRoot)
        HorseTalesTrellisExpandLook3D.applyAll(on: ranchRoot)
        HorseTalesFlowerCartLook3D.applyAll(on: ranchRoot)
        HorseTalesToolCaddyLook3D.applyAll(on: ranchRoot)
        HorseTalesLadderLeanLook3D.applyAll(on: ranchRoot)
        HorseTalesWheelbarrowDirtLook3D.applyAll(on: ranchRoot)
        HorseTalesBirdNestLook3D.applyAll(on: ranchRoot)
        HorseTalesNestBoxLook3D.applyAll(on: ranchRoot)
        HorseTalesMossLogLook3D.applyAll(on: ranchRoot)
        HorseTalesFernPatchLook3D.applyAll(on: ranchRoot)
        HorseTalesDewPondLook3D.applyAll(on: ranchRoot)
        HorseTalesStonePathLook3D.applyAll(on: ranchRoot)
        HorseTalesIvyWallLook3D.applyAll(on: ranchRoot)
        HorseTalesMossRockLook3D.applyAll(on: ranchRoot)
        HorseTalesDriftwoodLook3D.applyAll(on: ranchRoot)
        HorseTalesShellPileLook3D.applyAll(on: ranchRoot)
        HorseTalesTidePoolLook3D.applyAll(on: ranchRoot)
        HorseTalesBeachUmbrellaLook3D.applyAll(on: ranchRoot)
        HorseTalesSandCastleLook3D.applyAll(on: ranchRoot)
        HorseTalesStarfishLook3D.applyAll(on: ranchRoot)
        HorseTalesRopeCoilLook3D.applyAll(on: ranchRoot)
        HorseTalesAnchorPostLook3D.applyAll(on: ranchRoot)
        HorseTalesWildflowerPatchLook3D.applyAll(on: ranchRoot)
        HorseTalesDandelionClockLook3D.applyAll(on: ranchRoot)
        HorseTalesButterflyBushLook3D.applyAll(on: ranchRoot)
        HorseTalesLadybugLogLook3D.applyAll(on: ranchRoot)
        HorseTalesCloverPatchLook3D.applyAll(on: ranchRoot)
        HorseTalesThistleClumpLook3D.applyAll(on: ranchRoot)
        HorseTalesDaisyRingLook3D.applyAll(on: ranchRoot)
        HorseTalesButtercupBankLook3D.applyAll(on: ranchRoot)
        HorseTalesPoppyFieldLook3D.applyAll(on: ranchRoot)
        HorseTalesBluebellGroveLook3D.applyAll(on: ranchRoot)
        HorseTalesFoxgloveSpireLook3D.applyAll(on: ranchRoot)
        HorseTalesPrimroseBankLook3D.applyAll(on: ranchRoot)
        HorseTalesLavenderRowLook3D.applyAll(on: ranchRoot)
        HorseTalesMarigoldPotLook3D.applyAll(on: ranchRoot)
        HorseTalesSunflowerStandLook3D.applyAll(on: ranchRoot)
        HorseTalesHollyhockTowerLook3D.applyAll(on: ranchRoot)
        HorseTalesCosmosBorderLook3D.applyAll(on: ranchRoot)
        HorseTalesZinniaBedLook3D.applyAll(on: ranchRoot)
        HorseTalesNasturtiumTrailLook3D.applyAll(on: ranchRoot)
        HorseTalesSweetPeaTrellisLook3D.applyAll(on: ranchRoot)
        HorseTalesPansyBoxLook3D.applyAll(on: ranchRoot)
        HorseTalesSnapdragonSpireLook3D.applyAll(on: ranchRoot)
        HorseTalesGeraniumPotLook3D.applyAll(on: ranchRoot)
        HorseTalesTulipClusterLook3D.applyAll(on: ranchRoot)
        HorseTalesIrisFanLook3D.applyAll(on: ranchRoot)
        HorseTalesPeonyBushLook3D.applyAll(on: ranchRoot)
        HorseTalesHyacinthRowLook3D.applyAll(on: ranchRoot)
        HorseTalesDaffodilDriftLook3D.applyAll(on: ranchRoot)
        HorseTalesLilacBushLook3D.applyAll(on: ranchRoot)
        HorseTalesCamelliaPotLook3D.applyAll(on: ranchRoot)
        HorseTalesMagnoliaBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesForsythiaSprayLook3D.applyAll(on: ranchRoot)
        HorseTalesWisteriaArchLook3D.applyAll(on: ranchRoot)
        HorseTalesAzaleaBankLook3D.applyAll(on: ranchRoot)
        HorseTalesRhododendronClumpLook3D.applyAll(on: ranchRoot)
        HorseTalesCherryBlossomBoughLook3D.applyAll(on: ranchRoot)
        HorseTalesDogwoodSprayLook3D.applyAll(on: ranchRoot)
        HorseTalesCrabappleBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesHydrangeaMoundLook3D.applyAll(on: ranchRoot)
        HorseTalesGardeniaPotLook3D.applyAll(on: ranchRoot)
        HorseTalesJasmineVineLook3D.applyAll(on: ranchRoot)
        HorseTalesHoneysuckleFenceLook3D.applyAll(on: ranchRoot)
        HorseTalesClematisSpiralLook3D.applyAll(on: ranchRoot)
        HorseTalesMorningGloryCoilLook3D.applyAll(on: ranchRoot)
        HorseTalesTrumpetVineLook3D.applyAll(on: ranchRoot)
        HorseTalesIvyLatticeLook3D.applyAll(on: ranchRoot)
        HorseTalesRoseClimbingLook3D.applyAll(on: ranchRoot)
        HorseTalesPassionflowerTwineLook3D.applyAll(on: ranchRoot)
        HorseTalesGrapeArborLook3D.applyAll(on: ranchRoot)
        HorseTalesKiwiTrellisLook3D.applyAll(on: ranchRoot)
        HorseTalesBeanPoleLook3D.applyAll(on: ranchRoot)
        HorseTalesSquashMoundLook3D.applyAll(on: ranchRoot)
        HorseTalesTomatoCageLook3D.applyAll(on: ranchRoot)
        HorseTalesPepperRowLook3D.applyAll(on: ranchRoot)
        HorseTalesCarrotPatchLook3D.applyAll(on: ranchRoot)
        HorseTalesLettuceBedLook3D.applyAll(on: ranchRoot)
        HorseTalesRadishRingLook3D.applyAll(on: ranchRoot)
        HorseTalesOnionBraidsLook3D.applyAll(on: ranchRoot)
        HorseTalesHerbPlanterLook3D.applyAll(on: ranchRoot)
        HorseTalesBerryBushLook3D.applyAll(on: ranchRoot)
        HorseTalesStrawberryPatchLook3D.applyAll(on: ranchRoot)
        HorseTalesBlueberryRowLook3D.applyAll(on: ranchRoot)
        HorseTalesRaspberryCaneLook3D.applyAll(on: ranchRoot)
        HorseTalesBlackberryThicketLook3D.applyAll(on: ranchRoot)
        HorseTalesGooseberryClumpLook3D.applyAll(on: ranchRoot)
        HorseTalesCurrantRowLook3D.applyAll(on: ranchRoot)
        HorseTalesElderberrySprayLook3D.applyAll(on: ranchRoot)
        HorseTalesMulberryTreeLook3D.applyAll(on: ranchRoot)
        HorseTalesHazelnutGroveLook3D.applyAll(on: ranchRoot)
        HorseTalesWalnutShadeLook3D.applyAll(on: ranchRoot)
        HorseTalesChestnutGroveLook3D.applyAll(on: ranchRoot)
        HorseTalesAcornScatterLook3D.applyAll(on: ranchRoot)
        HorseTalesPineconePileLook3D.applyAll(on: ranchRoot)
        HorseTalesMapleSeedWhirlLook3D.applyAll(on: ranchRoot)
        HorseTalesBirchBarkStackLook3D.applyAll(on: ranchRoot)
        HorseTalesOakLeafDriftLook3D.applyAll(on: ranchRoot)
        HorseTalesMossCarpetLook3D.applyAll(on: ranchRoot)
        HorseTalesFernSpiralLook3D.applyAll(on: ranchRoot)
        HorseTalesMushroomRingLook3D.applyAll(on: ranchRoot)
        HorseTalesLichenRockLook3D.applyAll(on: ranchRoot)
        HorseTalesPuddleRippleLook3D.applyAll(on: ranchRoot)
        HorseTalesDewDropTrailLook3D.applyAll(on: ranchRoot)
        HorseTalesFireflyGlowLook3D.applyAll(on: ranchRoot)
        HorseTalesFireflyNestLook3D.applyAll(on: ranchRoot)
        HorseTalesCattailGroveLook3D.applyAll(on: ranchRoot)
        HorseTalesLilyPadClusterLook3D.applyAll(on: ranchRoot)
        HorseTalesDragonflyDartLook3D.applyAll(on: ranchRoot)
        HorseTalesReedWhisperLook3D.applyAll(on: ranchRoot)
        HorseTalesWaterstriderSkipLook3D.applyAll(on: ranchRoot)
        HorseTalesFrogLilyLogLook3D.applyAll(on: ranchRoot)
        HorseTalesTurtleSunrockLook3D.applyAll(on: ranchRoot)
        HorseTalesDragonflyWingLook3D.applyAll(on: ranchRoot)
        HorseTalesMinnowShimmerLook3D.applyAll(on: ranchRoot)
        HorseTalesPondSkimmerLook3D.applyAll(on: ranchRoot)
        HorseTalesHeronPerchLook3D.applyAll(on: ranchRoot)
        HorseTalesDuckweedMatLook3D.applyAll(on: ranchRoot)
        HorseTalesOtterSlideLook3D.applyAll(on: ranchRoot)
        HorseTalesKingfisherDiveLook3D.applyAll(on: ranchRoot)
        HorseTalesBeaverLodgeLook3D.applyAll(on: ranchRoot)
        HorseTalesSwanNestLook3D.applyAll(on: ranchRoot)
        HorseTalesCricketChirpLook3D.applyAll(on: ranchRoot)
        HorseTalesLadybugTrailLook3D.applyAll(on: ranchRoot)
        HorseTalesSnailTrailLook3D.applyAll(on: ranchRoot)
        HorseTalesAntHillLook3D.applyAll(on: ranchRoot)
        HorseTalesBeeHiveLook3D.applyAll(on: ranchRoot)
        HorseTalesWaspNestLook3D.applyAll(on: ranchRoot)
        HorseTalesCaterpillarCrawlLook3D.applyAll(on: ranchRoot)
        HorseTalesSpiderWebLook3D.applyAll(on: ranchRoot)
        HorseTalesButterflyMeadowLook3D.applyAll(on: ranchRoot)
        HorseTalesMothLanternLook3D.applyAll(on: ranchRoot)
        HorseTalesDragonflyPondLook3D.applyAll(on: ranchRoot)
        HorseTalesFireflyJarLook3D.applyAll(on: ranchRoot)
        HorseTalesThistleCrownLook3D.applyAll(on: ranchRoot)
        HorseTalesCloverBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesDaisyChainLook3D.applyAll(on: ranchRoot)
        HorseTalesButtercupPatchLook3D.applyAll(on: ranchRoot)
        HorseTalesQueenAnneLaceLook3D.applyAll(on: ranchRoot)
        HorseTalesBluebellRingLook3D.applyAll(on: ranchRoot)
        HorseTalesWildRoseSprayLook3D.applyAll(on: ranchRoot)
        HorseTalesFoxgloveTowerLook3D.applyAll(on: ranchRoot)
        HorseTalesLupineSpikeLook3D.applyAll(on: ranchRoot)
        HorseTalesHollyhockSpireLook3D.applyAll(on: ranchRoot)
        HorseTalesDelphiniumSpikeLook3D.applyAll(on: ranchRoot)
        HorseTalesSnapdragonRowLook3D.applyAll(on: ranchRoot)
        HorseTalesCosmosDriftLook3D.applyAll(on: ranchRoot)
        HorseTalesZinniaParadeLook3D.applyAll(on: ranchRoot)
        HorseTalesMarigoldRingLook3D.applyAll(on: ranchRoot)
        HorseTalesConeflowerCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesBlackEyedSusanLook3D.applyAll(on: ranchRoot)
        HorseTalesAsterSprayLook3D.applyAll(on: ranchRoot)
        HorseTalesGoldenrodSprayLook3D.applyAll(on: ranchRoot)
        HorseTalesYarrowClusterLook3D.applyAll(on: ranchRoot)
        HorseTalesIrisBladeLook3D.applyAll(on: ranchRoot)
        HorseTalesDaylilyClumpLook3D.applyAll(on: ranchRoot)
        HorseTalesTulipRowLook3D.applyAll(on: ranchRoot)
        HorseTalesDaffodilClusterLook3D.applyAll(on: ranchRoot)
        HorseTalesCrocusRingLook3D.applyAll(on: ranchRoot)
        HorseTalesHyacinthSpikeLook3D.applyAll(on: ranchRoot)
        HorseTalesSnowdropDriftLook3D.applyAll(on: ranchRoot)
        HorseTalesGrapeHyacinthLook3D.applyAll(on: ranchRoot)
        HorseTalesPrimrosePatchLook3D.applyAll(on: ranchRoot)
        HorseTalesVioletCarpetLook3D.applyAll(on: ranchRoot)
        HorseTalesForgetMeNotLook3D.applyAll(on: ranchRoot)
        HorseTalesBluebellDriftLook3D.applyAll(on: ranchRoot)
        HorseTalesTrilliumStarLook3D.applyAll(on: ranchRoot)
        HorseTalesBloodrootBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesHepaticaClumpLook3D.applyAll(on: ranchRoot)
        HorseTalesSpringBeautyLook3D.applyAll(on: ranchRoot)
        HorseTalesMayappleUmbrellaLook3D.applyAll(on: ranchRoot)
        HorseTalesJackInPulpitLook3D.applyAll(on: ranchRoot)
        HorseTalesTroutLilyLook3D.applyAll(on: ranchRoot)
        HorseTalesAnemoneWindLook3D.applyAll(on: ranchRoot)
        HorseTalesDutchmansBreechesLook3D.applyAll(on: ranchRoot)
        HorseTalesSquirrelCornLook3D.applyAll(on: ranchRoot)
        HorseTalesSolomonSealLook3D.applyAll(on: ranchRoot)
        HorseTalesWildGingerLook3D.applyAll(on: ranchRoot)
        HorseTalesFoamflowerLook3D.applyAll(on: ranchRoot)
        HorseTalesWoodSorrelLook3D.applyAll(on: ranchRoot)
        HorseTalesPartridgeBerryLook3D.applyAll(on: ranchRoot)
        HorseTalesWintergreenLook3D.applyAll(on: ranchRoot)
        HorseTalesLadySlipperLook3D.applyAll(on: ranchRoot)
        HorseTalesCardinalFlowerLook3D.applyAll(on: ranchRoot)
        HorseTalesMarshMarigoldLook3D.applyAll(on: ranchRoot)
        HorseTalesGingerRootLook3D.applyAll(on: ranchRoot)
        HorseTalesSkunkCabbageLook3D.applyAll(on: ranchRoot)
        HorseTalesPitcherPlantLook3D.applyAll(on: ranchRoot)
        HorseTalesBlazingStarLook3D.applyAll(on: ranchRoot)
        HorseTalesJoePyeweedLook3D.applyAll(on: ranchRoot)
        HorseTalesBeeBalmLook3D.applyAll(on: ranchRoot)
        HorseTalesIronweedLook3D.applyAll(on: ranchRoot)
        HorseTalesTurtleheadLook3D.applyAll(on: ranchRoot)
        HorseTalesMonkeyflowerLook3D.applyAll(on: ranchRoot)
        HorseTalesCulversRootLook3D.applyAll(on: ranchRoot)
        HorseTalesBonesetLook3D.applyAll(on: ranchRoot)
        HorseTalesJewelweedLook3D.applyAll(on: ranchRoot)
        HorseTalesMilkweedPodLook3D.applyAll(on: ranchRoot)
        HorseTalesGoldenAlexandersLook3D.applyAll(on: ranchRoot)
        HorseTalesPrairieCloverLook3D.applyAll(on: ranchRoot)
        HorseTalesCompassPlantLook3D.applyAll(on: ranchRoot)
        HorseTalesRattlesnakeMasterLook3D.applyAll(on: ranchRoot)
        HorseTalesLeadplantLook3D.applyAll(on: ranchRoot)
        HorseTalesPasqueflowerLook3D.applyAll(on: ranchRoot)
        HorseTalesPrairieSmokeLook3D.applyAll(on: ranchRoot)
        HorseTalesBluestemTuftLook3D.applyAll(on: ranchRoot)
        HorseTalesIndigoBushLook3D.applyAll(on: ranchRoot)
        HorseTalesSpiderwortLook3D.applyAll(on: ranchRoot)
        HorseTalesShootingStarLook3D.applyAll(on: ranchRoot)
        HorseTalesWildBergamotLook3D.applyAll(on: ranchRoot)
        HorseTalesSwitchgrassLook3D.applyAll(on: ranchRoot)
        HorseTalesDropseedLook3D.applyAll(on: ranchRoot)
        HorseTalesSideOatsLook3D.applyAll(on: ranchRoot)
        HorseTalesLittleBluestemLook3D.applyAll(on: ranchRoot)
        HorseTalesIndianGrassLook3D.applyAll(on: ranchRoot)
        HorseTalesBigBluestemLook3D.applyAll(on: ranchRoot)
        HorseTalesConeflowerSpikeLook3D.applyAll(on: ranchRoot)
        HorseTalesPrairieDockLook3D.applyAll(on: ranchRoot)
        HorseTalesCupPlantLook3D.applyAll(on: ranchRoot)
        HorseTalesRosinweedLook3D.applyAll(on: ranchRoot)
        HorseTalesBaptisiaSpikeLook3D.applyAll(on: ranchRoot)
        HorseTalesNewEnglandAsterLook3D.applyAll(on: ranchRoot)
        HorseTalesSilphiumDiskLook3D.applyAll(on: ranchRoot)
        HorseTalesFalseIndigoLook3D.applyAll(on: ranchRoot)
        HorseTalesAniseHyssopLook3D.applyAll(on: ranchRoot)
        HorseTalesMountainMintLook3D.applyAll(on: ranchRoot)
        HorseTalesMeadowRueLook3D.applyAll(on: ranchRoot)
        HorseTalesCulversSpikeLook3D.applyAll(on: ranchRoot)
        HorseTalesObedientPlantLook3D.applyAll(on: ranchRoot)
        HorseTalesBlueVervainLook3D.applyAll(on: ranchRoot)
        HorseTalesTurtleSpikeLook3D.applyAll(on: ranchRoot)
        HorseTalesSwampMilkweedLook3D.applyAll(on: ranchRoot)
        HorseTalesCardinalMintLook3D.applyAll(on: ranchRoot)
        HorseTalesJoePyeSpireLook3D.applyAll(on: ranchRoot)
        HorseTalesMistflowerLook3D.applyAll(on: ranchRoot)
        HorseTalesThoroughwortLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftRushLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSedgeLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCattailLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftFernLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftLichenLook3D.applyAll(on: ranchRoot)
        HorseTalesIronweedSpikeLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftReedLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftWillowLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBirchLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMapleLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftOakLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPineLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCedarLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftElmLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftHickoryLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSycamoreLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBeechLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftAspenLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPoplarLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSpruceLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftFirLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftHemlockLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftWalnutLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftChestnutLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftDogwoodLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftRedbudLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMagnoliaLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftServiceberryLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftHawthornLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCrabappleLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCherryLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPlumLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPeachLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftApricotLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftLilacLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftForsythiaBushLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftHydrangeaLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftAzaleaLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCamelliaLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftRhododendronLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftOleanderLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftGardeniaBushLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBoxwoodLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftYewLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftHollyLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftJuniperLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPrivetLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftLaurelLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMyrtleLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftIvyBushLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftArborvitaeLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftEuonymusLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSpireaLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftWeigelaLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftViburnumLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBarberryLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCotoneasterLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftFirethornLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftHeatherLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftLavenderBushLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftRosemaryLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftThymeBushLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSageBushLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftOreganoLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBasilLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMintBushLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftChiveLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftParsleyLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftDillLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCilantroLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftTarragonLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMarjoramLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBayLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftFennelLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSorrelLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftChervilLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftLovageLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBorageLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftLemonBalmLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCatnipLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftAniseLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCarawayLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCuminLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCorianderSeedLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMustardLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSesameLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftFlaxLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSunflowerSeedLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPoppySeedLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftNigellaLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftQuinoaLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftAmaranthLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBuckwheatLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMilletLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBarleyLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftOatsLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftRyeLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSorghumLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftWheatLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCornSilkLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftRicePaddyLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftTeffLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSpeltLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftFarroLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftEmmerLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftTriticaleLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftLentilLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftChickpeaLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPeaPodLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBeanRowLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSoybeanLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftKidneyBeanLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBlackBeanLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPintoBeanLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftFavaLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftLimaLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMungLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftAdzukiLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftNavyBeanLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftGarbanzoLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftEdamameLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCowpeaLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPumpkinSeedLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSquashBlossomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftZucchiniLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCucumberLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMelonLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftWatermelonLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftGourdLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftAcornSquashLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftButternutLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSpaghettiSquashLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPattypanLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftDelicataLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftKabochaLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftHubbardLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCarnivalLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftTurbanLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPepperLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBellPepperLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftJalapenoLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPoblanoLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSerranoLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftAnaheimLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftHabaneroLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCayenneLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftTomatoLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCherryTomatoLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftRomaLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftHeirloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftOkraLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftEggplantLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftAsparagusLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftArtichokeLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBroccoliLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCauliflowerLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBrusselsLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftKaleLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCabbageLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCollardLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBokChoyLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftNapaLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSpinachLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftChardLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftArugulaLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftEndiveLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftRadicchioLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftWatercressLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMacheLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSorrelLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBeetLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftTurnipLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftParsnipLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftRutabagaLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCarrotLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftDaikonLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftHorseradishLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSalsifyLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftOnionLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftShallotLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftLeekLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftGarlicLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftScallionLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftChiveStemLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftFennelBulbLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCeleryLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPotatoLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSweetPotatoLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftYamLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCassavaLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftTaroLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftYucaLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftJerusalemLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftJicamaLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPeaLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSnapPeaLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSnowPeaLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftChicklingLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftFavaPodLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSugarPeaLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCowVetchLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftLathyrusLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCornLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSweetCornLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPopcornLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMaizeLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftOatLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMilletGrainLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftEinkornLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftFreekehLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftFlaxSeedLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftChiaLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftHempSeedLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPumpkinKernelLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftNigellaSeedLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCarawaySeedLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCuminSeedLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftFennelSeedLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftAniseSeedLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMustardSeedLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftDillSeedLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCelerySeedLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftFenugreekLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCardamomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSaffronLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftTurmericLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftGingerLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftGalangalLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftWasabiLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftHorseradishRootLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftTurmericRootLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftLotusRootLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftArrowrootLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftTaroRootLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftVanillaLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCinnamonLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftNutmegLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCloveLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftAllspiceLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMaceLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftStarAniseLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSageLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftThymeLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftLavenderLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMintLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPeppermintLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSpearmintLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftWintergreenLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBergamotLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftVerbenaLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSteviaLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftChamomileLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftYarrowLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftEchinaceaLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCalendulaLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftFeverfewLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBonesetLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftGoldenrodLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftJoePyeLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMeadowsweetLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftTansyLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMugwortLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftHyssopLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSavoryLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftComfreyLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSkullcapLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSummerSavoryLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftWinterSavoryLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftValerianLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMulleinLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftLemonVerbenaLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBeeBalmLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftAniseHyssopLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftNettleLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPlantainLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftChickweedLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCleaversLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftDockLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftYellowDockLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBurdockLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftDandelionLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSelfhealLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftWoodSorrelLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPlantainLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftLambsquartersLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPigweedLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftHenbitLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftDeadnettleLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPurslaneLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSheepSorrelLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftGroundselLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftShepherdPurseLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPeppergrassLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMustardWeedLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftKnotweedLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBindweedLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMorningGloryLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftThistleLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBullThistleLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCanadaThistleLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSmartweedLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSowThistleLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftTeaselLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBurdockSeedLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCockleburLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftRagweedLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftGoldenrodSpikeLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBonesetSpikeLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftAsterLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftFleabaneLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftHawkweedLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCatsearLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftChicoryLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftWildLettuceLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftNewEnglandAsterLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftFrostAsterLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftIronweedLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftJoePyeWeedLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftHeathAsterLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSmoothAsterLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSilkyAsterLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCalicoAsterLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBlazingStarLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftGayfeatherLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftLiatrisLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPrairieDockLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSneezeweedLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftTickseedLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftLanceleafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCupPlantLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftRosinweedLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCompassPlantLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftHeleniumLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCoreopsisLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftDenseBlazingLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBlackEyedLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPalePurpleLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftConeflowerLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPurpleConeLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftNarrowleafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMexicanHatLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPasqueflowerLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftButterflyWeedLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCommonMilkweedLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPrairieSmokeLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSwampMilkweedLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftLeadplantLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftIndigoBushLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftFalseIndigoLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBaptisiaLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftHorsemintLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPennyroyalLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftWildBergamotLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMountainMintLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCatnipLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftLemonMintLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftOswegoLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMonardaLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftWildMintLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCardinalLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftLobeliaLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBeeBalmLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCulversLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftTurtleheadLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSpearmintLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPeppermintLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftIronweedLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftRattlesnakeMasterLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBonesetLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCompassLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftJoePyeLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBlazingLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSilphiumLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPrairieDockLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftRosinweedLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCupPlantLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftLiatrisLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBlackEyedLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftHeleniumLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCoreopsisLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftTickseedLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftDenseBlazingLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPalePurpleLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftConeflowerLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSneezeweedLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMexicanHatLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftButterflyWeedLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPasqueflowerLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCardinalLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCommonMilkweedLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftNarrowleafLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPurpleConeLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPrairieSmokeLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSwampMilkweedLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftIndigoBushLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftLeadplantLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBaptisiaLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftFalseIndigoLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftHorsemintLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPennyroyalLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftWildBergamotLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMountainMintLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCatnipStemLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftLemonMintStemLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftOswegoLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMonardaLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftWildMintLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftLobeliaLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBeeBalmStemLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCardinalStemLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftAniseHyssopLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftYarrowLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftEchinaceaLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftGoldenrodLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCalendulaLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftChamomileLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftFeverfewLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBonesetStemLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSteviaLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMugwortLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftTansyLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftComfreyLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftHyssopLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMeadowsweetLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSavoryLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSkullcapLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftValerianLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftNettleLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMulleinLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftLemonVerbenaLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBeeBalmLeafStemLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSummerSavoryLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftWinterSavoryLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftAniseHyssopStemLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSelfhealLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPlantainLeafStemLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftChickweedLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCleaversLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftDandelionLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftDockLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBurdockLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftYellowDockLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftWoodSorrelLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSheepSorrelLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPurslaneLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPigweedLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftLambsquartersLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftHenbitLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftDeadnettleLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPlantainWeedLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBindweedLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMorningGloryLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftKnotweedLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMustardWeedLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftShepherdPurseLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPeppergrassLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftGroundselLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftThistleLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBullThistleLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCanadaThistleLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSowThistleLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftTeaselLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCockleburLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftRagweedLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSmartweedLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBurdockSeedLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCatsearLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftHawkweedLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftChicoryLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftFleabaneLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftWildLettuceLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftAsterLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftGoldenrodSpikeLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBonesetSpikeLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftNewEnglandAsterLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSmoothAsterLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftHeathAsterLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftFrostAsterLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCalicoAsterLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSilkyAsterLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftIronweedStemLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftJoePyeWeedLeafLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBlazingStarStemLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftGayfeatherStemLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftLiatrisStemLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPrairieDockStemLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCupPlantStemLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftRosinweedStemLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSneezeweedStemLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftTickseedStemLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftHeleniumStemLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCoreopsisStemLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftConeflowerStemLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBlackEyedStemLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPalePurpleStemLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftDenseBlazingStemLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftLanceleafStemLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMexicanHatStemLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftButterflyWeedStemLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCommonMilkweedStemLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftNarrowleafStemLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPurpleConeStemLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPasqueflowerStemLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPrairieSmokeStemLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSwampMilkweedStemLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCardinalFlowerStemLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftLeadplantStemLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftIndigoBushStemLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBaptisiaStemLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftFalseIndigoStemLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftHorsemintStemLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPennyroyalStemLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftWildBergamotStemLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMountainMintStemLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCatnipBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftLemonMintBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftOswegoStemLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMonardaStemLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftWildMintStemLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftLobeliaStemLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBeeBalmBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCardinalBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftAniseHyssopBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftYarrowBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftEchinaceaBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftGoldenrodBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCalendulaBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftChamomileBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftFeverfewBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBonesetBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSteviaBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMugwortBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftTansyBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftComfreyBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftHyssopBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMeadowsweetBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSavoryBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSkullcapBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftValerianBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftNettleBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMulleinBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftLemonVerbenaBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBeeBalmTuftLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSummerSavoryBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftWinterSavoryBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftAniseHyssopTuftLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSelfhealBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPlantainBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftChickweedBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCleaversBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftDandelionBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftDockBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBurdockBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftYellowDockBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftWoodSorrelBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSheepSorrelBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPurslaneBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPigweedBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftLambsquartersBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftHenbitBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftDeadnettleBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPlantainWeedBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBindweedBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMorningGloryBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftKnotweedBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMustardWeedBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftShepherdPurseBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPeppergrassBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftGroundselBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftThistleBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBullThistleBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCanadaThistleBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSowThistleBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftTeaselBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCockleburBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftRagweedBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSmartweedBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBurdockSeedBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCatsearBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftHawkweedBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftChicoryBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftFleabaneBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftWildLettuceBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftAsterBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftGoldenrodSpikeBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBonesetSpikeBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftNewEnglandAsterBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSmoothAsterBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftHeathAsterBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftFrostAsterBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCalicoAsterBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSilkyAsterBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftIronweedBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftJoePyeWeedBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBlazingStarBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftGayfeatherBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftLiatrisBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPrairieDockBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCupPlantBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftRosinweedBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSneezeweedBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftTickseedBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftHeleniumBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCoreopsisBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftConeflowerBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBlackEyedBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPalePurpleBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftDenseBlazingBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftLanceleafBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMexicanHatBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftButterflyWeedBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCommonMilkweedBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftNarrowleafBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPurpleConeBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPasqueflowerBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPrairieSmokeBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSwampMilkweedBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCardinalFlowerBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftLeadplantBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftIndigoBushBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBaptisiaBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftFalseIndigoBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftHorsemintBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPennyroyalBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftWildBergamotBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMountainMintBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCatnipTuftLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftLemonMintTuftLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftOswegoBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMonardaBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftWildMintBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftLobeliaBloomLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBeeBalmCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCardinalCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCalicoAsterCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSmoothAsterCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftNewEnglandAsterCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftHeathAsterCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftLiatrisCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftAsterCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPrairieBlazingLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftGayfeatherCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftConeflowerCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBlazingStarCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftJoePyeCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftIronweedCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftEchinaceaCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftGoldenrodCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftAniseHyssopCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftYarrowCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSilkyAsterCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftFrostAsterCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftAromaticAsterCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSkyBlueAsterCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftRosinweedCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCupPlantCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPrairieDockCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSilphiumCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCompassPlantCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftOxeyeCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSneezeweedCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftHeleniumCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftTickseedCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCoreopsisCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftLanceleafCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftNarrowleafCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMexicanHatCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBlackEyedCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPalePurpleCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPurpleConeCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPasqueflowerCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPrairieSmokeCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftButterflyWeedCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCommonMilkweedCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftDenseBlazingCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftNarrowleafMilkweedCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftShowyMilkweedCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftWhorledMilkweedCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftButterflyMilkweedCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSwampMilkweedCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCardinalFlowerCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftLobeliaCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftGreatLobeliaCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBlueLobeliaCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCardinalSpikeCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftTurtleheadCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMonkeyflowerCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftJoePyeWeedCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBonesetCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCulversCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCulversRootCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftIronweedSpikeCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftNewYorkIronweedCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftVernoniaCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBlazingSpikeCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftGayfeatherSpikeCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftLiatrisSpikeCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftDenseSpikeCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPrairieSpikeCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftTallBlazingCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftRoughBlazingCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMarshBlazingCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMeadowBlazingCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCylindricBlazingCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftDottedBlazingCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftThickspikeCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPrairieGayfeatherCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftButtonBlazingCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftScalyBlazingCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftGreatBlazingCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftWesternBlazingCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftKansasGayfeatherCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftNorthernBlazingCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSouthernBlazingCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftEasternBlazingCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSpikeGayfeatherCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSlenderBlazingCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftShortheadedCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSmallheadedCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftLargeheadedCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftRockyMountainCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftAlpineBlazingCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftDesertBlazingCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSandhillCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPineBarrensCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCoastalBlazingCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftWetlandBlazingCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftUplandBlazingCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftHillBlazingCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftValleyBlazingCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftRidgeBlazingCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCreekBlazingCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftGladeBlazingCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSavannaBlazingCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPrairieBlazingCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftFenBlazingCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBogBlazingCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftDuneBlazingCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCliffBlazingCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCanyonBlazingCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMesaBlazingCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPlateauBlazingCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBasinBlazingCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftHollowBlazingCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSummitBlazingCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSlopeBlazingCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftTerraceBlazingCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBluffBlazingCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftKnollBlazingCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftHollowayBlazingCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftDrawBlazingCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftGullyBlazingCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftRavineBlazingCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCouleeBlazingCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftArroyoBlazingCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftWashBlazingCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftFloodplainBlazingCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBottomlandCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftUplandPrairieCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftLowlandPrairieCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftTallgrassCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftShortgrassCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMixedgrassCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSandPrairieCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftClayPrairieCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftLoessPrairieCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBlacksoilCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSiltPrairieCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftChalkPrairieCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftLimestonePrairieCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftDolomitePrairieCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSandstonePrairieCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftGranitePrairieCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBasaltPrairieCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftShalePrairieCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftTillPrairieCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftOutwashPrairieCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMorainePrairieCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftDrumlinPrairieCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftEskerPrairieCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftKettlePrairieCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPotholePrairieCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftWetMeadowCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftDryMeadowCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftAlpineMeadowCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCoastalMeadowCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSaltMeadowCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftFreshMeadowCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSedgeMeadowCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftRushMeadowCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftReedMeadowCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCattailMeadowCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBulrushMeadowCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSpikerushMeadowCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCordgrassCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSwitchgrassCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftIndiangrassCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBluestemCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftLittleBluestemCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBigBluestemCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSideoatsCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBuffalograssCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftGramagrassCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftNeedlegrassCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftDropseedCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftJunegrassCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPrairieDropseedCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCanadaWildryeCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftVirginiaWildryeCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBottlebrushCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftFoxtailCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftTimothyCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftOrchardgrassCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftFescueCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBluegrassCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftRyegrassCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBentgrassCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftRedtopCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftReedCanaryCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftQuackgrassCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBromeCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCheatgrassCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftWildOatCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftFoxtailBarleyCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSquirreltailCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftHordeumCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftWheatgrassCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCrestedWheatCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftWesternWheatCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSlenderWheatCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBluebunchWheatCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftThickspikeWheatCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftStreambankWheatCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSnakeRiverWheatCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBeardlessWheatCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPubescentWheatCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftIntermediateWheatCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftTallWheatCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSiberianWheatCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftDesertWheatCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftNorthernWheatCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSouthernWheatCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftEasternWheatCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCoastalWheatCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMountainWheatCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftAlpineWheatCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPrairieWheatCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPlainsWheatCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBasinWheatCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftFoothillWheatCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCanyonWheatCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftRiparianWheatCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftUplandWheatCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftLowlandWheatCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftHybridWheatCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftNativeWheatCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftRestoredWheatCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSeededWheatCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftRyeCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBarleyCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftOatCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftTriticaleCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSpeltCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftEmmerCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftEinkornCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftDurumCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftHardRedCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSoftWhiteCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSpringWheatCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftWinterWheatCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBuckwheatCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMilletCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSorghumCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftTeftCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftKamutCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftFreekehCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftQuinoaCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftAmaranthCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftChiaCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftFlaxCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftHempCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSesameCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSunflowerSeedCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPumpkinSeedCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPoppySeedCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCarawaySeedCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftFennelSeedCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCuminSeedCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCorianderSeedCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMustardSeedCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftNigellaCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftFenugreekCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftAniseSeedCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCelerySeedCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftDillSeedCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftAjwainCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCardamomCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCloveCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftAllspiceCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftNutmegCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMaceCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftStarAniseCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCinnamonCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCassiaCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftVanillaCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftTonkaCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPeppercornCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPinkPepperCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftWhitePepperCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftGreenPepperCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSzechuanPepperCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftLongPepperCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCubebCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftGrainsOfParadiseCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSumacCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftAsafoetidaCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftTurmericRootCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftGingerRootCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftGalangalCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftWasabiCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftHorseradishCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMustardRootCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSaffronCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftAnnattoCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPaprikaCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCayenneCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftChiliCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftChipotleCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftAnchoCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftGuajilloCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPasillaCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMulatoCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCascabelCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftArbolCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftHabaneroCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftScotchBonnetCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftJalapenoCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSerranoCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPoblanoCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftFresnoCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftThaiChiliCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBirdseyeCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftGhostPepperCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCarolinaReaperCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftTrinidadScorpionCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftNagaCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBhutJolokiaCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftAjiAmarilloCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftAjiPancaCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftRocotoCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftManzanoCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMirisolCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftGueroCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSantaFeCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftTabascoCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPequinCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftDeArbolCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftChileDeArbolCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftJaponesCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftTepinCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftChiltepinCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPiquinCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMirrasolCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCostenoCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMoritaCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftChipotleMecoCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPasillaDeOaxacaCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftGuajilloSecoCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftAnchoSecoCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMulatoSecoCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftNewMexicoCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftAnaheimCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftHungarianWaxCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBananaPepperCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCherryPepperCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPimentoCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPadronCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftShishitoCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCubanelleCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftItalianLongCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCornoDiToroCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftJimmyNardelloCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftFishPepperCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftAleppoCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftUrfaCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMarashCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBasilCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftOreganoCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftThymeCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftRosemaryCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSageCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMarjoramCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftTarragonCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftChervilCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftParsleyCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCilantroCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftDillCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftFennelCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftLovageCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSorrelCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBayCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftLemonBalmCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMintCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSpearmintCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPeppermintCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCatnipCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftLemonVerbenaCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSteviaCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBorageCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftAniseHyssopHerbCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSummerSavoryCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftWinterSavoryCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftHyssopCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftRueCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftWormwoodCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMugwortCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftYarrowHerbCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftChamomileCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftLavenderCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCalendulaCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftEchinaceaHerbCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftGoldensealCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftEchinaceaPurpureaCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftEchinaceaAngustifoliaCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftEchinaceaPallidaCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftConeflowerHerbCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBlackCohoshCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBlueCohoshCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftGinsengCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftAstragalusCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftLicoriceCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMarshmallowCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSlipperyElmCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftElderberryCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftHawthornCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftValerianHerbCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPassionflowerCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSkullcapHerbCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMotherwortCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftLemonBalmHerbCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftHolyBasilCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftTulsiCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftAshwagandhaCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftRhodiolaCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSchisandraCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftReishiCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMaitakeCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftShiitakeCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCordycepsCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftTurkeyTailCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftChagaCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftLionsManeCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftTremellaCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftAgaricusCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftEnokiCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftOysterMushroomCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftKingOysterCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPortobelloCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCreminiCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftButtonMushroomCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftChanterelleCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMorelCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPorciniCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMatsutakeCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftWoodEarCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCloudEarCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftHedgehogMushroomCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftLobsterMushroomCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftChickenOfWoodsCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftHenOfWoodsCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCauliflowerMushroomCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBeardedToothCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCoralMushroomCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPuffballCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftInkCapCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftShaggyManeCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftParasolCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftHoneyMushroomCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBlewitCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftRussulaCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMilkCapCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBoleteCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftTruffleCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCepCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftKingBoleteCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMorelCapCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBlackTruffleCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftWhiteTruffleCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBurgundyTruffleCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSummerTruffleCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPecanTruffleCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftOregonTruffleCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftDesertTruffleCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftWinterTruffleCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPennyBunCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBirchBoleteCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftLarchBoleteCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBayBoleteCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftRedBoleteCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftScarletBoleteCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftAspenBoleteCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPineBoleteCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftOakBoleteCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBeechBoleteCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftChestnutBoleteCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSlipperyJackCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftStickyBunCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSuillusCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftLeccinumCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftGyroporusCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftTylopilusCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftXerocomusCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBoletellusCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftButterBoleteCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMossCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftLichenCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftFernCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftClubmossCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSphagnumCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPeatMossCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftHaircapCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCushionMossCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSheetMossCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCarpetMossCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftRockMossCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftTreeMossCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftReindeerLichenCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBritishSoldierCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMapLichenCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftShieldLichenCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftDogLichenCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPixieCupCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftIcelandMossCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftUsneaCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBeardLichenCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftOldMansBeardCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftLungwortCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftTreeLungwortCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftOakmossCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCladoniaCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCupLichenCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftHornLichenCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPowderLichenCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCrustLichenCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftFolioseCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftFruticoseCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCrustoseCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSquamuloseCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftLeproseCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftGelatinousCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftJellyLichenCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCollemaCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPeltigeraCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftDogPeltCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftHypogymniaCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftParmeliaCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftXanthoriaCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSunburstCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCaloplacaCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftOrangeLichenCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftYellowLichenCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftGreenShieldCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftRuffleLichenCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftLaceLichenCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftScriptLichenCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftGraphisCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftOpegraphaCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftArthoniaCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftLetterLichenCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftHieroglyphCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBarkScriptCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftTreeScriptCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftInkLichenCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftScribbleCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftWhiskerLichenCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftEyelashLichenCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftHairLichenCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftThreadLichenCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCoralLichenCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftFingerLichenCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftTubeLichenCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftTrumpetLichenCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftFunnelLichenCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftGobletLichenCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftChaliceCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBowlLichenCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMatchstickCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftTorchLichenCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCandleLichenCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftWickLichenCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPowderhornCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBritishSoldierCapCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftRedCapLichenCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftScarletCupCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftStarLichenCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftRosetteLichenCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftDiscLichenCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftShieldCapCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBullseyeLichenCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftTargetLichenCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftRingLichenCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCoinLichenCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPennyLichenCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftButtonLichenCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMedalLichenCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBadgeLichenCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPlaqueLichenCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPatchLichenCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSpotLichenCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftDotLichenCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSpeckLichenCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftFleckLichenCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftDashLichenCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftStrokeLichenCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSmudgeLichenCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSmearLichenCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBlotchLichenCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftStainLichenCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBloomLichenCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftWashLichenCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftTintLichenCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftHueLichenCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPaleLichenCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftAshLichenCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftDustLichenCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftChalkLichenCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPebbleMossCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftStoneMossCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftWallMossCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftRoofMossCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBankMossCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftStreamMossCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSpringMossCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSeepMossCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBogMossCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftFenMossCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMarshMossCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMireMossCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftHeathMossCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMoorMossCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftAlpineMossCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftTundraMossCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftWoodlandMossCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftGladeMossCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftGroveMossCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftThicketMossCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftClearingMossCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCanopyMossCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftUnderstoryMossCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftForestFloorMossCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftLogMossCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftStumpMossCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftRootMossCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftTrunkMossCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBranchMossCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftLimbMossCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftTwigMossCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBarkMossCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftHaircapMossCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSphagnumMossCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMatMossCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPillowMossCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftTuftMossCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftLedgeMossCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCliffMossCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftTrailMossCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftPathMossCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftDitchMossCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSwaleMossCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftHollowMossCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftKnollMossCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftRidgeMossCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSlopeMossCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftTerraceMossCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftGladeFernCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftWoodFernCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftLadyFernCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMaidenFernCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBrackenFernCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSwordFernCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftChristmasFernCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSensitiveFernCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftCinnamonFernCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftInterruptedFernCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftOstrichFernCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftRoyalFernCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftBeechFernCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftOakFernCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMarshFernCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftChainFernCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftTreeClubmossCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftSpikeMossCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftHorsetailCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftScouringRushCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftLiverwortCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftThallusCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftMarchantiaCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftRicciaCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftHornwortCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftAnthocerosCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftQuillwortCrestLook3D.applyAll(on: ranchRoot)
        HorseTalesSoftIsoetesCrestLook3D.applyAll(on: ranchRoot)
        attachCharacterRim(to: horse)
        polishCharacterMaterials(on: horse)
        ensureContactAO(under: horse)
        if let rider {
            polishCharacterMaterials(on: rider)
            polishRiderFabric(on: rider)
        }
        for w in wilds {
            polishCharacterMaterials(on: w)
            ensureContactAO(under: w, width: 1.6, length: 2.4)
            attachCharacterRim(to: w)
        }
        refreshSkyDome(in: ranchRoot)
    }

    /// Day/night: keep HT cool-shadow day look; dim key at night without muddy green fog.
    static func syncDayNight(scene: SCNScene, nightBlend: CGFloat) {
        let t = max(0, min(1, nightBlend))
        if let sun = scene.rootNode.childNode(withName: "sunKey", recursively: true) {
            sun.light?.intensity = 780 * (1.0 - t * 0.78)
            sun.light?.color = t < 0.45
                ? RanchPalette.htSunKey
                : UIColor(red: 0.55, green: 0.62, blue: 0.95, alpha: 1)
        }
        if let fill = scene.rootNode.childNode(withName: "htAmbientFill", recursively: true) {
            fill.light?.intensity = 560 * (1.0 - t * 0.35) + 120 * t
            fill.light?.color = t < 0.5
                ? RanchPalette.htSkyFill
                : UIColor(red: 0.22, green: 0.28, blue: 0.48, alpha: 1)
        }
        if let rim = scene.rootNode.childNode(withName: "htSkyRim", recursively: true) {
            rim.light?.intensity = 340 * (1.0 - t * 0.5) + 80 * t
        }
        if let bounce = scene.rootNode.childNode(withName: "htMeadowBounce", recursively: true) {
            bounce.light?.intensity = 420 * (1.0 - t)
        }
        let dayFog = RanchPalette.htHaze
        let nightFog = UIColor(red: 0.10, green: 0.12, blue: 0.22, alpha: 1)
        scene.fogColor = blend(dayFog, nightFog, t: t * 0.85)
        scene.fogStartDistance = CGFloat(85 - t * 25)
        scene.fogEndDistance = CGFloat(210 - t * 60)
        scene.lightingEnvironment.intensity = 0.32 * (1.0 - t * 0.55) + 0.08
    }

    /// Weathered wood rails — ranch neutrals, hand-hewn read (not plastic beige).
    static func polishFenceAndWood(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            let name = (node.name ?? "").lowercased()
            guard name.contains("fence") || name.contains("rail") || name.contains("post")
                || name.contains("gate") || name.contains("stile") || name.contains("hitch") else { return }
            guard let geo = node.geometry else { return }
            for mat in geo.materials {
                mat.lightingModel = .physicallyBased
                if mat.diffuse.contents is UIColor || mat.diffuse.contents == nil {
                    mat.diffuse.contents = TextureFactory3D.wood
                    mat.multiply.contents = RanchPalette.woodLight
                }
                mat.roughness.contents = NSNumber(value: 0.80)
                mat.metalness.contents = NSNumber(value: 0.015)
            }
        }
    }

    static func polishBarnAndRoof(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            let name = (node.name ?? "").lowercased()
            guard let geo = node.geometry else { return }
            for mat in geo.materials {
                if name.contains("barn") || name.contains("siding") {
                    mat.diffuse.contents = TextureFactory3D.barnSiding
                    mat.multiply.contents = RanchPalette.terracotta
                    mat.roughness.contents = NSNumber(value: 0.74)
                    mat.metalness.contents = NSNumber(value: 0.02)
                }
                if name.contains("shingle") || name.contains("roof") {
                    mat.diffuse.contents = TextureFactory3D.shingles
                    mat.roughness.contents = NSNumber(value: 0.88)
                }
            }
        }
    }

    /// Soft white meadow flowers + chunky rocks near pasture — HT charm accents (not prototype blobs).
    static func scatterMeadowAccents(on root: SCNNode) {
        if root.childNode(withName: "htMeadowAccents", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htMeadowAccents"
        let pasture = WorldCoords3D.place(.pasture)
        let flowerMat = Materials3D.matte(UIColor(red: 0.96, green: 0.96, blue: 0.94, alpha: 1), roughness: 0.95)
        let centers: [(Float, Float)] = [
            (2.4, 1.8), (-3.1, 2.2), (4.2, -1.4), (-1.6, -3.5), (0.8, 4.0),
            (5.5, 0.6), (-4.8, -0.8), (3.3, 3.6), (-2.9, 4.1), (1.2, -4.6),
            (-5.2, 2.8), (4.7, -3.2), (-0.4, 5.2), (2.1, -5.0), (-3.6, -2.4),
        ]
        for (i, (dx, dz)) in centers.enumerated() {
            let tuft = SCNNode()
            tuft.position = SCNVector3(pasture.x + dx, 0.02, pasture.z + dz)
            for k in 0..<5 {
                let petal = SCNNode(geometry: SCNSphere(radius: 0.035))
                (petal.geometry as? SCNSphere)?.segmentCount = 10
                petal.geometry?.firstMaterial = flowerMat
                let a = Float(k) / 5 * .pi * 2
                petal.position = SCNVector3(cos(a) * 0.04, 0.02, sin(a) * 0.04)
                petal.scale = SCNVector3(1, 0.45, 1)
                tuft.addChildNode(petal)
            }
            group.addChildNode(tuft)
            if i % 3 == 0 {
                let rock = GeometryKit3D.chunkyRock(
                    radius: CGFloat(0.18 + Float(i % 4) * 0.04),
                    squashY: 0.55,
                    stretchZ: 1.2
                )
                rock.position = SCNVector3(pasture.x + dx * 0.7, 0.05, pasture.z + dz * 0.7)
                rock.eulerAngles.y = Float(i) * 0.7
                group.addChildNode(rock)
            }
        }
        root.addChildNode(group)
    }

    /// Tree trunks → bark albedo; canopy → saturated HT foliage multiply.
    static func polishTreesAndBark(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            let name = (node.name ?? "").lowercased()
            guard name.contains("tree") || name.contains("trunk") || name.contains("canopy")
                || name.contains("orchard") || name.contains("pine") || name.contains("forest") else { return }
            guard let geo = node.geometry else { return }
            for mat in geo.materials {
                if name.contains("trunk") || name.contains("bark") || name.contains("log") {
                    mat.diffuse.contents = TextureFactory3D.bark
                    mat.multiply.contents = RanchPalette.bark
                    mat.roughness.contents = NSNumber(value: 0.92)
                    mat.metalness.contents = NSNumber(value: 0.0)
                    mat.lightingModel = .lambert
                } else {
                    mat.lightingModel = .lambert
                    mat.metalness.contents = NSNumber(value: 0.0)
                    mat.roughness.contents = NSNumber(value: 0.95)
                    if mat.multiply.contents == nil {
                        mat.multiply.contents = RanchPalette.htFoliageMultiply
                    }
                }
            }
        }
    }

    /// Contained water only — bright HT stream blue + soft foam cards (never green ground).
    static func polishWaterBodies(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            let name = (node.name ?? "").lowercased()
            guard name.contains("water") || name.contains("pond") || name.contains("stream")
                || name.contains("fountain") || name.contains("trough") else { return }
            guard let geo = node.geometry else { return }
            for mat in geo.materials {
                if name.contains("trough") {
                    // Trough water stays contained — slight blue, matte bowl elsewhere
                    if name.contains("fill") || name.contains("liquid") {
                        mat.diffuse.contents = RanchPalette.water
                        mat.roughness.contents = NSNumber(value: 0.2)
                        mat.metalness.contents = NSNumber(value: 0.3)
                        mat.transparency = 0.65
                    }
                } else {
                    mat.diffuse.contents = RanchPalette.water
                    mat.roughness.contents = NSNumber(value: 0.16)
                    mat.metalness.contents = NSNumber(value: 0.38)
                    mat.transparency = 0.70
                    mat.lightingModel = .physicallyBased
                }
            }
        }
        if root.childNode(withName: "htWaterFoam", recursively: false) == nil {
            let foamGroup = SCNNode()
            foamGroup.name = "htWaterFoam"
            let well = WorldCoords3D.place(.well)
            let foamMat = SCNMaterial()
            foamMat.lightingModel = .constant
            foamMat.diffuse.contents = TextureFactory3D.waterFoam
            foamMat.transparent.contents = TextureFactory3D.waterFoam
            foamMat.transparencyMode = .aOne
            foamMat.writesToDepthBuffer = false
            for i in 0..<8 {
                let card = SCNNode(geometry: SCNPlane(width: 0.55, height: 0.35))
                card.geometry?.firstMaterial = foamMat
                card.eulerAngles.x = -.pi / 2
                let a = Float(i) / 8 * .pi * 2
                card.position = SCNVector3(well.x + 3.2 + cos(a) * 1.1, 0.04, well.z - 1.8 + sin(a) * 0.7)
                card.renderingOrder = 2
                foamGroup.addChildNode(card)
            }
            root.addChildNode(foamGroup)
        }
    }

    /// Soft cool rim under characters — separates silhouette without black outlines.
    static func attachCharacterRim(to character: SCNNode) {
        if character.childNode(withName: "htCharRim", recursively: false) != nil { return }
        let rim = SCNNode()
        rim.name = "htCharRim"
        rim.light = SCNLight()
        rim.light?.type = .directional
        rim.light?.color = RanchPalette.htRim
        rim.light?.intensity = 220
        rim.light?.castsShadow = false
        rim.eulerAngles = SCNVector3(0.15, .pi * 0.85, 0)
        character.addChildNode(rim)
    }

    /// Soft dirt path stamps house→barn / trail hubs — dry ranch path, never green water.
    static func scatterTrailAccents(on root: SCNNode) {
        if root.childNode(withName: "htTrailAccents", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htTrailAccents"
        let mat = SCNMaterial()
        mat.lightingModel = .constant
        mat.diffuse.contents = TextureFactory3D.pathRibbon
        mat.transparent.contents = TextureFactory3D.pathRibbon
        mat.transparencyMode = .aOne
        mat.writesToDepthBuffer = false
        let hubs: [WorldPlace] = [.house, .barn, .pasture, .townPlaza, .well, .washRack, .gardenPlots]
        for place in hubs {
            let p = WorldCoords3D.place(place)
            for i in 0..<4 {
                let stamp = SCNNode(geometry: SCNPlane(width: 2.4, height: 1.4))
                stamp.geometry?.firstMaterial = mat
                stamp.eulerAngles.x = -.pi / 2
                stamp.eulerAngles.y = Float(i) * 0.4
                stamp.position = SCNVector3(p.x + Float(i) * 0.9 - 1.2, 0.018, p.z + Float(i % 2) * 0.35)
                stamp.renderingOrder = -1
                group.addChildNode(stamp)
            }
        }
        // Soft path links house → barn
        let a = WorldCoords3D.place(.house)
        let b = WorldCoords3D.place(.barn)
        for t in stride(from: Float(0.1), through: 0.9, by: 0.12) {
            let stamp = SCNNode(geometry: SCNPlane(width: 2.2, height: 1.2))
            stamp.geometry?.firstMaterial = mat
            stamp.eulerAngles.x = -.pi / 2
            stamp.position = SCNVector3(a.x + (b.x - a.x) * t, 0.016, a.z + (b.z - a.z) * t)
            stamp.renderingOrder = -1
            group.addChildNode(stamp)
        }
        root.addChildNode(group)
    }

    /// Town plaza planters — chunky charming HT bushes, ranch neutrals pots.
    static func scatterTownPlanters(on root: SCNNode) {
        if root.childNode(withName: "htTownPlanters", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htTownPlanters"
        let plaza = WorldCoords3D.place(.townPlaza)
        let potMat = Materials3D.matte(UIColor(red: 0.55, green: 0.38, blue: 0.28, alpha: 1), roughness: 0.9)
        let offsets: [(Float, Float)] = [
            (3.2, 2.4), (-3.4, 2.1), (3.0, -2.6), (-2.8, -2.8),
            (5.0, 0.2), (-5.1, -0.4), (0.4, 4.6), (-0.6, -4.8),
        ]
        for (dx, dz) in offsets {
            let pot = SCNNode(geometry: SCNCylinder(radius: 0.28, height: 0.42))
            pot.geometry?.firstMaterial = potMat
            pot.position = SCNVector3(plaza.x + dx, 0.21, plaza.z + dz)
            pot.castsShadow = true
            let bush = GeometryKit3D.foliagePuff(radius: 0.38, material: Materials3D.foliage(RanchPalette.meadowLit))
            bush.position = SCNVector3(0, 0.32, 0)
            pot.addChildNode(bush)
            group.addChildNode(pot)
        }
        root.addChildNode(group)
    }

    /// Distant hill soft cool-blue atmospheric multiply — world-map-render haze cue.
    static func tintDistantHills(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            let name = (node.name ?? "").lowercased()
            guard name.contains("hill") || name.contains("distant") || name.contains("ridge") else { return }
            guard let geo = node.geometry else { return }
            for mat in geo.materials {
                mat.lightingModel = .lambert
                mat.multiply.contents = UIColor(red: 0.72, green: 0.86, blue: 0.78, alpha: 1)
                mat.roughness.contents = NSNumber(value: 0.98)
                mat.metalness.contents = NSNumber(value: 0.0)
            }
        }
    }

    /// Soft painterly cloud cards aloft — HT sky read without hard mesh spheres.
    static func scatterSoftClouds(on root: SCNNode) {
        if root.childNode(withName: "htSoftClouds", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSoftClouds"
        let mat = Materials3D.cloudBillboard()
        let slots: [(Float, Float, Float, Float)] = [
            (18, 42, -12, 14), (-22, 38, 16, 12), (8, 48, 28, 16),
            (-10, 44, -30, 13), (32, 40, 8, 11), (-34, 46, -6, 15),
            (4, 52, 4, 18), (24, 36, -28, 10), (-18, 50, 22, 14),
        ]
        for (x, y, z, w) in slots {
            let card = SCNNode(geometry: SCNPlane(width: CGFloat(w), height: CGFloat(w * 0.45)))
            card.geometry?.firstMaterial = mat
            card.position = SCNVector3(x, y, z)
            card.constraints = [SCNBillboardConstraint()]
            card.castsShadow = false
            card.renderingOrder = -5
            group.addChildNode(card)
        }
        root.addChildNode(group)
    }

    /// Rider clothes → soft fabric / plaid maps (ranch neutrals — never pink).
    static func polishRiderFabric(on rider: SCNNode) {
        rider.enumerateChildNodes { node, _ in
            let name = (node.name ?? "").lowercased()
            guard let geo = node.geometry else { return }
            for mat in geo.materials {
                if name.contains("shirt") || name.contains("plaid") || name.contains("jacket") || name.contains("torso") {
                    mat.roughness.contents = NSNumber(value: 0.78)
                    mat.metalness.contents = NSNumber(value: 0.0)
                    if mat.diffuse.contents is UIColor {
                        // Prefer soft fabric noise when no authored map
                        if let color = mat.diffuse.contents as? UIColor {
                            mat.diffuse.contents = TextureFactory3D.fabricNoise(base: color)
                            mat.multiply.contents = color
                        }
                    }
                }
                if name.contains("pants") || name.contains("jean") || name.contains("jod") || name.contains("breech") {
                    mat.roughness.contents = NSNumber(value: 0.82)
                    mat.metalness.contents = NSNumber(value: 0.0)
                }
                if name.contains("boot") || name.contains("shoe") {
                    mat.diffuse.contents = TextureFactory3D.leather
                    mat.multiply.contents = UIColor(red: 0.32, green: 0.20, blue: 0.12, alpha: 1)
                    mat.roughness.contents = NSNumber(value: 0.7)
                }
                if name.contains("hair") || name.contains("fringe") || name.contains("pony") {
                    mat.roughness.contents = NSNumber(value: 0.8)
                    mat.lightingModel = .lambert
                    mat.isDoubleSided = true
                }
            }
        }
    }

    /// Optional western/english tack overlay materials when densify leaves seat bare.
    static func ensureTackMaterials(on horse: SCNNode, english: Bool = true) {
        horse.enumerateChildNodes { node, _ in
            let name = (node.name ?? "").lowercased()
            guard let geo = node.geometry else { return }
            if name.contains("saddle") || name.contains("seat") || name.contains("leather") {
                for mat in geo.materials {
                    mat.diffuse.contents = TextureFactory3D.leather
                    mat.multiply.contents = UIColor(red: 0.36, green: 0.24, blue: 0.14, alpha: 1)
                    mat.roughness.contents = NSNumber(value: 0.74)
                    mat.metalness.contents = NSNumber(value: 0.03)
                }
            }
            if name.contains("pad") || name.contains("blanket") {
                for mat in geo.materials {
                    if english {
                        mat.diffuse.contents = TextureFactory3D.saddlePadQuilt
                    } else {
                        mat.diffuse.contents = TextureFactory3D.westernBlanket
                    }
                    mat.roughness.contents = NSNumber(value: 0.88)
                    mat.metalness.contents = NSNumber(value: 0.0)
                }
            }
        }
    }

    private static func blend(_ a: UIColor, _ b: UIColor, t: CGFloat) -> UIColor {
        var r1: CGFloat = 0, g1: CGFloat = 0, b1: CGFloat = 0, a1: CGFloat = 0
        var r2: CGFloat = 0, g2: CGFloat = 0, b2: CGFloat = 0, a2: CGFloat = 0
        a.getRed(&r1, green: &g1, blue: &b1, alpha: &a1)
        b.getRed(&r2, green: &g2, blue: &b2, alpha: &a2)
        return UIColor(
            red: r1 + (r2 - r1) * t,
            green: g1 + (g2 - g1) * t,
            blue: b1 + (b2 - b1) * t,
            alpha: 1
        )
    }

    private static func refreshSkyDome(in root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let sphere = node.geometry as? SCNSphere, sphere.radius > 100 else { return }
            let mat = SCNMaterial()
            mat.diffuse.contents = TextureFactory3D.sky
            mat.lightingModel = .constant
            mat.isDoubleSided = true
            mat.cullMode = .front
            node.geometry?.firstMaterial = mat
        }
    }

    private static func ensureNamedLight(
        in scene: SCNScene,
        name: String,
        type: SCNLight.LightType,
        color: UIColor,
        intensity: CGFloat,
        euler: SCNVector3? = nil
    ) {
        if let existing = scene.rootNode.childNode(withName: name, recursively: true) {
            existing.light?.color = color
            existing.light?.intensity = intensity
            if let euler { existing.eulerAngles = euler }
            return
        }
        let node = SCNNode()
        node.name = name
        node.light = SCNLight()
        node.light?.type = type
        node.light?.color = color
        node.light?.intensity = intensity
        if let euler { node.eulerAngles = euler }
        scene.rootNode.addChildNode(node)
    }
}
