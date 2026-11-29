import SceneKit
import UIKit

/// Soft HT GingerRoot accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesGingerRootLook3D {

    static func applyAll(on root: SCNNode) {
        addGdrBlooms(on: root)
        addGdrStems(on: root)
        addGdrLeaves(on: root)
        addGdrBees(on: root)
        addGdrDew(on: root)
        addGdrGrass(on: root)
        addGdrButterfly(on: root)
        addGdrStone(on: root)
        addGdrSoil(on: root)
        addGdrCloth(on: root)
        addGdrBase(on: root)
        addGdrShadow(on: root)
        polishGingerRootMaterials(on: root)
    }

    private static func addGdrBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGdrBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGdrBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.gingerRootBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.1, p.z + 0.6 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGdrStems(on root: SCNNode) {
        if root.childNode(withName: "htGdrStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGdrStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.gingerRootStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.05, p.z + 0.6 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGdrLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGdrLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGdrLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.gingerRootLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.13, p.z + 0.55)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGdrBees(on root: SCNNode) {
        if root.childNode(withName: "htGdrBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGdrBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.gingerRootBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.16, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGdrDew(on root: SCNNode) {
        if root.childNode(withName: "htGdrDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGdrDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.gingerRootDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.06, p.z + 0.65)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGdrGrass(on root: SCNNode) {
        if root.childNode(withName: "htGdrGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGdrGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.gingerRootGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.12, p.z + 0.5)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGdrButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGdrButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGdrButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.gingerRootButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.22, p.z + 0.75)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGdrStone(on root: SCNNode) {
        if root.childNode(withName: "htGdrStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGdrStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.gingerRootStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.75)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGdrSoil(on root: SCNNode) {
        if root.childNode(withName: "htGdrSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGdrSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let so = GeometryKit3D.gingerRootSoil()
        so.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.65)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addGdrCloth(on root: SCNNode) {
        if root.childNode(withName: "htGdrCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGdrCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let c = GeometryKit3D.gingerRootCloth()
        c.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.65)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addGdrBase(on root: SCNNode) {
        if root.childNode(withName: "htGdrBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGdrBase"
        let p = WorldCoords3D.place(.frankGarden)
        let b = GeometryKit3D.gingerRootBase()
        b.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.65)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addGdrShadow(on root: SCNNode) {
        if root.childNode(withName: "htGdrShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGdrShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let sh = GeometryKit3D.gingerRootShadow()
        sh.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.65)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishGingerRootMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
