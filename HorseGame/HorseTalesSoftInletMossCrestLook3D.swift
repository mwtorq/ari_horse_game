import SceneKit
import UIKit

/// Soft HT SoftInletMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftInletMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHciBlooms(on: root)
        addHciStems(on: root)
        addHciLeaves(on: root)
        addHciBees(on: root)
        addHciDew(on: root)
        addHciGrass(on: root)
        addHciButterfly(on: root)
        addHciStone(on: root)
        addHciSoil(on: root)
        addHciCloth(on: root)
        addHciBase(on: root)
        addHciShadow(on: root)
        polishSoftInletMossCrestMaterials(on: root)
    }

    private static func addHciBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHciBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHciBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softInletMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHciStems(on root: SCNNode) {
        if root.childNode(withName: "htHciStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHciStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softInletMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHciLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHciLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHciLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softInletMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHciBees(on root: SCNNode) {
        if root.childNode(withName: "htHciBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHciBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softInletMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHciDew(on root: SCNNode) {
        if root.childNode(withName: "htHciDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHciDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softInletMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHciGrass(on root: SCNNode) {
        if root.childNode(withName: "htHciGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHciGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softInletMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHciButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHciButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHciButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softInletMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHciStone(on root: SCNNode) {
        if root.childNode(withName: "htHciStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHciStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softInletMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHciSoil(on root: SCNNode) {
        if root.childNode(withName: "htHciSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHciSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softInletMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHciCloth(on root: SCNNode) {
        if root.childNode(withName: "htHciCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHciCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softInletMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHciBase(on root: SCNNode) {
        if root.childNode(withName: "htHciBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHciBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softInletMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHciShadow(on root: SCNNode) {
        if root.childNode(withName: "htHciShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHciShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softInletMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftInletMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
