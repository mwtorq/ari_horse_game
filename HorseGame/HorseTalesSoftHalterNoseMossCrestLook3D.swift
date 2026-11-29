import SceneKit
import UIKit

/// Soft HT SoftHalterNoseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHalterNoseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHRKBlooms(on: root)
        addHRKStems(on: root)
        addHRKLeaves(on: root)
        addHRKBees(on: root)
        addHRKDew(on: root)
        addHRKGrass(on: root)
        addHRKButterfly(on: root)
        addHRKStone(on: root)
        addHRKSoil(on: root)
        addHRKCloth(on: root)
        addHRKBase(on: root)
        addHRKShadow(on: root)
        polishSoftHalterNoseMossCrestMaterials(on: root)
    }

    private static func addHRKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHRKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRKBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHalterNoseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHRKStems(on root: SCNNode) {
        if root.childNode(withName: "htHRKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRKStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHalterNoseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHRKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHRKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRKLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHalterNoseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHRKBees(on root: SCNNode) {
        if root.childNode(withName: "htHRKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRKBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHalterNoseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHRKDew(on root: SCNNode) {
        if root.childNode(withName: "htHRKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRKDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHalterNoseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHRKGrass(on root: SCNNode) {
        if root.childNode(withName: "htHRKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRKGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHalterNoseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHRKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHRKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRKButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHalterNoseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHRKStone(on root: SCNNode) {
        if root.childNode(withName: "htHRKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRKStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHalterNoseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHRKSoil(on root: SCNNode) {
        if root.childNode(withName: "htHRKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRKSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHalterNoseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHRKCloth(on root: SCNNode) {
        if root.childNode(withName: "htHRKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRKCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHalterNoseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHRKBase(on root: SCNNode) {
        if root.childNode(withName: "htHRKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRKBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHalterNoseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHRKShadow(on root: SCNNode) {
        if root.childNode(withName: "htHRKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRKShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHalterNoseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHalterNoseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
