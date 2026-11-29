import SceneKit
import UIKit

/// Soft HT SoftShieldBagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShieldBagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJOXBlooms(on: root)
        addJOXStems(on: root)
        addJOXLeaves(on: root)
        addJOXBees(on: root)
        addJOXDew(on: root)
        addJOXGrass(on: root)
        addJOXButterfly(on: root)
        addJOXStone(on: root)
        addJOXSoil(on: root)
        addJOXCloth(on: root)
        addJOXBase(on: root)
        addJOXShadow(on: root)
        polishSoftShieldBagBarnMossCrestMaterials(on: root)
    }

    private static func addJOXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJOXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOXBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softShieldBagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJOXStems(on root: SCNNode) {
        if root.childNode(withName: "htJOXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOXStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softShieldBagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJOXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJOXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOXLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softShieldBagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJOXBees(on root: SCNNode) {
        if root.childNode(withName: "htJOXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOXBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softShieldBagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJOXDew(on root: SCNNode) {
        if root.childNode(withName: "htJOXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOXDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softShieldBagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJOXGrass(on root: SCNNode) {
        if root.childNode(withName: "htJOXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOXGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softShieldBagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJOXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJOXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOXButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softShieldBagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJOXStone(on root: SCNNode) {
        if root.childNode(withName: "htJOXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOXStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softShieldBagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJOXSoil(on root: SCNNode) {
        if root.childNode(withName: "htJOXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOXSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softShieldBagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJOXCloth(on root: SCNNode) {
        if root.childNode(withName: "htJOXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOXCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softShieldBagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJOXBase(on root: SCNNode) {
        if root.childNode(withName: "htJOXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOXBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softShieldBagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJOXShadow(on root: SCNNode) {
        if root.childNode(withName: "htJOXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOXShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softShieldBagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShieldBagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
