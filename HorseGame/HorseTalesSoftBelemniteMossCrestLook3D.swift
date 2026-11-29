import SceneKit
import UIKit

/// Soft HT SoftBelemniteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBelemniteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIeiBlooms(on: root)
        addIeiStems(on: root)
        addIeiLeaves(on: root)
        addIeiBees(on: root)
        addIeiDew(on: root)
        addIeiGrass(on: root)
        addIeiButterfly(on: root)
        addIeiStone(on: root)
        addIeiSoil(on: root)
        addIeiCloth(on: root)
        addIeiBase(on: root)
        addIeiShadow(on: root)
        polishSoftBelemniteMossCrestMaterials(on: root)
    }

    private static func addIeiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIeiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIeiBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBelemniteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIeiStems(on root: SCNNode) {
        if root.childNode(withName: "htIeiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIeiStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBelemniteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIeiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIeiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIeiLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBelemniteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIeiBees(on root: SCNNode) {
        if root.childNode(withName: "htIeiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIeiBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBelemniteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIeiDew(on root: SCNNode) {
        if root.childNode(withName: "htIeiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIeiDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBelemniteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIeiGrass(on root: SCNNode) {
        if root.childNode(withName: "htIeiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIeiGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBelemniteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIeiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIeiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIeiButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBelemniteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIeiStone(on root: SCNNode) {
        if root.childNode(withName: "htIeiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIeiStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBelemniteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIeiSoil(on root: SCNNode) {
        if root.childNode(withName: "htIeiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIeiSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBelemniteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIeiCloth(on root: SCNNode) {
        if root.childNode(withName: "htIeiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIeiCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBelemniteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIeiBase(on root: SCNNode) {
        if root.childNode(withName: "htIeiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIeiBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBelemniteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIeiShadow(on root: SCNNode) {
        if root.childNode(withName: "htIeiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIeiShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBelemniteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBelemniteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
