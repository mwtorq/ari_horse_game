import SceneKit
import UIKit

/// Soft HT SoftGauzeRollMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGauzeRollMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCIHBlooms(on: root)
        addCIHStems(on: root)
        addCIHLeaves(on: root)
        addCIHBees(on: root)
        addCIHDew(on: root)
        addCIHGrass(on: root)
        addCIHButterfly(on: root)
        addCIHStone(on: root)
        addCIHSoil(on: root)
        addCIHCloth(on: root)
        addCIHBase(on: root)
        addCIHShadow(on: root)
        polishSoftGauzeRollMossCrestMaterials(on: root)
    }

    private static func addCIHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCIHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIHBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softGauzeRollMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCIHStems(on root: SCNNode) {
        if root.childNode(withName: "htCIHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIHStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softGauzeRollMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCIHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCIHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIHLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softGauzeRollMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCIHBees(on root: SCNNode) {
        if root.childNode(withName: "htCIHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIHBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softGauzeRollMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCIHDew(on root: SCNNode) {
        if root.childNode(withName: "htCIHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIHDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softGauzeRollMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCIHGrass(on root: SCNNode) {
        if root.childNode(withName: "htCIHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIHGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softGauzeRollMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCIHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCIHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIHButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softGauzeRollMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCIHStone(on root: SCNNode) {
        if root.childNode(withName: "htCIHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIHStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softGauzeRollMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCIHSoil(on root: SCNNode) {
        if root.childNode(withName: "htCIHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIHSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGauzeRollMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCIHCloth(on root: SCNNode) {
        if root.childNode(withName: "htCIHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIHCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGauzeRollMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCIHBase(on root: SCNNode) {
        if root.childNode(withName: "htCIHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIHBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGauzeRollMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCIHShadow(on root: SCNNode) {
        if root.childNode(withName: "htCIHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIHShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGauzeRollMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGauzeRollMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
