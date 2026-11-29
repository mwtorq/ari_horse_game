import SceneKit
import UIKit

/// Soft HT SoftNeedleEyeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNeedleEyeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKDBBlooms(on: root)
        addKDBStems(on: root)
        addKDBLeaves(on: root)
        addKDBBees(on: root)
        addKDBDew(on: root)
        addKDBGrass(on: root)
        addKDBButterfly(on: root)
        addKDBStone(on: root)
        addKDBSoil(on: root)
        addKDBCloth(on: root)
        addKDBBase(on: root)
        addKDBShadow(on: root)
        polishSoftNeedleEyeBarnMossCrestMaterials(on: root)
    }

    private static func addKDBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKDBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDBBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softNeedleEyeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDBStems(on root: SCNNode) {
        if root.childNode(withName: "htKDBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDBStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softNeedleEyeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKDBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKDBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDBLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softNeedleEyeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKDBBees(on root: SCNNode) {
        if root.childNode(withName: "htKDBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDBBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softNeedleEyeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDBDew(on root: SCNNode) {
        if root.childNode(withName: "htKDBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDBDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softNeedleEyeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKDBGrass(on root: SCNNode) {
        if root.childNode(withName: "htKDBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDBGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softNeedleEyeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKDBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKDBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDBButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softNeedleEyeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDBStone(on root: SCNNode) {
        if root.childNode(withName: "htKDBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDBStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softNeedleEyeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKDBSoil(on root: SCNNode) {
        if root.childNode(withName: "htKDBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDBSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNeedleEyeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDBCloth(on root: SCNNode) {
        if root.childNode(withName: "htKDBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDBCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNeedleEyeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDBBase(on root: SCNNode) {
        if root.childNode(withName: "htKDBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDBBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNeedleEyeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDBShadow(on root: SCNNode) {
        if root.childNode(withName: "htKDBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDBShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNeedleEyeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNeedleEyeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
