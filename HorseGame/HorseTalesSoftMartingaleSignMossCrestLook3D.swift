import SceneKit
import UIKit

/// Soft HT SoftMartingaleSignMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMartingaleSignMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHYHBlooms(on: root)
        addHYHStems(on: root)
        addHYHLeaves(on: root)
        addHYHBees(on: root)
        addHYHDew(on: root)
        addHYHGrass(on: root)
        addHYHButterfly(on: root)
        addHYHStone(on: root)
        addHYHSoil(on: root)
        addHYHCloth(on: root)
        addHYHBase(on: root)
        addHYHShadow(on: root)
        polishSoftMartingaleSignMossCrestMaterials(on: root)
    }

    private static func addHYHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHYHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYHBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softMartingaleSignMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYHStems(on root: SCNNode) {
        if root.childNode(withName: "htHYHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYHStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softMartingaleSignMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHYHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHYHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYHLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softMartingaleSignMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHYHBees(on root: SCNNode) {
        if root.childNode(withName: "htHYHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYHBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softMartingaleSignMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYHDew(on root: SCNNode) {
        if root.childNode(withName: "htHYHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYHDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softMartingaleSignMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHYHGrass(on root: SCNNode) {
        if root.childNode(withName: "htHYHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYHGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softMartingaleSignMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHYHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHYHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYHButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softMartingaleSignMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYHStone(on root: SCNNode) {
        if root.childNode(withName: "htHYHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYHStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softMartingaleSignMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHYHSoil(on root: SCNNode) {
        if root.childNode(withName: "htHYHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYHSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMartingaleSignMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYHCloth(on root: SCNNode) {
        if root.childNode(withName: "htHYHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYHCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMartingaleSignMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYHBase(on root: SCNNode) {
        if root.childNode(withName: "htHYHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYHBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMartingaleSignMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYHShadow(on root: SCNNode) {
        if root.childNode(withName: "htHYHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYHShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMartingaleSignMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMartingaleSignMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
