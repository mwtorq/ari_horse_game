import SceneKit
import UIKit

/// Soft HT SoftHalterClockMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHalterClockMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHSKBlooms(on: root)
        addHSKStems(on: root)
        addHSKLeaves(on: root)
        addHSKBees(on: root)
        addHSKDew(on: root)
        addHSKGrass(on: root)
        addHSKButterfly(on: root)
        addHSKStone(on: root)
        addHSKSoil(on: root)
        addHSKCloth(on: root)
        addHSKBase(on: root)
        addHSKShadow(on: root)
        polishSoftHalterClockMossCrestMaterials(on: root)
    }

    private static func addHSKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHSKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSKBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHalterClockMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSKStems(on root: SCNNode) {
        if root.childNode(withName: "htHSKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSKStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHalterClockMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHSKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHSKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSKLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHalterClockMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHSKBees(on root: SCNNode) {
        if root.childNode(withName: "htHSKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSKBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHalterClockMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSKDew(on root: SCNNode) {
        if root.childNode(withName: "htHSKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSKDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHalterClockMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHSKGrass(on root: SCNNode) {
        if root.childNode(withName: "htHSKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSKGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHalterClockMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHSKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHSKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSKButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHalterClockMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSKStone(on root: SCNNode) {
        if root.childNode(withName: "htHSKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSKStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHalterClockMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHSKSoil(on root: SCNNode) {
        if root.childNode(withName: "htHSKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSKSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHalterClockMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSKCloth(on root: SCNNode) {
        if root.childNode(withName: "htHSKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSKCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHalterClockMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSKBase(on root: SCNNode) {
        if root.childNode(withName: "htHSKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSKBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHalterClockMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSKShadow(on root: SCNNode) {
        if root.childNode(withName: "htHSKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSKShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHalterClockMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHalterClockMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
