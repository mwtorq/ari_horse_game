import SceneKit
import UIKit

/// Soft HT SoftDiplomaGoldBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDiplomaGoldBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJNKBlooms(on: root)
        addJNKStems(on: root)
        addJNKLeaves(on: root)
        addJNKBees(on: root)
        addJNKDew(on: root)
        addJNKGrass(on: root)
        addJNKButterfly(on: root)
        addJNKStone(on: root)
        addJNKSoil(on: root)
        addJNKCloth(on: root)
        addJNKBase(on: root)
        addJNKShadow(on: root)
        polishSoftDiplomaGoldBarnMossCrestMaterials(on: root)
    }

    private static func addJNKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJNKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNKBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softDiplomaGoldBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNKStems(on root: SCNNode) {
        if root.childNode(withName: "htJNKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNKStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softDiplomaGoldBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJNKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJNKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNKLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softDiplomaGoldBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJNKBees(on root: SCNNode) {
        if root.childNode(withName: "htJNKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNKBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softDiplomaGoldBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNKDew(on root: SCNNode) {
        if root.childNode(withName: "htJNKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNKDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softDiplomaGoldBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJNKGrass(on root: SCNNode) {
        if root.childNode(withName: "htJNKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNKGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softDiplomaGoldBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJNKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJNKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNKButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softDiplomaGoldBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNKStone(on root: SCNNode) {
        if root.childNode(withName: "htJNKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNKStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softDiplomaGoldBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJNKSoil(on root: SCNNode) {
        if root.childNode(withName: "htJNKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNKSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDiplomaGoldBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNKCloth(on root: SCNNode) {
        if root.childNode(withName: "htJNKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNKCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDiplomaGoldBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNKBase(on root: SCNNode) {
        if root.childNode(withName: "htJNKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNKBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDiplomaGoldBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNKShadow(on root: SCNNode) {
        if root.childNode(withName: "htJNKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNKShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDiplomaGoldBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDiplomaGoldBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
