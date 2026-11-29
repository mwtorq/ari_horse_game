import SceneKit
import UIKit

/// Soft HT SoftFaceShieldBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFaceShieldBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGGKBlooms(on: root)
        addGGKStems(on: root)
        addGGKLeaves(on: root)
        addGGKBees(on: root)
        addGGKDew(on: root)
        addGGKGrass(on: root)
        addGGKButterfly(on: root)
        addGGKStone(on: root)
        addGGKSoil(on: root)
        addGGKCloth(on: root)
        addGGKBase(on: root)
        addGGKShadow(on: root)
        polishSoftFaceShieldBarnMossCrestMaterials(on: root)
    }

    private static func addGGKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGGKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGKBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFaceShieldBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGGKStems(on root: SCNNode) {
        if root.childNode(withName: "htGGKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGKStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFaceShieldBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGGKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGGKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGKLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFaceShieldBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGGKBees(on root: SCNNode) {
        if root.childNode(withName: "htGGKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGKBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFaceShieldBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGGKDew(on root: SCNNode) {
        if root.childNode(withName: "htGGKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGKDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFaceShieldBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGGKGrass(on root: SCNNode) {
        if root.childNode(withName: "htGGKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGKGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFaceShieldBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGGKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGGKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGKButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFaceShieldBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGGKStone(on root: SCNNode) {
        if root.childNode(withName: "htGGKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGKStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFaceShieldBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGGKSoil(on root: SCNNode) {
        if root.childNode(withName: "htGGKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGKSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFaceShieldBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGGKCloth(on root: SCNNode) {
        if root.childNode(withName: "htGGKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGKCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFaceShieldBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGGKBase(on root: SCNNode) {
        if root.childNode(withName: "htGGKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGKBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFaceShieldBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGGKShadow(on root: SCNNode) {
        if root.childNode(withName: "htGGKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGKShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFaceShieldBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFaceShieldBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
