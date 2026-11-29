import SceneKit
import UIKit

/// Soft HT SoftCupShelfBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCupShelfBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJCXBlooms(on: root)
        addJCXStems(on: root)
        addJCXLeaves(on: root)
        addJCXBees(on: root)
        addJCXDew(on: root)
        addJCXGrass(on: root)
        addJCXButterfly(on: root)
        addJCXStone(on: root)
        addJCXSoil(on: root)
        addJCXCloth(on: root)
        addJCXBase(on: root)
        addJCXShadow(on: root)
        polishSoftCupShelfBarnMossCrestMaterials(on: root)
    }

    private static func addJCXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJCXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCXBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCupShelfBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCXStems(on root: SCNNode) {
        if root.childNode(withName: "htJCXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCXStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCupShelfBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJCXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJCXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCXLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCupShelfBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJCXBees(on root: SCNNode) {
        if root.childNode(withName: "htJCXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCXBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCupShelfBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCXDew(on root: SCNNode) {
        if root.childNode(withName: "htJCXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCXDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCupShelfBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJCXGrass(on root: SCNNode) {
        if root.childNode(withName: "htJCXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCXGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCupShelfBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJCXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJCXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCXButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCupShelfBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCXStone(on root: SCNNode) {
        if root.childNode(withName: "htJCXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCXStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCupShelfBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJCXSoil(on root: SCNNode) {
        if root.childNode(withName: "htJCXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCXSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCupShelfBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCXCloth(on root: SCNNode) {
        if root.childNode(withName: "htJCXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCXCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCupShelfBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCXBase(on root: SCNNode) {
        if root.childNode(withName: "htJCXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCXBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCupShelfBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCXShadow(on root: SCNNode) {
        if root.childNode(withName: "htJCXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCXShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCupShelfBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCupShelfBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
