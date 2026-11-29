import SceneKit
import UIKit

/// Soft HT SoftCliffbankMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCliffbankMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCciBlooms(on: root)
        addCciStems(on: root)
        addCciLeaves(on: root)
        addCciBees(on: root)
        addCciDew(on: root)
        addCciGrass(on: root)
        addCciButterfly(on: root)
        addCciStone(on: root)
        addCciSoil(on: root)
        addCciCloth(on: root)
        addCciBase(on: root)
        addCciShadow(on: root)
        polishSoftCliffbankMossCrestMaterials(on: root)
    }

    private static func addCciBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCciBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCciBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softCliffbankMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCciStems(on root: SCNNode) {
        if root.childNode(withName: "htCciStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCciStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softCliffbankMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCciLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCciLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCciLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softCliffbankMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCciBees(on root: SCNNode) {
        if root.childNode(withName: "htCciBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCciBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softCliffbankMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCciDew(on root: SCNNode) {
        if root.childNode(withName: "htCciDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCciDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softCliffbankMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCciGrass(on root: SCNNode) {
        if root.childNode(withName: "htCciGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCciGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softCliffbankMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCciButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCciButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCciButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softCliffbankMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCciStone(on root: SCNNode) {
        if root.childNode(withName: "htCciStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCciStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softCliffbankMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCciSoil(on root: SCNNode) {
        if root.childNode(withName: "htCciSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCciSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCliffbankMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCciCloth(on root: SCNNode) {
        if root.childNode(withName: "htCciCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCciCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCliffbankMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCciBase(on root: SCNNode) {
        if root.childNode(withName: "htCciBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCciBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCliffbankMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCciShadow(on root: SCNNode) {
        if root.childNode(withName: "htCciShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCciShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCliffbankMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCliffbankMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
