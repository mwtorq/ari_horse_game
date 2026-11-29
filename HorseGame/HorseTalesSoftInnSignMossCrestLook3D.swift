import SceneKit
import UIKit

/// Soft HT SoftInnSignMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftInnSignMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addQfqBlooms(on: root)
        addQfqStems(on: root)
        addQfqLeaves(on: root)
        addQfqBees(on: root)
        addQfqDew(on: root)
        addQfqGrass(on: root)
        addQfqButterfly(on: root)
        addQfqStone(on: root)
        addQfqSoil(on: root)
        addQfqCloth(on: root)
        addQfqBase(on: root)
        addQfqShadow(on: root)
        polishSoftInnSignMossCrestMaterials(on: root)
    }

    private static func addQfqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htQfqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQfqBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softInnSignMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQfqStems(on root: SCNNode) {
        if root.childNode(withName: "htQfqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQfqStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softInnSignMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQfqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htQfqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQfqLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softInnSignMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addQfqBees(on root: SCNNode) {
        if root.childNode(withName: "htQfqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQfqBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softInnSignMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQfqDew(on root: SCNNode) {
        if root.childNode(withName: "htQfqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQfqDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softInnSignMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addQfqGrass(on root: SCNNode) {
        if root.childNode(withName: "htQfqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQfqGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softInnSignMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addQfqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htQfqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQfqButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softInnSignMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQfqStone(on root: SCNNode) {
        if root.childNode(withName: "htQfqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQfqStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softInnSignMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQfqSoil(on root: SCNNode) {
        if root.childNode(withName: "htQfqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQfqSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softInnSignMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQfqCloth(on root: SCNNode) {
        if root.childNode(withName: "htQfqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQfqCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softInnSignMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQfqBase(on root: SCNNode) {
        if root.childNode(withName: "htQfqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQfqBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softInnSignMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQfqShadow(on root: SCNNode) {
        if root.childNode(withName: "htQfqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQfqShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softInnSignMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftInnSignMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
