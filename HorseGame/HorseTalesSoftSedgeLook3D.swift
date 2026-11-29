import SceneKit
import UIKit

/// Soft HT SoftSedge accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSedgeLook3D {

    static func applyAll(on root: SCNNode) {
        addSsgBlooms(on: root)
        addSsgStems(on: root)
        addSsgLeaves(on: root)
        addSsgBees(on: root)
        addSsgDew(on: root)
        addSsgGrass(on: root)
        addSsgButterfly(on: root)
        addSsgStone(on: root)
        addSsgSoil(on: root)
        addSsgCloth(on: root)
        addSsgBase(on: root)
        addSsgShadow(on: root)
        polishSoftSedgeMaterials(on: root)
    }

    private static func addSsgBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSsgBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsgBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softSedgeBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.2, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSsgStems(on root: SCNNode) {
        if root.childNode(withName: "htSsgStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsgStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softSedgeStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.1, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSsgLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSsgLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsgLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softSedgeLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.23, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSsgBees(on root: SCNNode) {
        if root.childNode(withName: "htSsgBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsgBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softSedgeBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.3, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSsgDew(on root: SCNNode) {
        if root.childNode(withName: "htSsgDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsgDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softSedgeDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.11, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSsgGrass(on root: SCNNode) {
        if root.childNode(withName: "htSsgGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsgGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softSedgeGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.22, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSsgButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSsgButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsgButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softSedgeButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.36, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSsgStone(on root: SCNNode) {
        if root.childNode(withName: "htSsgStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsgStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softSedgeStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSsgSoil(on root: SCNNode) {
        if root.childNode(withName: "htSsgSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsgSoil"
        let p = WorldCoords3D.place(.beach)
        let so = GeometryKit3D.softSedgeSoil()
        so.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addSsgCloth(on root: SCNNode) {
        if root.childNode(withName: "htSsgCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsgCloth"
        let p = WorldCoords3D.place(.beach)
        let c = GeometryKit3D.softSedgeCloth()
        c.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addSsgBase(on root: SCNNode) {
        if root.childNode(withName: "htSsgBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsgBase"
        let p = WorldCoords3D.place(.beach)
        let b = GeometryKit3D.softSedgeBase()
        b.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addSsgShadow(on root: SCNNode) {
        if root.childNode(withName: "htSsgShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsgShadow"
        let p = WorldCoords3D.place(.beach)
        let sh = GeometryKit3D.softSedgeShadow()
        sh.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishSoftSedgeMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
