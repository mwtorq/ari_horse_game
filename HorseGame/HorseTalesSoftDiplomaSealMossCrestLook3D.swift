import SceneKit
import UIKit

/// Soft HT SoftDiplomaSealMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDiplomaSealMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJOHBlooms(on: root)
        addJOHStems(on: root)
        addJOHLeaves(on: root)
        addJOHBees(on: root)
        addJOHDew(on: root)
        addJOHGrass(on: root)
        addJOHButterfly(on: root)
        addJOHStone(on: root)
        addJOHSoil(on: root)
        addJOHCloth(on: root)
        addJOHBase(on: root)
        addJOHShadow(on: root)
        polishSoftDiplomaSealMossCrestMaterials(on: root)
    }

    private static func addJOHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJOHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOHBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softDiplomaSealMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJOHStems(on root: SCNNode) {
        if root.childNode(withName: "htJOHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOHStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softDiplomaSealMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJOHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJOHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOHLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softDiplomaSealMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJOHBees(on root: SCNNode) {
        if root.childNode(withName: "htJOHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOHBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softDiplomaSealMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJOHDew(on root: SCNNode) {
        if root.childNode(withName: "htJOHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOHDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softDiplomaSealMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJOHGrass(on root: SCNNode) {
        if root.childNode(withName: "htJOHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOHGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softDiplomaSealMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJOHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJOHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOHButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softDiplomaSealMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJOHStone(on root: SCNNode) {
        if root.childNode(withName: "htJOHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOHStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softDiplomaSealMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJOHSoil(on root: SCNNode) {
        if root.childNode(withName: "htJOHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOHSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDiplomaSealMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJOHCloth(on root: SCNNode) {
        if root.childNode(withName: "htJOHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOHCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDiplomaSealMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJOHBase(on root: SCNNode) {
        if root.childNode(withName: "htJOHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOHBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDiplomaSealMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJOHShadow(on root: SCNNode) {
        if root.childNode(withName: "htJOHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOHShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDiplomaSealMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDiplomaSealMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
