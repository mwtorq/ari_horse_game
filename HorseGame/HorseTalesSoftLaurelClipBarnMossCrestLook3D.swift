import SceneKit
import UIKit

/// Soft HT SoftLaurelClipBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLaurelClipBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJEQBlooms(on: root)
        addJEQStems(on: root)
        addJEQLeaves(on: root)
        addJEQBees(on: root)
        addJEQDew(on: root)
        addJEQGrass(on: root)
        addJEQButterfly(on: root)
        addJEQStone(on: root)
        addJEQSoil(on: root)
        addJEQCloth(on: root)
        addJEQBase(on: root)
        addJEQShadow(on: root)
        polishSoftLaurelClipBarnMossCrestMaterials(on: root)
    }

    private static func addJEQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJEQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEQBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softLaurelClipBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJEQStems(on root: SCNNode) {
        if root.childNode(withName: "htJEQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEQStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softLaurelClipBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJEQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJEQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEQLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softLaurelClipBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJEQBees(on root: SCNNode) {
        if root.childNode(withName: "htJEQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEQBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softLaurelClipBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJEQDew(on root: SCNNode) {
        if root.childNode(withName: "htJEQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEQDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softLaurelClipBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJEQGrass(on root: SCNNode) {
        if root.childNode(withName: "htJEQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEQGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softLaurelClipBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJEQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJEQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEQButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softLaurelClipBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJEQStone(on root: SCNNode) {
        if root.childNode(withName: "htJEQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEQStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softLaurelClipBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJEQSoil(on root: SCNNode) {
        if root.childNode(withName: "htJEQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEQSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLaurelClipBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJEQCloth(on root: SCNNode) {
        if root.childNode(withName: "htJEQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEQCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLaurelClipBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJEQBase(on root: SCNNode) {
        if root.childNode(withName: "htJEQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEQBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLaurelClipBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJEQShadow(on root: SCNNode) {
        if root.childNode(withName: "htJEQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEQShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLaurelClipBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLaurelClipBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
