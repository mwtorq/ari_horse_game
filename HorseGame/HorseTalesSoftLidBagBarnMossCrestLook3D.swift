import SceneKit
import UIKit

/// Soft HT SoftLidBagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLidBagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJZZBlooms(on: root)
        addJZZStems(on: root)
        addJZZLeaves(on: root)
        addJZZBees(on: root)
        addJZZDew(on: root)
        addJZZGrass(on: root)
        addJZZButterfly(on: root)
        addJZZStone(on: root)
        addJZZSoil(on: root)
        addJZZCloth(on: root)
        addJZZBase(on: root)
        addJZZShadow(on: root)
        polishSoftLidBagBarnMossCrestMaterials(on: root)
    }

    private static func addJZZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJZZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZZBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softLidBagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZZStems(on root: SCNNode) {
        if root.childNode(withName: "htJZZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZZStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softLidBagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJZZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJZZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZZLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softLidBagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJZZBees(on root: SCNNode) {
        if root.childNode(withName: "htJZZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZZBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softLidBagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZZDew(on root: SCNNode) {
        if root.childNode(withName: "htJZZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZZDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softLidBagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJZZGrass(on root: SCNNode) {
        if root.childNode(withName: "htJZZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZZGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softLidBagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJZZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJZZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZZButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softLidBagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZZStone(on root: SCNNode) {
        if root.childNode(withName: "htJZZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZZStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softLidBagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJZZSoil(on root: SCNNode) {
        if root.childNode(withName: "htJZZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZZSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softLidBagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZZCloth(on root: SCNNode) {
        if root.childNode(withName: "htJZZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZZCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softLidBagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZZBase(on root: SCNNode) {
        if root.childNode(withName: "htJZZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZZBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softLidBagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZZShadow(on root: SCNNode) {
        if root.childNode(withName: "htJZZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZZShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softLidBagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLidBagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
