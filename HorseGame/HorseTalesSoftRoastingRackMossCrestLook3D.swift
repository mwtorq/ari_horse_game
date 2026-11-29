import SceneKit
import UIKit

/// Soft HT SoftRoastingRackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRoastingRackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDXKBlooms(on: root)
        addDXKStems(on: root)
        addDXKLeaves(on: root)
        addDXKBees(on: root)
        addDXKDew(on: root)
        addDXKGrass(on: root)
        addDXKButterfly(on: root)
        addDXKStone(on: root)
        addDXKSoil(on: root)
        addDXKCloth(on: root)
        addDXKBase(on: root)
        addDXKShadow(on: root)
        polishSoftRoastingRackMossCrestMaterials(on: root)
    }

    private static func addDXKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDXKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXKBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softRoastingRackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXKStems(on root: SCNNode) {
        if root.childNode(withName: "htDXKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXKStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softRoastingRackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDXKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDXKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXKLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softRoastingRackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDXKBees(on root: SCNNode) {
        if root.childNode(withName: "htDXKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXKBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softRoastingRackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXKDew(on root: SCNNode) {
        if root.childNode(withName: "htDXKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXKDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softRoastingRackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDXKGrass(on root: SCNNode) {
        if root.childNode(withName: "htDXKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXKGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softRoastingRackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDXKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDXKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXKButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softRoastingRackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXKStone(on root: SCNNode) {
        if root.childNode(withName: "htDXKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXKStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softRoastingRackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDXKSoil(on root: SCNNode) {
        if root.childNode(withName: "htDXKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXKSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRoastingRackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXKCloth(on root: SCNNode) {
        if root.childNode(withName: "htDXKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXKCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRoastingRackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXKBase(on root: SCNNode) {
        if root.childNode(withName: "htDXKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXKBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRoastingRackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXKShadow(on root: SCNNode) {
        if root.childNode(withName: "htDXKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXKShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRoastingRackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRoastingRackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
