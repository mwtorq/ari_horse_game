import SceneKit
import UIKit

/// Soft HT SoftOstrichFernCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOstrichFernCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addOxaBlooms(on: root)
        addOxaStems(on: root)
        addOxaLeaves(on: root)
        addOxaBees(on: root)
        addOxaDew(on: root)
        addOxaGrass(on: root)
        addOxaButterfly(on: root)
        addOxaStone(on: root)
        addOxaSoil(on: root)
        addOxaCloth(on: root)
        addOxaBase(on: root)
        addOxaShadow(on: root)
        polishSoftOstrichFernCrestMaterials(on: root)
    }

    private static func addOxaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOxaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOxaBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softOstrichFernCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOxaStems(on root: SCNNode) {
        if root.childNode(withName: "htOxaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOxaStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softOstrichFernCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOxaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOxaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOxaLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softOstrichFernCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOxaBees(on root: SCNNode) {
        if root.childNode(withName: "htOxaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOxaBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softOstrichFernCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOxaDew(on root: SCNNode) {
        if root.childNode(withName: "htOxaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOxaDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softOstrichFernCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOxaGrass(on root: SCNNode) {
        if root.childNode(withName: "htOxaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOxaGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softOstrichFernCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOxaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOxaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOxaButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softOstrichFernCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOxaStone(on root: SCNNode) {
        if root.childNode(withName: "htOxaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOxaStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softOstrichFernCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOxaSoil(on root: SCNNode) {
        if root.childNode(withName: "htOxaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOxaSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOstrichFernCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOxaCloth(on root: SCNNode) {
        if root.childNode(withName: "htOxaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOxaCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOstrichFernCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOxaBase(on root: SCNNode) {
        if root.childNode(withName: "htOxaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOxaBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOstrichFernCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOxaShadow(on root: SCNNode) {
        if root.childNode(withName: "htOxaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOxaShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOstrichFernCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOstrichFernCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
