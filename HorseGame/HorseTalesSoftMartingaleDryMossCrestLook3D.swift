import SceneKit
import UIKit

/// Soft HT SoftMartingaleDryMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMartingaleDryMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHYQBlooms(on: root)
        addHYQStems(on: root)
        addHYQLeaves(on: root)
        addHYQBees(on: root)
        addHYQDew(on: root)
        addHYQGrass(on: root)
        addHYQButterfly(on: root)
        addHYQStone(on: root)
        addHYQSoil(on: root)
        addHYQCloth(on: root)
        addHYQBase(on: root)
        addHYQShadow(on: root)
        polishSoftMartingaleDryMossCrestMaterials(on: root)
    }

    private static func addHYQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHYQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYQBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softMartingaleDryMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYQStems(on root: SCNNode) {
        if root.childNode(withName: "htHYQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYQStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softMartingaleDryMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHYQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHYQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYQLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softMartingaleDryMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHYQBees(on root: SCNNode) {
        if root.childNode(withName: "htHYQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYQBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softMartingaleDryMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYQDew(on root: SCNNode) {
        if root.childNode(withName: "htHYQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYQDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softMartingaleDryMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHYQGrass(on root: SCNNode) {
        if root.childNode(withName: "htHYQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYQGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softMartingaleDryMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHYQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHYQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYQButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softMartingaleDryMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYQStone(on root: SCNNode) {
        if root.childNode(withName: "htHYQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYQStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softMartingaleDryMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHYQSoil(on root: SCNNode) {
        if root.childNode(withName: "htHYQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYQSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMartingaleDryMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYQCloth(on root: SCNNode) {
        if root.childNode(withName: "htHYQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYQCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMartingaleDryMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYQBase(on root: SCNNode) {
        if root.childNode(withName: "htHYQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYQBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMartingaleDryMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYQShadow(on root: SCNNode) {
        if root.childNode(withName: "htHYQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYQShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMartingaleDryMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMartingaleDryMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
