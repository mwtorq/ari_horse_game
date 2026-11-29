import SceneKit
import UIKit

/// Soft HT SoftShieldSignBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShieldSignBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJPHBlooms(on: root)
        addJPHStems(on: root)
        addJPHLeaves(on: root)
        addJPHBees(on: root)
        addJPHDew(on: root)
        addJPHGrass(on: root)
        addJPHButterfly(on: root)
        addJPHStone(on: root)
        addJPHSoil(on: root)
        addJPHCloth(on: root)
        addJPHBase(on: root)
        addJPHShadow(on: root)
        polishSoftShieldSignBarnMossCrestMaterials(on: root)
    }

    private static func addJPHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJPHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPHBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softShieldSignBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPHStems(on root: SCNNode) {
        if root.childNode(withName: "htJPHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPHStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softShieldSignBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJPHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJPHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPHLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softShieldSignBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJPHBees(on root: SCNNode) {
        if root.childNode(withName: "htJPHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPHBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softShieldSignBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPHDew(on root: SCNNode) {
        if root.childNode(withName: "htJPHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPHDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softShieldSignBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJPHGrass(on root: SCNNode) {
        if root.childNode(withName: "htJPHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPHGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softShieldSignBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJPHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJPHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPHButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softShieldSignBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPHStone(on root: SCNNode) {
        if root.childNode(withName: "htJPHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPHStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softShieldSignBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJPHSoil(on root: SCNNode) {
        if root.childNode(withName: "htJPHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPHSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softShieldSignBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPHCloth(on root: SCNNode) {
        if root.childNode(withName: "htJPHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPHCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softShieldSignBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPHBase(on root: SCNNode) {
        if root.childNode(withName: "htJPHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPHBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softShieldSignBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPHShadow(on root: SCNNode) {
        if root.childNode(withName: "htJPHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPHShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softShieldSignBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShieldSignBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
