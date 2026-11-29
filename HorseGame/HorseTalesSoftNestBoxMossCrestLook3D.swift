import SceneKit
import UIKit

/// Soft HT SoftNestBoxMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNestBoxMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTaeBlooms(on: root)
        addTaeStems(on: root)
        addTaeLeaves(on: root)
        addTaeBees(on: root)
        addTaeDew(on: root)
        addTaeGrass(on: root)
        addTaeButterfly(on: root)
        addTaeStone(on: root)
        addTaeSoil(on: root)
        addTaeCloth(on: root)
        addTaeBase(on: root)
        addTaeShadow(on: root)
        polishSoftNestBoxMossCrestMaterials(on: root)
    }

    private static func addTaeBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTaeBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTaeBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softNestBoxMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTaeStems(on root: SCNNode) {
        if root.childNode(withName: "htTaeStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTaeStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softNestBoxMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTaeLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTaeLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTaeLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softNestBoxMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTaeBees(on root: SCNNode) {
        if root.childNode(withName: "htTaeBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTaeBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softNestBoxMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTaeDew(on root: SCNNode) {
        if root.childNode(withName: "htTaeDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTaeDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softNestBoxMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTaeGrass(on root: SCNNode) {
        if root.childNode(withName: "htTaeGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTaeGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softNestBoxMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTaeButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTaeButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTaeButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softNestBoxMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTaeStone(on root: SCNNode) {
        if root.childNode(withName: "htTaeStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTaeStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softNestBoxMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTaeSoil(on root: SCNNode) {
        if root.childNode(withName: "htTaeSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTaeSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNestBoxMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTaeCloth(on root: SCNNode) {
        if root.childNode(withName: "htTaeCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTaeCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNestBoxMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTaeBase(on root: SCNNode) {
        if root.childNode(withName: "htTaeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTaeBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNestBoxMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTaeShadow(on root: SCNNode) {
        if root.childNode(withName: "htTaeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTaeShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNestBoxMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNestBoxMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
