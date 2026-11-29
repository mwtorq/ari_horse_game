import SceneKit
import UIKit

/// Soft HT SoftCoreSilverBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoreSilverBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJXHBlooms(on: root)
        addJXHStems(on: root)
        addJXHLeaves(on: root)
        addJXHBees(on: root)
        addJXHDew(on: root)
        addJXHGrass(on: root)
        addJXHButterfly(on: root)
        addJXHStone(on: root)
        addJXHSoil(on: root)
        addJXHCloth(on: root)
        addJXHBase(on: root)
        addJXHShadow(on: root)
        polishSoftCoreSilverBarnMossCrestMaterials(on: root)
    }

    private static func addJXHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJXHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXHBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoreSilverBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJXHStems(on root: SCNNode) {
        if root.childNode(withName: "htJXHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXHStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoreSilverBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJXHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJXHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXHLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoreSilverBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJXHBees(on root: SCNNode) {
        if root.childNode(withName: "htJXHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXHBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoreSilverBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJXHDew(on root: SCNNode) {
        if root.childNode(withName: "htJXHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXHDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoreSilverBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJXHGrass(on root: SCNNode) {
        if root.childNode(withName: "htJXHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXHGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoreSilverBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJXHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJXHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXHButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoreSilverBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJXHStone(on root: SCNNode) {
        if root.childNode(withName: "htJXHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXHStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoreSilverBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJXHSoil(on root: SCNNode) {
        if root.childNode(withName: "htJXHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXHSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCoreSilverBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJXHCloth(on root: SCNNode) {
        if root.childNode(withName: "htJXHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXHCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCoreSilverBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJXHBase(on root: SCNNode) {
        if root.childNode(withName: "htJXHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXHBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCoreSilverBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJXHShadow(on root: SCNNode) {
        if root.childNode(withName: "htJXHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXHShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCoreSilverBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoreSilverBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
