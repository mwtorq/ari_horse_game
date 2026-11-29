import SceneKit
import UIKit

/// Soft HT SoftGlacierMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGlacierMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGswBlooms(on: root)
        addGswStems(on: root)
        addGswLeaves(on: root)
        addGswBees(on: root)
        addGswDew(on: root)
        addGswGrass(on: root)
        addGswButterfly(on: root)
        addGswStone(on: root)
        addGswSoil(on: root)
        addGswCloth(on: root)
        addGswBase(on: root)
        addGswShadow(on: root)
        polishSoftGlacierMossCrestMaterials(on: root)
    }

    private static func addGswBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGswBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGswBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softGlacierMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGswStems(on root: SCNNode) {
        if root.childNode(withName: "htGswStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGswStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softGlacierMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGswLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGswLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGswLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softGlacierMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGswBees(on root: SCNNode) {
        if root.childNode(withName: "htGswBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGswBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softGlacierMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGswDew(on root: SCNNode) {
        if root.childNode(withName: "htGswDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGswDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softGlacierMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGswGrass(on root: SCNNode) {
        if root.childNode(withName: "htGswGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGswGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softGlacierMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGswButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGswButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGswButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softGlacierMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGswStone(on root: SCNNode) {
        if root.childNode(withName: "htGswStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGswStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softGlacierMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGswSoil(on root: SCNNode) {
        if root.childNode(withName: "htGswSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGswSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGlacierMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGswCloth(on root: SCNNode) {
        if root.childNode(withName: "htGswCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGswCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGlacierMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGswBase(on root: SCNNode) {
        if root.childNode(withName: "htGswBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGswBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGlacierMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGswShadow(on root: SCNNode) {
        if root.childNode(withName: "htGswShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGswShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGlacierMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGlacierMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
