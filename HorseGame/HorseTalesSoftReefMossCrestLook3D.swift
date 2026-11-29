import SceneKit
import UIKit

/// Soft HT SoftReefMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftReefMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMciBlooms(on: root)
        addMciStems(on: root)
        addMciLeaves(on: root)
        addMciBees(on: root)
        addMciDew(on: root)
        addMciGrass(on: root)
        addMciButterfly(on: root)
        addMciStone(on: root)
        addMciSoil(on: root)
        addMciCloth(on: root)
        addMciBase(on: root)
        addMciShadow(on: root)
        polishSoftReefMossCrestMaterials(on: root)
    }

    private static func addMciBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMciBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMciBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softReefMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMciStems(on root: SCNNode) {
        if root.childNode(withName: "htMciStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMciStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softReefMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMciLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMciLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMciLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softReefMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMciBees(on root: SCNNode) {
        if root.childNode(withName: "htMciBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMciBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softReefMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMciDew(on root: SCNNode) {
        if root.childNode(withName: "htMciDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMciDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softReefMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMciGrass(on root: SCNNode) {
        if root.childNode(withName: "htMciGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMciGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softReefMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMciButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMciButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMciButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softReefMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMciStone(on root: SCNNode) {
        if root.childNode(withName: "htMciStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMciStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softReefMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMciSoil(on root: SCNNode) {
        if root.childNode(withName: "htMciSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMciSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softReefMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMciCloth(on root: SCNNode) {
        if root.childNode(withName: "htMciCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMciCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softReefMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMciBase(on root: SCNNode) {
        if root.childNode(withName: "htMciBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMciBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softReefMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMciShadow(on root: SCNNode) {
        if root.childNode(withName: "htMciShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMciShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softReefMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftReefMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
