import SceneKit
import UIKit

/// Soft HT coach-house accents at Mark’s — bay doors, coach stalls, tack pegs, clock, drive apron.
/// Sibling post-build only; complements CarriageLook without densify ownership.
enum HorseTalesCoachHouseLook3D {

    static func applyAll(on root: SCNNode) {
        addBayDoors(on: root)
        addCoachStalls(on: root)
        addClockFace(on: root)
        addDriveApron(on: root)
        addHarnessHooks(on: root)
        addOilLanterns(on: root)
        addSpareShafts(on: root)
        addCobbleThreshold(on: root)
        polishCoachHouseMaterials(on: root)
    }

    // MARK: - Bay doors

    /// Soft double coach-house bay doors.
    private static func addBayDoors(on root: SCNNode) {
        if root.childNode(withName: "htCoachBayDoors", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htCoachBayDoors"
        let p = WorldCoords3D.place(.markEquipment)
        let doors = GeometryKit3D.coachBayDoors()
        doors.position = SCNVector3(p.x + 0.5, 0, p.z + 4.0)
        group.addChildNode(doors)
        root.addChildNode(group)
    }

    // MARK: - Stalls

    /// Soft coach-horse stalls.
    private static func addCoachStalls(on root: SCNNode) {
        if root.childNode(withName: "htCoachStalls", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htCoachStalls"
        let p = WorldCoords3D.place(.markEquipment)
        for i in 0..<3 {
            let stall = GeometryKit3D.splitRailBay(width: 2.0)
            stall.position = SCNVector3(p.x - 2.0 + Float(i) * 2.2, 0, p.z + 5.5)
            group.addChildNode(stall)
            let plate = GeometryKit3D.stallNamePlate(index: i)
            plate.position = SCNVector3(p.x - 2.0 + Float(i) * 2.2, 1.5, p.z + 5.8)
            group.addChildNode(plate)
        }
        root.addChildNode(group)
    }

    // MARK: - Clock

    /// Soft coach-house clock face.
    private static func addClockFace(on root: SCNNode) {
        if root.childNode(withName: "htCoachClock", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htCoachClock"
        let p = WorldCoords3D.place(.markEquipment)
        let clock = GeometryKit3D.coachClock()
        clock.position = SCNVector3(p.x + 0.5, 3.2, p.z + 4.1)
        group.addChildNode(clock)
        root.addChildNode(group)
    }

    // MARK: - Drive apron

    /// Soft crushed-stone drive apron.
    private static func addDriveApron(on root: SCNNode) {
        if root.childNode(withName: "htDriveApron", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htDriveApron"
        let p = WorldCoords3D.place(.markEquipment)
        let apron = SCNNode(geometry: SCNPlane(width: 6.0, height: 4.0))
        let m = SCNMaterial()
        m.lightingModel = .lambert
        m.diffuse.contents = TextureFactory3D.driveApron
        m.roughness.contents = NSNumber(value: 0.95)
        apron.geometry?.firstMaterial = m
        apron.eulerAngles.x = -.pi / 2
        apron.position = SCNVector3(p.x + 0.5, 0.02, p.z + 2.0)
        apron.castsShadow = false
        apron.name = "htDriveApronPlane"
        group.addChildNode(apron)
        root.addChildNode(group)
    }

    // MARK: - Harness hooks

    /// Soft harness hooks along wall.
    private static func addHarnessHooks(on root: SCNNode) {
        if root.childNode(withName: "htCoachHarness", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htCoachHarness"
        let p = WorldCoords3D.place(.markEquipment)
        let pegs = GeometryKit3D.harnessPegRail()
        pegs.position = SCNVector3(p.x - 3.5, 1.6, p.z + 4.5)
        group.addChildNode(pegs)
        root.addChildNode(group)
    }

    // MARK: - Lanterns

    /// Soft oil lanterns at bay.
    private static func addOilLanterns(on root: SCNNode) {
        if root.childNode(withName: "htCoachLanterns", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htCoachLanterns"
        let p = WorldCoords3D.place(.markEquipment)
        for xSign: Float in [-1, 1] {
            let lantern = GeometryKit3D.ranchLantern()
            lantern.position = SCNVector3(p.x + 0.5 + xSign * 2.5, 2.0, p.z + 4.0)
            group.addChildNode(lantern)
        }
        root.addChildNode(group)
    }

    // MARK: - Spare shafts

    /// Soft spare shaft stand.
    private static func addSpareShafts(on root: SCNNode) {
        if root.childNode(withName: "htSpareShafts", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSpareShafts"
        let p = WorldCoords3D.place(.markEquipment)
        let stand = GeometryKit3D.shaftStand()
        stand.position = SCNVector3(p.x + 4.0, 0, p.z + 5.0)
        group.addChildNode(stand)
        root.addChildNode(group)
    }

    // MARK: - Cobble threshold

    /// Soft cobble threshold strip.
    private static func addCobbleThreshold(on root: SCNNode) {
        if root.childNode(withName: "htCobbleThresh", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htCobbleThresh"
        let p = WorldCoords3D.place(.markEquipment)
        let strip = SCNNode(geometry: SCNBox(width: 5.5, height: 0.08, length: 0.6, chamferRadius: 0.02))
        strip.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.5, green: 0.48, blue: 0.45, alpha: 1),
            roughness: 0.95,
            map: TextureFactory3D.stonePavers
        )
        strip.position = SCNVector3(p.x + 0.5, 0.04, p.z + 3.5)
        strip.castsShadow = false
        strip.name = "htCobbleStrip"
        group.addChildNode(strip)
        root.addChildNode(group)
    }

    // MARK: - Polish

    /// Soft dry wood + leather — ranch neutrals.
    private static func polishCoachHouseMaterials(on root: SCNNode) {
        let names = [
            "htCoachBayDoors", "htCoachStalls", "htCoachClock", "htDriveApron",
            "htCoachHarness", "htCoachLanterns", "htSpareShafts", "htCobbleThresh",
        ]
        for name in names {
            guard let node = root.childNode(withName: name, recursively: false) else { continue }
            node.enumerateChildNodes { child, _ in
                guard let geo = child.geometry else { return }
                for mat in geo.materials {
                    let n = (child.name ?? "").lowercased()
                    if n.contains("leather") || n.contains("harness") {
                        mat.roughness.contents = NSNumber(value: 0.8)
                        mat.metalness.contents = NSNumber(value: 0.0)
                    } else if n.contains("clock") || n.contains("metal") {
                        mat.roughness.contents = NSNumber(value: 0.5)
                        mat.metalness.contents = NSNumber(value: 0.35)
                    } else {
                        mat.roughness.contents = NSNumber(value: 0.9)
                        mat.metalness.contents = NSNumber(value: 0.02)
                    }
                }
            }
        }
    }
}
