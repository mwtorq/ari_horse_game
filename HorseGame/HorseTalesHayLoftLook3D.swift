import SceneKit
import UIKit

/// Soft HT hay-loft accents at the barn — stacks, ladder, pulley, loft door glow, grain chute.
/// Sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesHayLoftLook3D {

    static func applyAll(on root: SCNNode) {
        addHayStacks(on: root)
        addLoftLadder(on: root)
        addRopePulley(on: root)
        addLoftDoorGlow(on: root)
        addGrainChute(on: root)
        addPitchforkRack(on: root)
        addBaleLiftRail(on: root)
        addCatwalkPlanks(on: root)
        polishHayLoftMaterials(on: root)
    }

    // MARK: - Hay stacks

    /// Soft loft hay stacks — dry matte, never pond-green.
    private static func addHayStacks(on root: SCNNode) {
        if root.childNode(withName: "htHayLoftStacks", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHayLoftStacks"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<6 {
            let stack = GeometryKit3D.hayStack(tiers: 2 + (i % 2))
            stack.position = SCNVector3(
                p.x + 3.0 + Float(i % 3) * 1.4,
                2.8,
                p.z - 2.0 + Float(i / 3) * 1.6
            )
            group.addChildNode(stack)
        }
        root.addChildNode(group)
    }

    // MARK: - Ladder

    /// Soft loft access ladder on barn wall.
    private static func addLoftLadder(on root: SCNNode) {
        if root.childNode(withName: "htLoftLadder", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htLoftLadder"
        let p = WorldCoords3D.place(.barn)
        let ladder = GeometryKit3D.loftLadder()
        ladder.position = SCNVector3(p.x + 2.2, 0, p.z + 2.4)
        group.addChildNode(ladder)
        root.addChildNode(group)
    }

    // MARK: - Pulley

    /// Soft rope pulley for bale lift.
    private static func addRopePulley(on root: SCNNode) {
        if root.childNode(withName: "htLoftPulley", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htLoftPulley"
        let p = WorldCoords3D.place(.barn)
        let pulley = GeometryKit3D.ropePulley()
        pulley.position = SCNVector3(p.x + 4.5, 4.2, p.z + 1.0)
        group.addChildNode(pulley)
        root.addChildNode(group)
    }

    // MARK: - Loft door glow

    /// Soft loft-door warm spill — additive card, no harsh black.
    private static func addLoftDoorGlow(on root: SCNNode) {
        if root.childNode(withName: "htLoftDoorGlow", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htLoftDoorGlow"
        let p = WorldCoords3D.place(.barn)
        let door = GeometryKit3D.loftDoorPanel()
        door.position = SCNVector3(p.x + 0.5, 3.6, p.z + 2.6)
        group.addChildNode(door)
        let glow = SCNNode(geometry: SCNPlane(width: 1.4, height: 1.2))
        let g = SCNMaterial()
        g.lightingModel = .constant
        g.diffuse.contents = TextureFactory3D.windowGlow
        g.transparency = 0.55
        g.blendMode = .add
        g.isDoubleSided = true
        glow.geometry?.firstMaterial = g
        glow.position = SCNVector3(p.x + 0.5, 3.6, p.z + 2.7)
        glow.castsShadow = false
        glow.name = "htLoftGlowCard"
        group.addChildNode(glow)
        root.addChildNode(group)
    }

    // MARK: - Grain chute

    /// Soft grain chute from loft to aisle.
    private static func addGrainChute(on root: SCNNode) {
        if root.childNode(withName: "htGrainChute", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htGrainChute"
        let p = WorldCoords3D.place(.barn)
        let chute = GeometryKit3D.grainChute()
        chute.position = SCNVector3(p.x - 1.5, 1.8, p.z + 1.8)
        group.addChildNode(chute)
        root.addChildNode(group)
    }

    // MARK: - Pitchfork rack

    /// Soft loft pitchfork rack.
    private static func addPitchforkRack(on root: SCNNode) {
        if root.childNode(withName: "htLoftForks", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htLoftForks"
        let p = WorldCoords3D.place(.barn)
        let rack = GeometryKit3D.pitchforkRack()
        rack.position = SCNVector3(p.x + 5.5, 2.8, p.z - 1.0)
        group.addChildNode(rack)
        root.addChildNode(group)
    }

    // MARK: - Bale lift rail

    /// Soft bale-lift guide rail under loft beam.
    private static func addBaleLiftRail(on root: SCNNode) {
        if root.childNode(withName: "htBaleLiftRail", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBaleLiftRail"
        let p = WorldCoords3D.place(.barn)
        let rail = GeometryKit3D.baleLiftRail()
        rail.position = SCNVector3(p.x + 3.5, 4.0, p.z)
        group.addChildNode(rail)
        root.addChildNode(group)
    }

    // MARK: - Catwalk

    /// Soft loft catwalk planks.
    private static func addCatwalkPlanks(on root: SCNNode) {
        if root.childNode(withName: "htLoftCatwalk", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htLoftCatwalk"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let plank = GeometryKit3D.boardwalkPlank(width: 0.9)
            plank.position = SCNVector3(p.x + 2.0 + Float(i) * 0.95, 2.75, p.z)
            group.addChildNode(plank)
        }
        root.addChildNode(group)
    }

    // MARK: - Polish

    /// Soft dry hay + wood — ranch neutrals, no chrome loft hardware glare.
    private static func polishHayLoftMaterials(on root: SCNNode) {
        let names = [
            "htHayLoftStacks", "htLoftLadder", "htLoftPulley", "htLoftDoorGlow",
            "htGrainChute", "htLoftForks", "htBaleLiftRail", "htLoftCatwalk",
        ]
        for name in names {
            guard let node = root.childNode(withName: name, recursively: false) else { continue }
            node.enumerateChildNodes { child, _ in
                guard let geo = child.geometry else { return }
                for mat in geo.materials {
                    let n = (child.name ?? "").lowercased()
                    if n.contains("hay") || n.contains("bale") || n.contains("stack") {
                        mat.roughness.contents = NSNumber(value: 0.96)
                        mat.metalness.contents = NSNumber(value: 0.0)
                    } else if n.contains("metal") || n.contains("pulley") || n.contains("chute") {
                        mat.roughness.contents = NSNumber(value: 0.55)
                        mat.metalness.contents = NSNumber(value: 0.4)
                    } else {
                        mat.roughness.contents = NSNumber(value: 0.9)
                        mat.metalness.contents = NSNumber(value: 0.02)
                    }
                }
            }
        }
    }
}
