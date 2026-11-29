import SceneKit
import UIKit

/// Soft HT stable / stall accents — stall rails, name plates, feed tubs, tack pegs, straw.
/// Sibling post-build only; does not rewrite RanchSCNWorld densify barn interiors.
enum HorseTalesStableLook3D {

    static func applyAll(on root: SCNNode) {
        addStallRailBays(on: root)
        addStallNamePlates(on: root)
        addFeedTubRow(on: root)
        addTackPegRail(on: root)
        addStrawBeddingPatches(on: root)
        addBlanketRack(on: root)
        addPitchforkAccent(on: root)
        polishStableMaterials(on: root)
    }

    // MARK: - Stall rails

    /// Soft stall rail bays inside barn footprint — ranch wood, R&R scale.
    private static func addStallRailBays(on root: SCNNode) {
        if root.childNode(withName: "htStallRails", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htStallRails"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let bay = GeometryKit3D.splitRailBay(width: 2.8, material: Materials3D.wood())
            bay.position = SCNVector3(p.x - 3.5 + Float(i) * 2.4, 0, p.z - 1.5)
            bay.eulerAngles.y = .pi / 2
            group.addChildNode(bay)
            let cross = GeometryKit3D.splitRailBay(width: 2.2)
            cross.position = SCNVector3(p.x - 2.3 + Float(i) * 2.4, 0, p.z - 0.4)
            group.addChildNode(cross)
        }
        root.addChildNode(group)
    }

    // MARK: - Name plates

    /// Soft wooden stall name plates — ranch charm wayfinding.
    private static func addStallNamePlates(on root: SCNNode) {
        if root.childNode(withName: "htStallPlates", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htStallPlates"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let plate = GeometryKit3D.stallNamePlate(index: i)
            plate.position = SCNVector3(p.x - 3.5 + Float(i) * 2.4, 1.35, p.z - 0.35)
            group.addChildNode(plate)
        }
        root.addChildNode(group)
    }

    // MARK: - Feed tubs

    /// Soft feed tubs in stall corners — contained vessels.
    private static func addFeedTubRow(on root: SCNNode) {
        if root.childNode(withName: "htFeedTubs", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htFeedTubs"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let tub = GeometryKit3D.feedTub()
            tub.position = SCNVector3(p.x - 4.2 + Float(i) * 2.4, 0, p.z - 2.2)
            group.addChildNode(tub)
        }
        root.addChildNode(group)
    }

    // MARK: - Tack pegs

    /// Soft tack peg rail on barn wall — bridle/halter hangers.
    private static func addTackPegRail(on root: SCNNode) {
        if root.childNode(withName: "htTackPegs", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htTackPegs"
        let p = WorldCoords3D.place(.barn)
        let rail = GeometryKit3D.tackPegRail()
        rail.position = SCNVector3(p.x + 3.8, 1.4, p.z)
        rail.eulerAngles.y = -.pi / 2
        group.addChildNode(rail)
        root.addChildNode(group)
    }

    // MARK: - Straw bedding

    /// Soft straw bedding patches — dry gold, never green wet.
    private static func addStrawBeddingPatches(on root: SCNNode) {
        if root.childNode(withName: "htStrawBeds", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htStrawBeds"
        let p = WorldCoords3D.place(.barn)
        let mat = SCNMaterial()
        mat.lightingModel = .lambert
        mat.diffuse.contents = TextureFactory3D.strawBedding
        mat.roughness.contents = NSNumber(value: 0.97)
        mat.metalness.contents = NSNumber(value: 0.0)
        for i in 0..<6 {
            let patch = SCNNode(geometry: SCNPlane(width: CGFloat(1.6 + Double(i % 2) * 0.4), height: 1.3))
            patch.geometry?.firstMaterial = mat
            patch.eulerAngles.x = -.pi / 2
            patch.position = SCNVector3(
                p.x - 3.0 + Float(i % 3) * 2.2,
                0.03,
                p.z - 1.8 + Float(i / 3) * 1.5
            )
            patch.eulerAngles.y = Float(i) * 0.2
            patch.castsShadow = false
            patch.name = "htStraw-\(i)"
            group.addChildNode(patch)
        }
        root.addChildNode(group)
    }

    // MARK: - Blanket rack

    /// Soft blanket / cooler rack near wash→barn path.
    private static func addBlanketRack(on root: SCNNode) {
        if root.childNode(withName: "htBlanketRack", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBlanketRack"
        let barn = WorldCoords3D.place(.barn)
        let wash = WorldCoords3D.place(.washRack)
        let rack = GeometryKit3D.blanketRack()
        rack.position = SCNVector3(
            (barn.x + wash.x) * 0.5,
            0,
            (barn.z + wash.z) * 0.5
        )
        group.addChildNode(rack)
        root.addChildNode(group)
    }

    // MARK: - Pitchfork

    /// Soft pitchfork lean against barn — prop silhouette.
    private static func addPitchforkAccent(on root: SCNNode) {
        if root.childNode(withName: "htPitchfork", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPitchfork"
        let p = WorldCoords3D.place(.barn)
        let fork = GeometryKit3D.pitchfork()
        fork.position = SCNVector3(p.x + 4.5, 0, p.z + 2.5)
        fork.eulerAngles.z = 0.15
        group.addChildNode(fork)
        root.addChildNode(group)
    }

    // MARK: - Polish

    /// Soft stable materials — dry wood, matte straw, soft metal tines.
    private static func polishStableMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let geo = node.geometry else { return }
            let name = (node.name ?? "").lowercased()
            guard name.contains("stall") || name.contains("straw") || name.contains("tub")
                || name.contains("peg") || name.contains("blanket") || name.contains("fork")
                || name.contains("stable") || name.contains("plate") else { return }
            for mat in geo.materials {
                mat.lightingModel = .physicallyBased
                if name.contains("straw") {
                    mat.lightingModel = .lambert
                    mat.roughness.contents = NSNumber(value: 0.97)
                    mat.metalness.contents = NSNumber(value: 0.0)
                } else if name.contains("metal") || name.contains("tine") || name.contains("fork") {
                    mat.roughness.contents = NSNumber(value: 0.5)
                    mat.metalness.contents = NSNumber(value: 0.4)
                } else {
                    mat.roughness.contents = NSNumber(value: 0.8)
                    mat.metalness.contents = NSNumber(value: 0.02)
                }
            }
        }
    }
}
