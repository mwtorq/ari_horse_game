import SceneKit
import UIKit

/// Soft HT SoftMaidenFernCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMaidenFernCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMxaBlooms(on: root)
        addMxaStems(on: root)
        addMxaLeaves(on: root)
        addMxaBees(on: root)
        addMxaDew(on: root)
        addMxaGrass(on: root)
        addMxaButterfly(on: root)
        addMxaStone(on: root)
        addMxaSoil(on: root)
        addMxaCloth(on: root)
        addMxaBase(on: root)
        addMxaShadow(on: root)
        polishSoftMaidenFernCrestMaterials(on: root)
    }

    private static func addMxaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMxaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMxaBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMaidenFernCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMxaStems(on root: SCNNode) {
        if root.childNode(withName: "htMxaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMxaStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMaidenFernCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMxaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMxaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMxaLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMaidenFernCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMxaBees(on root: SCNNode) {
        if root.childNode(withName: "htMxaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMxaBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMaidenFernCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMxaDew(on root: SCNNode) {
        if root.childNode(withName: "htMxaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMxaDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMaidenFernCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMxaGrass(on root: SCNNode) {
        if root.childNode(withName: "htMxaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMxaGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMaidenFernCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMxaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMxaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMxaButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMaidenFernCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMxaStone(on root: SCNNode) {
        if root.childNode(withName: "htMxaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMxaStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMaidenFernCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMxaSoil(on root: SCNNode) {
        if root.childNode(withName: "htMxaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMxaSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMaidenFernCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMxaCloth(on root: SCNNode) {
        if root.childNode(withName: "htMxaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMxaCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMaidenFernCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMxaBase(on root: SCNNode) {
        if root.childNode(withName: "htMxaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMxaBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMaidenFernCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMxaShadow(on root: SCNNode) {
        if root.childNode(withName: "htMxaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMxaShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMaidenFernCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMaidenFernCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
