import SceneKit
import UIKit

/// Soft HT SoftMonolithMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMonolithMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKueBlooms(on: root)
        addKueStems(on: root)
        addKueLeaves(on: root)
        addKueBees(on: root)
        addKueDew(on: root)
        addKueGrass(on: root)
        addKueButterfly(on: root)
        addKueStone(on: root)
        addKueSoil(on: root)
        addKueCloth(on: root)
        addKueBase(on: root)
        addKueShadow(on: root)
        polishSoftMonolithMossCrestMaterials(on: root)
    }

    private static func addKueBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKueBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKueBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softMonolithMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKueStems(on root: SCNNode) {
        if root.childNode(withName: "htKueStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKueStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softMonolithMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKueLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKueLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKueLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softMonolithMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKueBees(on root: SCNNode) {
        if root.childNode(withName: "htKueBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKueBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softMonolithMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKueDew(on root: SCNNode) {
        if root.childNode(withName: "htKueDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKueDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softMonolithMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKueGrass(on root: SCNNode) {
        if root.childNode(withName: "htKueGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKueGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softMonolithMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKueButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKueButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKueButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softMonolithMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKueStone(on root: SCNNode) {
        if root.childNode(withName: "htKueStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKueStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softMonolithMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKueSoil(on root: SCNNode) {
        if root.childNode(withName: "htKueSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKueSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMonolithMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKueCloth(on root: SCNNode) {
        if root.childNode(withName: "htKueCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKueCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMonolithMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKueBase(on root: SCNNode) {
        if root.childNode(withName: "htKueBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKueBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMonolithMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKueShadow(on root: SCNNode) {
        if root.childNode(withName: "htKueShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKueShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMonolithMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMonolithMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
