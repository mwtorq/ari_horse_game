import SceneKit
import UIKit

/// Soft HT SoftCinnamonFernCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCinnamonFernCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIxaBlooms(on: root)
        addIxaStems(on: root)
        addIxaLeaves(on: root)
        addIxaBees(on: root)
        addIxaDew(on: root)
        addIxaGrass(on: root)
        addIxaButterfly(on: root)
        addIxaStone(on: root)
        addIxaSoil(on: root)
        addIxaCloth(on: root)
        addIxaBase(on: root)
        addIxaShadow(on: root)
        polishSoftCinnamonFernCrestMaterials(on: root)
    }

    private static func addIxaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIxaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIxaBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCinnamonFernCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIxaStems(on root: SCNNode) {
        if root.childNode(withName: "htIxaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIxaStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCinnamonFernCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIxaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIxaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIxaLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCinnamonFernCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIxaBees(on root: SCNNode) {
        if root.childNode(withName: "htIxaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIxaBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCinnamonFernCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIxaDew(on root: SCNNode) {
        if root.childNode(withName: "htIxaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIxaDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCinnamonFernCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIxaGrass(on root: SCNNode) {
        if root.childNode(withName: "htIxaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIxaGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCinnamonFernCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIxaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIxaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIxaButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCinnamonFernCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIxaStone(on root: SCNNode) {
        if root.childNode(withName: "htIxaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIxaStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCinnamonFernCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIxaSoil(on root: SCNNode) {
        if root.childNode(withName: "htIxaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIxaSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCinnamonFernCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIxaCloth(on root: SCNNode) {
        if root.childNode(withName: "htIxaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIxaCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCinnamonFernCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIxaBase(on root: SCNNode) {
        if root.childNode(withName: "htIxaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIxaBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCinnamonFernCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIxaShadow(on root: SCNNode) {
        if root.childNode(withName: "htIxaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIxaShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCinnamonFernCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCinnamonFernCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
