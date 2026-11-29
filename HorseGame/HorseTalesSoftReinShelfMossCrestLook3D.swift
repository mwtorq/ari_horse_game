import SceneKit
import UIKit

/// Soft HT SoftReinShelfMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftReinShelfMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHUWBlooms(on: root)
        addHUWStems(on: root)
        addHUWLeaves(on: root)
        addHUWBees(on: root)
        addHUWDew(on: root)
        addHUWGrass(on: root)
        addHUWButterfly(on: root)
        addHUWStone(on: root)
        addHUWSoil(on: root)
        addHUWCloth(on: root)
        addHUWBase(on: root)
        addHUWShadow(on: root)
        polishSoftReinShelfMossCrestMaterials(on: root)
    }

    private static func addHUWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHUWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUWBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softReinShelfMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHUWStems(on root: SCNNode) {
        if root.childNode(withName: "htHUWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUWStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softReinShelfMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHUWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHUWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUWLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softReinShelfMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHUWBees(on root: SCNNode) {
        if root.childNode(withName: "htHUWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUWBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softReinShelfMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHUWDew(on root: SCNNode) {
        if root.childNode(withName: "htHUWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUWDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softReinShelfMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHUWGrass(on root: SCNNode) {
        if root.childNode(withName: "htHUWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUWGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softReinShelfMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHUWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHUWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUWButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softReinShelfMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHUWStone(on root: SCNNode) {
        if root.childNode(withName: "htHUWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUWStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softReinShelfMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHUWSoil(on root: SCNNode) {
        if root.childNode(withName: "htHUWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUWSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softReinShelfMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHUWCloth(on root: SCNNode) {
        if root.childNode(withName: "htHUWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUWCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softReinShelfMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHUWBase(on root: SCNNode) {
        if root.childNode(withName: "htHUWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUWBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softReinShelfMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHUWShadow(on root: SCNNode) {
        if root.childNode(withName: "htHUWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUWShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softReinShelfMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftReinShelfMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
