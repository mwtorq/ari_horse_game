import SceneKit
import UIKit

/// Soft HT SoftEmblemLoopBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEmblemLoopBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJUQBlooms(on: root)
        addJUQStems(on: root)
        addJUQLeaves(on: root)
        addJUQBees(on: root)
        addJUQDew(on: root)
        addJUQGrass(on: root)
        addJUQButterfly(on: root)
        addJUQStone(on: root)
        addJUQSoil(on: root)
        addJUQCloth(on: root)
        addJUQBase(on: root)
        addJUQShadow(on: root)
        polishSoftEmblemLoopBarnMossCrestMaterials(on: root)
    }

    private static func addJUQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJUQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUQBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softEmblemLoopBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJUQStems(on root: SCNNode) {
        if root.childNode(withName: "htJUQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUQStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softEmblemLoopBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJUQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJUQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUQLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softEmblemLoopBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJUQBees(on root: SCNNode) {
        if root.childNode(withName: "htJUQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUQBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softEmblemLoopBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJUQDew(on root: SCNNode) {
        if root.childNode(withName: "htJUQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUQDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softEmblemLoopBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJUQGrass(on root: SCNNode) {
        if root.childNode(withName: "htJUQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUQGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softEmblemLoopBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJUQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJUQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUQButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softEmblemLoopBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJUQStone(on root: SCNNode) {
        if root.childNode(withName: "htJUQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUQStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softEmblemLoopBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJUQSoil(on root: SCNNode) {
        if root.childNode(withName: "htJUQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUQSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softEmblemLoopBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJUQCloth(on root: SCNNode) {
        if root.childNode(withName: "htJUQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUQCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softEmblemLoopBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJUQBase(on root: SCNNode) {
        if root.childNode(withName: "htJUQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUQBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softEmblemLoopBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJUQShadow(on root: SCNNode) {
        if root.childNode(withName: "htJUQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUQShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softEmblemLoopBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEmblemLoopBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
