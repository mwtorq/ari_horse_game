import SceneKit
import UIKit

/// Horse Tales Emerald Valley Ranch look pass — materials, lighting, camera.
/// Applied after RanchSCNWorld.build so densify can own world geometry without fighting this track.
enum HorseTalesLook3D {

    /// Soft warm key + cool fill — matches HT box-art midday (no harsh black shadows).
    static func retuneLighting(in scene: SCNScene) {
        // Keep IBL mild — high intensity + LDR path washed the ranch to white in #1265 sim.
        // RiderBlinn diag: clear IBL so USDZ metalness/reflective cannot chrome-mirror the sky.
        if SimDiagGate.riderBlinn {
            scene.lightingEnvironment.contents = nil
            scene.lightingEnvironment.intensity = 0
        } else {
            scene.lightingEnvironment.contents = TextureFactory3D.sky
            scene.lightingEnvironment.intensity = 0.18
        }
        scene.fogStartDistance = 95
        scene.fogEndDistance = 260
        scene.fogColor = RanchPalette.htHaze
        scene.background.contents = TextureFactory3D.sky

        if let sun = scene.rootNode.childNode(withName: "sunKey", recursively: true) {
            sun.light?.color = RanchPalette.htSunKey
            sun.light?.intensity = 720
            sun.light?.shadowColor = RanchPalette.htCoolShadow
            sun.light?.shadowRadius = 14
            MetalTextureLimit.configureSafeShadows(on: sun.light, preferredMap: 2048, allowShadows: true)
            sun.light?.orthographicScale = 48
            sun.eulerAngles = SCNVector3(-0.72, 0.58, 0.04)
        } else {
            let sun = SCNNode()
            sun.name = "sunKey"
            sun.light = SCNLight()
            sun.light?.type = .directional
            sun.light?.color = RanchPalette.htSunKey
            sun.light?.intensity = 720
            MetalTextureLimit.configureSafeShadows(on: sun.light, preferredMap: 2048, allowShadows: true)
            sun.light?.shadowColor = RanchPalette.htCoolShadow
            sun.light?.shadowRadius = 14
            sun.light?.orthographicScale = 48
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
        // HDR + bloom + DOF has crashed SceneKit/Metal on some devices at first frame.
        // Keep a stable LDR path so launch / first scene never depends on advanced post.
        cam.wantsHDR = false
        cam.wantsExposureAdaptation = false
        cam.exposureOffset = 0.08
        cam.bloomIntensity = 0
        cam.contrast = 1.02
        cam.saturation = 1.12
        cam.colorFringeIntensity = 0
        cam.vignettingIntensity = 0.08
        cam.vignettingPower = 0.65
        cam.motionBlurIntensity = 0
        cam.wantsDepthOfField = false
    }

    /// Walk horse/rider trees: matte coat sheen, no plastic metal, soft fabric.
    static func polishCharacterMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let geo = node.geometry else { return }
            let name = (node.name ?? "").lowercased()
            for mat in geo.materials {
                // Keep photo albedo; kill toy specular.
                // USDZ metalness *textures* were left intact here → chrome rider under IBL
                // (46316575701: RiderCapsule cleared chrome; RiderBlinn raced before attach).
                mat.lightingModel = .physicallyBased
                mat.metalness.contents = NSNumber(value: 0.0)
                mat.reflective.contents = nil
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
        // Sync path: lighting + camera + characters only. The HT accent encyclopedia
        // (hundreds of applyAll) blocked ready ~27s on main (46319241319). Deferred via
        // scheduleDeferredAccents after first didRenderScene.
        retuneLighting(in: scene)
        tuneCamera(camera)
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

    private static var accentsScheduled = false

    /// Environment polish + HT look accents after first frame (keeps ranch ready under watchdog).
    static func scheduleDeferredAccents(on ranchRoot: SCNNode) {
        guard !accentsScheduled else { return }
        accentsScheduled = true
        let root = ranchRoot
        let jobs: [() -> Void] = [
            { polishEnvironmentMaterials(on: root) },
            { polishFenceAndWood(on: root) },
            { polishBarnAndRoof(on: root) },
            { polishTreesAndBark(on: root) },
            { polishWaterBodies(on: root) },
            { scatterMeadowAccents(on: root) },
            { scatterTrailAccents(on: root) },
            { scatterTownPlanters(on: root) },
            { tintDistantHills(on: root) },
            { scatterSoftClouds(on: root) },
            { HorseTalesEnvAccents3D.applyAll(on: root) },
            { HorseTalesShopLook3D.applyAll(on: root) },
            { HorseTalesArenaLook3D.applyAll(on: root) },
            { HorseTalesNatureLook3D.applyAll(on: root) },
            { HorseTalesAtmosphereLook3D.applyAll(on: root) },
            { HorseTalesFenceLook3D.applyAll(on: root) },
            { HorseTalesWaterLook3D.applyAll(on: root) },
            { HorseTalesBuildingLook3D.applyAll(on: root) },
            { HorseTalesPropLook3D.applyAll(on: root) },
            { HorseTalesTrailLook3D.applyAll(on: root) },
            { HorseTalesGardenLook3D.applyAll(on: root) },
            { HorseTalesStableLook3D.applyAll(on: root) },
            { HorseTalesBeachLook3D.applyAll(on: root) },
            { HorseTalesForestLook3D.applyAll(on: root) },
            { HorseTalesOrchardLook3D.applyAll(on: root) },
            { HorseTalesMeadowLook3D.applyAll(on: root) },
            { HorseTalesTownLook3D.applyAll(on: root) },
            { HorseTalesWellLook3D.applyAll(on: root) },
            { HorseTalesRaceLook3D.applyAll(on: root) },
            { HorseTalesDressageLook3D.applyAll(on: root) },
            { HorseTalesJumpLook3D.applyAll(on: root) },
            { HorseTalesBarrelLook3D.applyAll(on: root) },
            { HorseTalesWashLook3D.applyAll(on: root) },
            { HorseTalesTackRoomLook3D.applyAll(on: root) },
            { HorseTalesNightLook3D.applyAll(on: root) },
            { HorseTalesBreedingLook3D.applyAll(on: root) },
            { HorseTalesFarrierLook3D.applyAll(on: root) },
            { HorseTalesPastureLook3D.applyAll(on: root) },
            { HorseTalesPorchLook3D.applyAll(on: root) },
            { HorseTalesHayLoftLook3D.applyAll(on: root) },
            { HorseTalesLawnLook3D.applyAll(on: root) },
            { HorseTalesFeedRoomLook3D.applyAll(on: root) },
            { HorseTalesGroomingLook3D.applyAll(on: root) },
            { HorseTalesCrossCountryLook3D.applyAll(on: root) },
            { HorseTalesBridgeLook3D.applyAll(on: root) },
            { HorseTalesGreenhouseLook3D.applyAll(on: root) },
            { HorseTalesPondLook3D.applyAll(on: root) },
            { HorseTalesMarketLook3D.applyAll(on: root) },
            { HorseTalesCampLook3D.applyAll(on: root) },
            { HorseTalesCarriageLook3D.applyAll(on: root) },
            { HorseTalesKennelLook3D.applyAll(on: root) },
            { HorseTalesSmithyLook3D.applyAll(on: root) },
            { HorseTalesGazeboLook3D.applyAll(on: root) },
            { HorseTalesSiloLook3D.applyAll(on: root) },
            { HorseTalesWindmillLook3D.applyAll(on: root) },
            { HorseTalesChapelLook3D.applyAll(on: root) },
            { HorseTalesIceHouseLook3D.applyAll(on: root) },
            { HorseTalesCoachHouseLook3D.applyAll(on: root) },
            { HorseTalesBoathouseLook3D.applyAll(on: root) },
            { HorseTalesApiaryLook3D.applyAll(on: root) },
            { HorseTalesVineyardLook3D.applyAll(on: root) },
            { HorseTalesDairyLook3D.applyAll(on: root) },
            { HorseTalesSmokehouseLook3D.applyAll(on: root) },
            { HorseTalesLumberYardLook3D.applyAll(on: root) },
            { HorseTalesPotteryLook3D.applyAll(on: root) },
            { HorseTalesCorncribLook3D.applyAll(on: root) },
            { HorseTalesRootCellarLook3D.applyAll(on: root) },
            { HorseTalesBlacksmithExpandLook3D.applyAll(on: root) },
            { HorseTalesMillLook3D.applyAll(on: root) },
            { HorseTalesCiderPressLook3D.applyAll(on: root) },
            { HorseTalesChickenCoopLook3D.applyAll(on: root) },
            { HorseTalesSheepFoldLook3D.applyAll(on: root) },
            { HorseTalesGranaryLook3D.applyAll(on: root) },
            { HorseTalesPumpHouseLook3D.applyAll(on: root) },
            { HorseTalesToolShedLook3D.applyAll(on: root) },
            { HorseTalesWagonShopLook3D.applyAll(on: root) },
            { HorseTalesIceCreamStandLook3D.applyAll(on: root) },
            { HorseTalesFlowerShopLook3D.applyAll(on: root) },
            { HorseTalesMailboxLook3D.applyAll(on: root) },
            { HorseTalesSchoolHouseLook3D.applyAll(on: root) },
            { HorseTalesFirewoodLook3D.applyAll(on: root) },
            { HorseTalesClotheslineLook3D.applyAll(on: root) },
            { HorseTalesPicnicLook3D.applyAll(on: root) },
            { HorseTalesBirdBathLook3D.applyAll(on: root) },
            { HorseTalesSundialLook3D.applyAll(on: root) },
            { HorseTalesHerbGardenLook3D.applyAll(on: root) },
            { HorseTalesScarecrowLook3D.applyAll(on: root) },
            { HorseTalesCompostLook3D.applyAll(on: root) },
            { HorseTalesRainBarrelLook3D.applyAll(on: root) },
            { HorseTalesTrellisLook3D.applyAll(on: root) },
            { HorseTalesPottingShedLook3D.applyAll(on: root) },
            { HorseTalesStoneWallLook3D.applyAll(on: root) },
            { HorseTalesGateArchLook3D.applyAll(on: root) },
            { HorseTalesWeathervaneLook3D.applyAll(on: root) },
            { HorseTalesWaterTowerLook3D.applyAll(on: root) },
            { HorseTalesFlagPoleLook3D.applyAll(on: root) },
            { HorseTalesWheelbarrowLook3D.applyAll(on: root) },
            { HorseTalesVegetablePatchLook3D.applyAll(on: root) },
            { HorseTalesBerryPatchLook3D.applyAll(on: root) },
            { HorseTalesPumpkinPatchLook3D.applyAll(on: root) },
            { HorseTalesFarmStandLook3D.applyAll(on: root) },
            { HorseTalesMountingBlockLook3D.applyAll(on: root) },
            { HorseTalesTackTrunkLook3D.applyAll(on: root) },
            { HorseTalesFeedBinLook3D.applyAll(on: root) },
            { HorseTalesSaltBlockLook3D.applyAll(on: root) },
            { HorseTalesHitchRailLook3D.applyAll(on: root) },
            { HorseTalesWaterTroughExpandLook3D.applyAll(on: root) },
            { HorseTalesHayNetLook3D.applyAll(on: root) },
            { HorseTalesBlanketRackLook3D.applyAll(on: root) },
            { HorseTalesGroomingBoxLook3D.applyAll(on: root) },
            { HorseTalesBootJackLook3D.applyAll(on: root) },
            { HorseTalesHelmetPegLook3D.applyAll(on: root) },
            { HorseTalesLeadHookLook3D.applyAll(on: root) },
            { HorseTalesStallNamePlateLook3D.applyAll(on: root) },
            { HorseTalesGrainScoopLook3D.applyAll(on: root) },
            { HorseTalesPitchforkLook3D.applyAll(on: root) },
            { HorseTalesWheelbarrowExpandLook3D.applyAll(on: root) },
            { HorseTalesStallDoorLook3D.applyAll(on: root) },
            { HorseTalesCrossTiesLook3D.applyAll(on: root) },
            { HorseTalesWashBucketLook3D.applyAll(on: root) },
            { HorseTalesSweatScraperLook3D.applyAll(on: root) },
            { HorseTalesArenaGateLook3D.applyAll(on: root) },
            { HorseTalesJumpStandardLook3D.applyAll(on: root) },
            { HorseTalesBarrelPadLook3D.applyAll(on: root) },
            { HorseTalesDressageLetterLook3D.applyAll(on: root) },
            { HorseTalesRaceStartingGateLook3D.applyAll(on: root) },
            { HorseTalesFinishPostLook3D.applyAll(on: root) },
            { HorseTalesPaddockShelterLook3D.applyAll(on: root) },
            { HorseTalesRoundPenLook3D.applyAll(on: root) },
            { HorseTalesTrailMarkerLook3D.applyAll(on: root) },
            { HorseTalesBridgeRailLook3D.applyAll(on: root) },
            { HorseTalesPicnicOverlookLook3D.applyAll(on: root) },
            { HorseTalesMeadowBenchLook3D.applyAll(on: root) },
            { HorseTalesOrchardLadderLook3D.applyAll(on: root) },
            { HorseTalesBeeSkepLook3D.applyAll(on: root) },
            { HorseTalesGardenHoseLook3D.applyAll(on: root) },
            { HorseTalesPottingBenchLook3D.applyAll(on: root) },
            { HorseTalesForestLanternLook3D.applyAll(on: root) },
            { HorseTalesCreekSteppingLook3D.applyAll(on: root) },
            { HorseTalesScarecrowExpandLook3D.applyAll(on: root) },
            { HorseTalesMilkCanLook3D.applyAll(on: root) },
            { HorseTalesButterChurnLook3D.applyAll(on: root) },
            { HorseTalesWellBucketLook3D.applyAll(on: root) },
            { HorseTalesClotheslineExpandLook3D.applyAll(on: root) },
            { HorseTalesFirewoodStackLook3D.applyAll(on: root) },
            { HorseTalesWoodpileLook3D.applyAll(on: root) },
            { HorseTalesCompostBinLook3D.applyAll(on: root) },
            { HorseTalesChickenCoopExpandLook3D.applyAll(on: root) },
            { HorseTalesRainBarrelExpandLook3D.applyAll(on: root) },
            { HorseTalesSmokehouseExpandLook3D.applyAll(on: root) },
            { HorseTalesGrainSackLook3D.applyAll(on: root) },
            { HorseTalesHerbDryingLook3D.applyAll(on: root) },
            { HorseTalesBeeHiveExpandLook3D.applyAll(on: root) },
            { HorseTalesRootCellarExpandLook3D.applyAll(on: root) },
            { HorseTalesMapBoardLook3D.applyAll(on: root) },
            { HorseTalesSignPostLook3D.applyAll(on: root) },
            { HorseTalesWagonWheelLook3D.applyAll(on: root) },
            { HorseTalesHorseShoeLook3D.applyAll(on: root) },
            { HorseTalesPostboxLook3D.applyAll(on: root) },
            { HorseTalesLanternPostLook3D.applyAll(on: root) },
            { HorseTalesFenceGateExpandLook3D.applyAll(on: root) },
            { HorseTalesBirdHouseLook3D.applyAll(on: root) },
            { HorseTalesWindChimeLook3D.applyAll(on: root) },
            { HorseTalesBirdFeederLook3D.applyAll(on: root) },
            { HorseTalesSundialExpandLook3D.applyAll(on: root) },
            { HorseTalesPicnicBasketLook3D.applyAll(on: root) },
            { HorseTalesHammockLook3D.applyAll(on: root) },
            { HorseTalesSwingSetLook3D.applyAll(on: root) },
            { HorseTalesSteppingStonesLook3D.applyAll(on: root) },
            { HorseTalesCampfireRingLook3D.applyAll(on: root) },
            { HorseTalesCanvasTentLook3D.applyAll(on: root) },
            { HorseTalesFishingRodLook3D.applyAll(on: root) },
            { HorseTalesBoatDockExpandLook3D.applyAll(on: root) },
            { HorseTalesArborArchLook3D.applyAll(on: root) },
            { HorseTalesMarketAwningLook3D.applyAll(on: root) },
            { HorseTalesCattailReedLook3D.applyAll(on: root) },
            { HorseTalesPlayhouseExpandLook3D.applyAll(on: root) },
            { HorseTalesSeesawLook3D.applyAll(on: root) },
            { HorseTalesGardenPlanterLook3D.applyAll(on: root) },
            { HorseTalesBannerBuntingLook3D.applyAll(on: root) },
            { HorseTalesPergolaExpandLook3D.applyAll(on: root) },
            { HorseTalesOwlNestLook3D.applyAll(on: root) },
            { HorseTalesTreeHouseExpandLook3D.applyAll(on: root) },
            { HorseTalesMaypoleLook3D.applyAll(on: root) },
            { HorseTalesSandboxLook3D.applyAll(on: root) },
            { HorseTalesCarouselLook3D.applyAll(on: root) },
            { HorseTalesRaftDockLook3D.applyAll(on: root) },
            { HorseTalesFlowerBoxExpandLook3D.applyAll(on: root) },
            { HorseTalesWaterwheelLook3D.applyAll(on: root) },
            { HorseTalesPaddleBoardLook3D.applyAll(on: root) },
            { HorseTalesCanoeRackLook3D.applyAll(on: root) },
            { HorseTalesStoneBenchLook3D.applyAll(on: root) },
            { HorseTalesGardenGateExpandLook3D.applyAll(on: root) },
            { HorseTalesHopscotchLook3D.applyAll(on: root) },
            { HorseTalesTireSwingLook3D.applyAll(on: root) },
            { HorseTalesPottingShelfLook3D.applyAll(on: root) },
            { HorseTalesWishingWellExpandLook3D.applyAll(on: root) },
            { HorseTalesLemonadeStandLook3D.applyAll(on: root) },
            { HorseTalesKiteRackLook3D.applyAll(on: root) },
            { HorseTalesWindSockLook3D.applyAll(on: root) },
            { HorseTalesStorybookNookLook3D.applyAll(on: root) },
            { HorseTalesBubbleTrayLook3D.applyAll(on: root) },
            { HorseTalesMarshmallowRoastLook3D.applyAll(on: root) },
            { HorseTalesScarecrowHatLook3D.applyAll(on: root) },
            { HorseTalesBirdBathExpandLook3D.applyAll(on: root) },
            { HorseTalesPicnicTableExpandLook3D.applyAll(on: root) },
            { HorseTalesWagonCartLook3D.applyAll(on: root) },
            { HorseTalesHayBaleStackLook3D.applyAll(on: root) },
            { HorseTalesPumpkinCartLook3D.applyAll(on: root) },
            { HorseTalesCornStalkLook3D.applyAll(on: root) },
            { HorseTalesAppleCrateLook3D.applyAll(on: root) },
            { HorseTalesMilkPailLook3D.applyAll(on: root) },
            { HorseTalesEggBasketLook3D.applyAll(on: root) },
            { HorseTalesHoneyJarLook3D.applyAll(on: root) },
            { HorseTalesBreadLoafLook3D.applyAll(on: root) },
            { HorseTalesCheeseWheelLook3D.applyAll(on: root) },
            { HorseTalesJamJarLook3D.applyAll(on: root) },
            { HorseTalesPieTinLook3D.applyAll(on: root) },
            { HorseTalesCookieJarLook3D.applyAll(on: root) },
            { HorseTalesButterDishLook3D.applyAll(on: root) },
            { HorseTalesTeaPotLook3D.applyAll(on: root) },
            { HorseTalesFlourSackLook3D.applyAll(on: root) },
            { HorseTalesRollingPinLook3D.applyAll(on: root) },
            { HorseTalesWhiskBowlLook3D.applyAll(on: root) },
            { HorseTalesMixingBowlLook3D.applyAll(on: root) },
            { HorseTalesCakeStandLook3D.applyAll(on: root) },
            { HorseTalesCupcakeTrayLook3D.applyAll(on: root) },
            { HorseTalesRecipeBookLook3D.applyAll(on: root) },
            { HorseTalesOvenMittLook3D.applyAll(on: root) },
            { HorseTalesCuttingBoardLook3D.applyAll(on: root) },
            { HorseTalesSpiceRackLook3D.applyAll(on: root) },
            { HorseTalesPantryShelfLook3D.applyAll(on: root) },
            { HorseTalesSkilletRackLook3D.applyAll(on: root) },
            { HorseTalesWateringCanLook3D.applyAll(on: root) },
            { HorseTalesGardenTrowelLook3D.applyAll(on: root) },
            { HorseTalesSeedPacketLook3D.applyAll(on: root) },
            { HorseTalesTrellisExpandLook3D.applyAll(on: root) },
            { HorseTalesFlowerCartLook3D.applyAll(on: root) },
            { HorseTalesToolCaddyLook3D.applyAll(on: root) },
            { HorseTalesLadderLeanLook3D.applyAll(on: root) },
            { HorseTalesWheelbarrowDirtLook3D.applyAll(on: root) },
            { HorseTalesBirdNestLook3D.applyAll(on: root) },
            { HorseTalesNestBoxLook3D.applyAll(on: root) },
            { HorseTalesMossLogLook3D.applyAll(on: root) },
            { HorseTalesFernPatchLook3D.applyAll(on: root) },
            { HorseTalesDewPondLook3D.applyAll(on: root) },
            { HorseTalesStonePathLook3D.applyAll(on: root) },
            { HorseTalesIvyWallLook3D.applyAll(on: root) },
            { HorseTalesMossRockLook3D.applyAll(on: root) },
            { HorseTalesDriftwoodLook3D.applyAll(on: root) },
            { HorseTalesShellPileLook3D.applyAll(on: root) },
            { HorseTalesTidePoolLook3D.applyAll(on: root) },
            { HorseTalesBeachUmbrellaLook3D.applyAll(on: root) },
            { HorseTalesSandCastleLook3D.applyAll(on: root) },
            { HorseTalesStarfishLook3D.applyAll(on: root) },
            { HorseTalesRopeCoilLook3D.applyAll(on: root) },
            { HorseTalesAnchorPostLook3D.applyAll(on: root) },
            { HorseTalesWildflowerPatchLook3D.applyAll(on: root) },
            { HorseTalesDandelionClockLook3D.applyAll(on: root) },
            { HorseTalesButterflyBushLook3D.applyAll(on: root) },
            { HorseTalesLadybugLogLook3D.applyAll(on: root) },
            { HorseTalesCloverPatchLook3D.applyAll(on: root) },
            { HorseTalesThistleClumpLook3D.applyAll(on: root) },
            { HorseTalesDaisyRingLook3D.applyAll(on: root) },
            { HorseTalesButtercupBankLook3D.applyAll(on: root) },
            { HorseTalesPoppyFieldLook3D.applyAll(on: root) },
            { HorseTalesBluebellGroveLook3D.applyAll(on: root) },
            { HorseTalesFoxgloveSpireLook3D.applyAll(on: root) },
            { HorseTalesPrimroseBankLook3D.applyAll(on: root) },
            { HorseTalesLavenderRowLook3D.applyAll(on: root) },
            { HorseTalesMarigoldPotLook3D.applyAll(on: root) },
            { HorseTalesSunflowerStandLook3D.applyAll(on: root) },
            { HorseTalesHollyhockTowerLook3D.applyAll(on: root) },
            { HorseTalesCosmosBorderLook3D.applyAll(on: root) },
            { HorseTalesZinniaBedLook3D.applyAll(on: root) },
            { HorseTalesNasturtiumTrailLook3D.applyAll(on: root) },
            { HorseTalesSweetPeaTrellisLook3D.applyAll(on: root) },
            { HorseTalesPansyBoxLook3D.applyAll(on: root) },
            { HorseTalesSnapdragonSpireLook3D.applyAll(on: root) },
            { HorseTalesGeraniumPotLook3D.applyAll(on: root) },
            { HorseTalesTulipClusterLook3D.applyAll(on: root) },
            { HorseTalesIrisFanLook3D.applyAll(on: root) },
            { HorseTalesPeonyBushLook3D.applyAll(on: root) },
            { HorseTalesHyacinthRowLook3D.applyAll(on: root) },
            { HorseTalesDaffodilDriftLook3D.applyAll(on: root) },
            { HorseTalesLilacBushLook3D.applyAll(on: root) },
            { HorseTalesCamelliaPotLook3D.applyAll(on: root) },
            { HorseTalesMagnoliaBloomLook3D.applyAll(on: root) },
            { HorseTalesForsythiaSprayLook3D.applyAll(on: root) },
            { HorseTalesWisteriaArchLook3D.applyAll(on: root) },
            { HorseTalesAzaleaBankLook3D.applyAll(on: root) },
            { HorseTalesRhododendronClumpLook3D.applyAll(on: root) },
            { HorseTalesCherryBlossomBoughLook3D.applyAll(on: root) },
            { HorseTalesDogwoodSprayLook3D.applyAll(on: root) },
            { HorseTalesCrabappleBloomLook3D.applyAll(on: root) },
            { HorseTalesHydrangeaMoundLook3D.applyAll(on: root) },
            { HorseTalesGardeniaPotLook3D.applyAll(on: root) },
            { HorseTalesJasmineVineLook3D.applyAll(on: root) },
            { HorseTalesHoneysuckleFenceLook3D.applyAll(on: root) },
            { HorseTalesClematisSpiralLook3D.applyAll(on: root) },
            { HorseTalesMorningGloryCoilLook3D.applyAll(on: root) },
            { HorseTalesTrumpetVineLook3D.applyAll(on: root) },
            { HorseTalesIvyLatticeLook3D.applyAll(on: root) },
            { HorseTalesRoseClimbingLook3D.applyAll(on: root) },
            { HorseTalesPassionflowerTwineLook3D.applyAll(on: root) },
            { HorseTalesGrapeArborLook3D.applyAll(on: root) },
            { HorseTalesKiwiTrellisLook3D.applyAll(on: root) },
            { HorseTalesBeanPoleLook3D.applyAll(on: root) },
            { HorseTalesSquashMoundLook3D.applyAll(on: root) },
            { HorseTalesTomatoCageLook3D.applyAll(on: root) },
            { HorseTalesPepperRowLook3D.applyAll(on: root) },
            { HorseTalesCarrotPatchLook3D.applyAll(on: root) },
            { HorseTalesLettuceBedLook3D.applyAll(on: root) },
            { HorseTalesRadishRingLook3D.applyAll(on: root) },
            { HorseTalesOnionBraidsLook3D.applyAll(on: root) },
            { HorseTalesHerbPlanterLook3D.applyAll(on: root) },
            { HorseTalesBerryBushLook3D.applyAll(on: root) },
            { HorseTalesStrawberryPatchLook3D.applyAll(on: root) },
            { HorseTalesBlueberryRowLook3D.applyAll(on: root) },
            { HorseTalesRaspberryCaneLook3D.applyAll(on: root) },
            { HorseTalesBlackberryThicketLook3D.applyAll(on: root) },
            { HorseTalesGooseberryClumpLook3D.applyAll(on: root) },
            { HorseTalesCurrantRowLook3D.applyAll(on: root) },
            { HorseTalesElderberrySprayLook3D.applyAll(on: root) },
            { HorseTalesMulberryTreeLook3D.applyAll(on: root) },
            { HorseTalesHazelnutGroveLook3D.applyAll(on: root) },
            { HorseTalesWalnutShadeLook3D.applyAll(on: root) },
            { HorseTalesChestnutGroveLook3D.applyAll(on: root) },
            { HorseTalesAcornScatterLook3D.applyAll(on: root) },
            { HorseTalesPineconePileLook3D.applyAll(on: root) },
            { HorseTalesMapleSeedWhirlLook3D.applyAll(on: root) },
            { HorseTalesBirchBarkStackLook3D.applyAll(on: root) },
            { HorseTalesOakLeafDriftLook3D.applyAll(on: root) },
            { HorseTalesMossCarpetLook3D.applyAll(on: root) },
            { HorseTalesFernSpiralLook3D.applyAll(on: root) },
            { HorseTalesMushroomRingLook3D.applyAll(on: root) },
            { HorseTalesLichenRockLook3D.applyAll(on: root) },
            { HorseTalesPuddleRippleLook3D.applyAll(on: root) },
            { HorseTalesDewDropTrailLook3D.applyAll(on: root) },
            { HorseTalesFireflyGlowLook3D.applyAll(on: root) },
            { HorseTalesFireflyNestLook3D.applyAll(on: root) },
            { HorseTalesCattailGroveLook3D.applyAll(on: root) },
            { HorseTalesLilyPadClusterLook3D.applyAll(on: root) },
            { HorseTalesDragonflyDartLook3D.applyAll(on: root) },
            { HorseTalesReedWhisperLook3D.applyAll(on: root) },
            { HorseTalesWaterstriderSkipLook3D.applyAll(on: root) },
            { HorseTalesFrogLilyLogLook3D.applyAll(on: root) },
            { HorseTalesTurtleSunrockLook3D.applyAll(on: root) },
            { HorseTalesDragonflyWingLook3D.applyAll(on: root) },
            { HorseTalesMinnowShimmerLook3D.applyAll(on: root) },
            { HorseTalesPondSkimmerLook3D.applyAll(on: root) },
            { HorseTalesHeronPerchLook3D.applyAll(on: root) },
            { HorseTalesDuckweedMatLook3D.applyAll(on: root) },
            { HorseTalesOtterSlideLook3D.applyAll(on: root) },
            { HorseTalesKingfisherDiveLook3D.applyAll(on: root) },
            { HorseTalesBeaverLodgeLook3D.applyAll(on: root) },
            { HorseTalesSwanNestLook3D.applyAll(on: root) },
            { HorseTalesCricketChirpLook3D.applyAll(on: root) },
            { HorseTalesLadybugTrailLook3D.applyAll(on: root) },
            { HorseTalesSnailTrailLook3D.applyAll(on: root) },
            { HorseTalesAntHillLook3D.applyAll(on: root) },
            { HorseTalesBeeHiveLook3D.applyAll(on: root) },
            { HorseTalesWaspNestLook3D.applyAll(on: root) },
            { HorseTalesCaterpillarCrawlLook3D.applyAll(on: root) },
            { HorseTalesSpiderWebLook3D.applyAll(on: root) },
            { HorseTalesButterflyMeadowLook3D.applyAll(on: root) },
            { HorseTalesMothLanternLook3D.applyAll(on: root) },
            { HorseTalesDragonflyPondLook3D.applyAll(on: root) },
            { HorseTalesFireflyJarLook3D.applyAll(on: root) },
            { HorseTalesThistleCrownLook3D.applyAll(on: root) },
            { HorseTalesCloverBloomLook3D.applyAll(on: root) },
            { HorseTalesDaisyChainLook3D.applyAll(on: root) },
            { HorseTalesButtercupPatchLook3D.applyAll(on: root) },
            { HorseTalesQueenAnneLaceLook3D.applyAll(on: root) },
            { HorseTalesBluebellRingLook3D.applyAll(on: root) },
            { HorseTalesWildRoseSprayLook3D.applyAll(on: root) },
            { HorseTalesFoxgloveTowerLook3D.applyAll(on: root) },
            { HorseTalesLupineSpikeLook3D.applyAll(on: root) },
            { HorseTalesHollyhockSpireLook3D.applyAll(on: root) },
            { HorseTalesDelphiniumSpikeLook3D.applyAll(on: root) },
            { HorseTalesSnapdragonRowLook3D.applyAll(on: root) },
            { HorseTalesCosmosDriftLook3D.applyAll(on: root) },
            { HorseTalesZinniaParadeLook3D.applyAll(on: root) },
            { HorseTalesMarigoldRingLook3D.applyAll(on: root) },
            { HorseTalesConeflowerCrestLook3D.applyAll(on: root) },
            { HorseTalesBlackEyedSusanLook3D.applyAll(on: root) },
            { HorseTalesAsterSprayLook3D.applyAll(on: root) },
            { HorseTalesGoldenrodSprayLook3D.applyAll(on: root) },
            { HorseTalesYarrowClusterLook3D.applyAll(on: root) },
            { HorseTalesIrisBladeLook3D.applyAll(on: root) },
            { HorseTalesDaylilyClumpLook3D.applyAll(on: root) },
            { HorseTalesTulipRowLook3D.applyAll(on: root) },
            { HorseTalesDaffodilClusterLook3D.applyAll(on: root) },
            { HorseTalesCrocusRingLook3D.applyAll(on: root) },
            { HorseTalesHyacinthSpikeLook3D.applyAll(on: root) },
            { HorseTalesSnowdropDriftLook3D.applyAll(on: root) },
            { HorseTalesGrapeHyacinthLook3D.applyAll(on: root) },
            { HorseTalesPrimrosePatchLook3D.applyAll(on: root) },
            { HorseTalesVioletCarpetLook3D.applyAll(on: root) },
            { HorseTalesForgetMeNotLook3D.applyAll(on: root) },
            { HorseTalesBluebellDriftLook3D.applyAll(on: root) },
            { HorseTalesTrilliumStarLook3D.applyAll(on: root) },
            { HorseTalesBloodrootBloomLook3D.applyAll(on: root) },
            { HorseTalesHepaticaClumpLook3D.applyAll(on: root) },
            { HorseTalesSpringBeautyLook3D.applyAll(on: root) },
            { HorseTalesMayappleUmbrellaLook3D.applyAll(on: root) },
            { HorseTalesJackInPulpitLook3D.applyAll(on: root) },
            { HorseTalesTroutLilyLook3D.applyAll(on: root) },
            { HorseTalesAnemoneWindLook3D.applyAll(on: root) },
            { HorseTalesDutchmansBreechesLook3D.applyAll(on: root) },
            { HorseTalesSquirrelCornLook3D.applyAll(on: root) },
            { HorseTalesSolomonSealLook3D.applyAll(on: root) },
            { HorseTalesWildGingerLook3D.applyAll(on: root) },
            { HorseTalesFoamflowerLook3D.applyAll(on: root) },
            { HorseTalesWoodSorrelLook3D.applyAll(on: root) },
            { HorseTalesPartridgeBerryLook3D.applyAll(on: root) },
            { HorseTalesWintergreenLook3D.applyAll(on: root) },
            { HorseTalesLadySlipperLook3D.applyAll(on: root) },
            { HorseTalesCardinalFlowerLook3D.applyAll(on: root) },
            { HorseTalesMarshMarigoldLook3D.applyAll(on: root) },
            { HorseTalesGingerRootLook3D.applyAll(on: root) },
            { HorseTalesSkunkCabbageLook3D.applyAll(on: root) },
            { HorseTalesPitcherPlantLook3D.applyAll(on: root) },
            { HorseTalesBlazingStarLook3D.applyAll(on: root) },
            { HorseTalesJoePyeweedLook3D.applyAll(on: root) },
            { HorseTalesBeeBalmLook3D.applyAll(on: root) },
            { HorseTalesIronweedLook3D.applyAll(on: root) },
            { HorseTalesTurtleheadLook3D.applyAll(on: root) },
            { HorseTalesMonkeyflowerLook3D.applyAll(on: root) },
            { HorseTalesCulversRootLook3D.applyAll(on: root) },
            { HorseTalesBonesetLook3D.applyAll(on: root) },
            { HorseTalesJewelweedLook3D.applyAll(on: root) },
            { HorseTalesMilkweedPodLook3D.applyAll(on: root) },
            { HorseTalesGoldenAlexandersLook3D.applyAll(on: root) },
            { HorseTalesPrairieCloverLook3D.applyAll(on: root) },
            { HorseTalesCompassPlantLook3D.applyAll(on: root) },
            { HorseTalesRattlesnakeMasterLook3D.applyAll(on: root) },
            { HorseTalesLeadplantLook3D.applyAll(on: root) },
            { HorseTalesPasqueflowerLook3D.applyAll(on: root) },
            { HorseTalesPrairieSmokeLook3D.applyAll(on: root) },
            { HorseTalesBluestemTuftLook3D.applyAll(on: root) },
            { HorseTalesIndigoBushLook3D.applyAll(on: root) },
            { HorseTalesSpiderwortLook3D.applyAll(on: root) },
            { HorseTalesShootingStarLook3D.applyAll(on: root) },
            { HorseTalesWildBergamotLook3D.applyAll(on: root) },
            { HorseTalesSwitchgrassLook3D.applyAll(on: root) },
            { HorseTalesDropseedLook3D.applyAll(on: root) },
            { HorseTalesSideOatsLook3D.applyAll(on: root) },
            { HorseTalesLittleBluestemLook3D.applyAll(on: root) },
            { HorseTalesIndianGrassLook3D.applyAll(on: root) },
            { HorseTalesBigBluestemLook3D.applyAll(on: root) },
            { HorseTalesConeflowerSpikeLook3D.applyAll(on: root) },
            { HorseTalesPrairieDockLook3D.applyAll(on: root) },
            { HorseTalesCupPlantLook3D.applyAll(on: root) },
            { HorseTalesRosinweedLook3D.applyAll(on: root) },
            { HorseTalesBaptisiaSpikeLook3D.applyAll(on: root) },
            { HorseTalesNewEnglandAsterLook3D.applyAll(on: root) },
            { HorseTalesSilphiumDiskLook3D.applyAll(on: root) },
            { HorseTalesFalseIndigoLook3D.applyAll(on: root) },
            { HorseTalesAniseHyssopLook3D.applyAll(on: root) },
            { HorseTalesMountainMintLook3D.applyAll(on: root) },
            { HorseTalesMeadowRueLook3D.applyAll(on: root) },
            { HorseTalesCulversSpikeLook3D.applyAll(on: root) },
            { HorseTalesObedientPlantLook3D.applyAll(on: root) },
            { HorseTalesBlueVervainLook3D.applyAll(on: root) },
            { HorseTalesTurtleSpikeLook3D.applyAll(on: root) },
            { HorseTalesSwampMilkweedLook3D.applyAll(on: root) },
            { HorseTalesCardinalMintLook3D.applyAll(on: root) },
            { HorseTalesJoePyeSpireLook3D.applyAll(on: root) },
            { HorseTalesMistflowerLook3D.applyAll(on: root) },
            { HorseTalesThoroughwortLook3D.applyAll(on: root) }
        ]
        func run(_ start: Int) {
            let end = min(start + 6, jobs.count)
            if start < end {
                for j in start..<end { jobs[j]() }
            }
            if end < jobs.count {
                DispatchQueue.main.async { run(end) }
            } else {
                NSLog("[ranch] deferred HT accents complete (%d jobs)", jobs.count)
            }
        }
        DispatchQueue.main.async { run(0) }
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
