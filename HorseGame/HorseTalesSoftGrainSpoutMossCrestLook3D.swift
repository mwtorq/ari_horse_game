import SceneKit
import UIKit

/// Soft HT SoftGrainSpoutMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGrainSpoutMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGUDBlooms(on: root)
        addGUDStems(on: root)
        addGUDLeaves(on: root)
        addGUDBees(on: root)
        addGUDDew(on: root)
        addGUDGrass(on: root)
        addGUDButterfly(on: root)
        addGUDStone(on: root)
        addGUDSoil(on: root)
        addGUDCloth(on: root)
        addGUDBase(on: root)
        addGUDShadow(on: root)
        polishSoftGrainSpoutMossCrestMaterials(on: root)
    }

    private static func addGUDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGUDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUDBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softGrainSpoutMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUDStems(on root: SCNNode) {
        if root.childNode(withName: "htGUDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUDStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softGrainSpoutMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGUDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGUDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUDLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softGrainSpoutMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGUDBees(on root: SCNNode) {
        if root.childNode(withName: "htGUDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUDBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softGrainSpoutMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUDDew(on root: SCNNode) {
        if root.childNode(withName: "htGUDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUDDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softGrainSpoutMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGUDGrass(on root: SCNNode) {
        if root.childNode(withName: "htGUDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUDGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softGrainSpoutMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGUDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGUDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUDButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softGrainSpoutMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUDStone(on root: SCNNode) {
        if root.childNode(withName: "htGUDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUDStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softGrainSpoutMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGUDSoil(on root: SCNNode) {
        if root.childNode(withName: "htGUDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUDSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGrainSpoutMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUDCloth(on root: SCNNode) {
        if root.childNode(withName: "htGUDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUDCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGrainSpoutMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUDBase(on root: SCNNode) {
        if root.childNode(withName: "htGUDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUDBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGrainSpoutMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUDShadow(on root: SCNNode) {
        if root.childNode(withName: "htGUDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUDShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGrainSpoutMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGrainSpoutMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
