import SceneKit
import UIKit

/// Soft HT SoftSealBagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSealBagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJJZBlooms(on: root)
        addJJZStems(on: root)
        addJJZLeaves(on: root)
        addJJZBees(on: root)
        addJJZDew(on: root)
        addJJZGrass(on: root)
        addJJZButterfly(on: root)
        addJJZStone(on: root)
        addJJZSoil(on: root)
        addJJZCloth(on: root)
        addJJZBase(on: root)
        addJJZShadow(on: root)
        polishSoftSealBagBarnMossCrestMaterials(on: root)
    }

    private static func addJJZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJJZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJZBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softSealBagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJZStems(on root: SCNNode) {
        if root.childNode(withName: "htJJZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJZStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softSealBagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJJZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJJZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJZLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softSealBagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJJZBees(on root: SCNNode) {
        if root.childNode(withName: "htJJZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJZBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softSealBagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJZDew(on root: SCNNode) {
        if root.childNode(withName: "htJJZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJZDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softSealBagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJJZGrass(on root: SCNNode) {
        if root.childNode(withName: "htJJZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJZGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softSealBagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJJZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJJZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJZButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softSealBagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJZStone(on root: SCNNode) {
        if root.childNode(withName: "htJJZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJZStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softSealBagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJJZSoil(on root: SCNNode) {
        if root.childNode(withName: "htJJZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJZSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSealBagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJZCloth(on root: SCNNode) {
        if root.childNode(withName: "htJJZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJZCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSealBagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJZBase(on root: SCNNode) {
        if root.childNode(withName: "htJJZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJZBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSealBagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJZShadow(on root: SCNNode) {
        if root.childNode(withName: "htJJZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJZShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSealBagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSealBagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
