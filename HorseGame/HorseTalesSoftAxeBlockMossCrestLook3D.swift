import SceneKit
import UIKit

/// Soft HT SoftAxeBlockMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAxeBlockMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAqeBlooms(on: root)
        addAqeStems(on: root)
        addAqeLeaves(on: root)
        addAqeBees(on: root)
        addAqeDew(on: root)
        addAqeGrass(on: root)
        addAqeButterfly(on: root)
        addAqeStone(on: root)
        addAqeSoil(on: root)
        addAqeCloth(on: root)
        addAqeBase(on: root)
        addAqeShadow(on: root)
        polishSoftAxeBlockMossCrestMaterials(on: root)
    }

    private static func addAqeBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAqeBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAqeBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softAxeBlockMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAqeStems(on root: SCNNode) {
        if root.childNode(withName: "htAqeStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAqeStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softAxeBlockMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAqeLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAqeLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAqeLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softAxeBlockMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAqeBees(on root: SCNNode) {
        if root.childNode(withName: "htAqeBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAqeBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softAxeBlockMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAqeDew(on root: SCNNode) {
        if root.childNode(withName: "htAqeDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAqeDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softAxeBlockMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAqeGrass(on root: SCNNode) {
        if root.childNode(withName: "htAqeGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAqeGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softAxeBlockMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAqeButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAqeButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAqeButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softAxeBlockMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAqeStone(on root: SCNNode) {
        if root.childNode(withName: "htAqeStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAqeStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softAxeBlockMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAqeSoil(on root: SCNNode) {
        if root.childNode(withName: "htAqeSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAqeSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAxeBlockMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAqeCloth(on root: SCNNode) {
        if root.childNode(withName: "htAqeCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAqeCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAxeBlockMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAqeBase(on root: SCNNode) {
        if root.childNode(withName: "htAqeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAqeBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAxeBlockMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAqeShadow(on root: SCNNode) {
        if root.childNode(withName: "htAqeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAqeShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAxeBlockMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAxeBlockMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
