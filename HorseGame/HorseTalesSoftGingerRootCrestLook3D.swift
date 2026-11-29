import SceneKit
import UIKit

/// Soft HT SoftGingerRootCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGingerRootCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGnsBlooms(on: root)
        addGnsStems(on: root)
        addGnsLeaves(on: root)
        addGnsBees(on: root)
        addGnsDew(on: root)
        addGnsGrass(on: root)
        addGnsButterfly(on: root)
        addGnsStone(on: root)
        addGnsSoil(on: root)
        addGnsCloth(on: root)
        addGnsBase(on: root)
        addGnsShadow(on: root)
        polishSoftGingerRootCrestMaterials(on: root)
    }

    private static func addGnsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGnsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGnsBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGingerRootCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGnsStems(on root: SCNNode) {
        if root.childNode(withName: "htGnsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGnsStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGingerRootCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGnsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGnsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGnsLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGingerRootCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGnsBees(on root: SCNNode) {
        if root.childNode(withName: "htGnsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGnsBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGingerRootCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGnsDew(on root: SCNNode) {
        if root.childNode(withName: "htGnsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGnsDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGingerRootCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGnsGrass(on root: SCNNode) {
        if root.childNode(withName: "htGnsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGnsGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGingerRootCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGnsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGnsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGnsButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGingerRootCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGnsStone(on root: SCNNode) {
        if root.childNode(withName: "htGnsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGnsStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGingerRootCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGnsSoil(on root: SCNNode) {
        if root.childNode(withName: "htGnsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGnsSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGingerRootCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGnsCloth(on root: SCNNode) {
        if root.childNode(withName: "htGnsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGnsCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGingerRootCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGnsBase(on root: SCNNode) {
        if root.childNode(withName: "htGnsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGnsBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGingerRootCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGnsShadow(on root: SCNNode) {
        if root.childNode(withName: "htGnsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGnsShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGingerRootCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGingerRootCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
