import SceneKit
import UIKit

/// Soft HT SoftShoalMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShoalMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLciBlooms(on: root)
        addLciStems(on: root)
        addLciLeaves(on: root)
        addLciBees(on: root)
        addLciDew(on: root)
        addLciGrass(on: root)
        addLciButterfly(on: root)
        addLciStone(on: root)
        addLciSoil(on: root)
        addLciCloth(on: root)
        addLciBase(on: root)
        addLciShadow(on: root)
        polishSoftShoalMossCrestMaterials(on: root)
    }

    private static func addLciBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLciBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLciBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softShoalMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLciStems(on root: SCNNode) {
        if root.childNode(withName: "htLciStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLciStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softShoalMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLciLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLciLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLciLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softShoalMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLciBees(on root: SCNNode) {
        if root.childNode(withName: "htLciBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLciBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softShoalMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLciDew(on root: SCNNode) {
        if root.childNode(withName: "htLciDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLciDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softShoalMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLciGrass(on root: SCNNode) {
        if root.childNode(withName: "htLciGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLciGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softShoalMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLciButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLciButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLciButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softShoalMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLciStone(on root: SCNNode) {
        if root.childNode(withName: "htLciStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLciStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softShoalMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLciSoil(on root: SCNNode) {
        if root.childNode(withName: "htLciSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLciSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softShoalMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLciCloth(on root: SCNNode) {
        if root.childNode(withName: "htLciCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLciCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softShoalMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLciBase(on root: SCNNode) {
        if root.childNode(withName: "htLciBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLciBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softShoalMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLciShadow(on root: SCNNode) {
        if root.childNode(withName: "htLciShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLciShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softShoalMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShoalMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
