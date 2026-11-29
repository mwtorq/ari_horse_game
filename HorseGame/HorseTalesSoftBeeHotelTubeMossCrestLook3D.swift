import SceneKit
import UIKit

/// Soft HT SoftBeeHotelTubeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBeeHotelTubeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDRQBlooms(on: root)
        addDRQStems(on: root)
        addDRQLeaves(on: root)
        addDRQBees(on: root)
        addDRQDew(on: root)
        addDRQGrass(on: root)
        addDRQButterfly(on: root)
        addDRQStone(on: root)
        addDRQSoil(on: root)
        addDRQCloth(on: root)
        addDRQBase(on: root)
        addDRQShadow(on: root)
        polishSoftBeeHotelTubeMossCrestMaterials(on: root)
    }

    private static func addDRQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDRQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRQBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBeeHotelTubeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDRQStems(on root: SCNNode) {
        if root.childNode(withName: "htDRQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRQStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBeeHotelTubeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDRQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDRQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRQLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBeeHotelTubeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDRQBees(on root: SCNNode) {
        if root.childNode(withName: "htDRQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRQBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBeeHotelTubeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDRQDew(on root: SCNNode) {
        if root.childNode(withName: "htDRQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRQDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBeeHotelTubeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDRQGrass(on root: SCNNode) {
        if root.childNode(withName: "htDRQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRQGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBeeHotelTubeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDRQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDRQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRQButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBeeHotelTubeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDRQStone(on root: SCNNode) {
        if root.childNode(withName: "htDRQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRQStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBeeHotelTubeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDRQSoil(on root: SCNNode) {
        if root.childNode(withName: "htDRQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRQSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBeeHotelTubeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDRQCloth(on root: SCNNode) {
        if root.childNode(withName: "htDRQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRQCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBeeHotelTubeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDRQBase(on root: SCNNode) {
        if root.childNode(withName: "htDRQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRQBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBeeHotelTubeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDRQShadow(on root: SCNNode) {
        if root.childNode(withName: "htDRQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRQShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBeeHotelTubeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBeeHotelTubeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
