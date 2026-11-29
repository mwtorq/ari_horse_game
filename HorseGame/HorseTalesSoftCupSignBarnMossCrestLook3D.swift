import SceneKit
import UIKit

/// Soft HT SoftCupSignBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCupSignBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJCZBlooms(on: root)
        addJCZStems(on: root)
        addJCZLeaves(on: root)
        addJCZBees(on: root)
        addJCZDew(on: root)
        addJCZGrass(on: root)
        addJCZButterfly(on: root)
        addJCZStone(on: root)
        addJCZSoil(on: root)
        addJCZCloth(on: root)
        addJCZBase(on: root)
        addJCZShadow(on: root)
        polishSoftCupSignBarnMossCrestMaterials(on: root)
    }

    private static func addJCZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJCZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCZBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softCupSignBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCZStems(on root: SCNNode) {
        if root.childNode(withName: "htJCZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCZStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softCupSignBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJCZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJCZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCZLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softCupSignBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJCZBees(on root: SCNNode) {
        if root.childNode(withName: "htJCZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCZBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softCupSignBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCZDew(on root: SCNNode) {
        if root.childNode(withName: "htJCZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCZDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softCupSignBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJCZGrass(on root: SCNNode) {
        if root.childNode(withName: "htJCZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCZGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softCupSignBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJCZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJCZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCZButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softCupSignBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCZStone(on root: SCNNode) {
        if root.childNode(withName: "htJCZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCZStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softCupSignBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJCZSoil(on root: SCNNode) {
        if root.childNode(withName: "htJCZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCZSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCupSignBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCZCloth(on root: SCNNode) {
        if root.childNode(withName: "htJCZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCZCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCupSignBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCZBase(on root: SCNNode) {
        if root.childNode(withName: "htJCZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCZBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCupSignBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCZShadow(on root: SCNNode) {
        if root.childNode(withName: "htJCZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCZShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCupSignBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCupSignBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
