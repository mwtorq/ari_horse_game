import SceneKit
import UIKit

/// Soft HT SoftBaptisiaMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBaptisiaMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIkwBlooms(on: root)
        addIkwStems(on: root)
        addIkwLeaves(on: root)
        addIkwBees(on: root)
        addIkwDew(on: root)
        addIkwGrass(on: root)
        addIkwButterfly(on: root)
        addIkwStone(on: root)
        addIkwSoil(on: root)
        addIkwCloth(on: root)
        addIkwBase(on: root)
        addIkwShadow(on: root)
        polishSoftBaptisiaMossCrestMaterials(on: root)
    }

    private static func addIkwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIkwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIkwBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBaptisiaMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIkwStems(on root: SCNNode) {
        if root.childNode(withName: "htIkwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIkwStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBaptisiaMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIkwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIkwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIkwLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBaptisiaMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIkwBees(on root: SCNNode) {
        if root.childNode(withName: "htIkwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIkwBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBaptisiaMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIkwDew(on root: SCNNode) {
        if root.childNode(withName: "htIkwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIkwDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBaptisiaMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIkwGrass(on root: SCNNode) {
        if root.childNode(withName: "htIkwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIkwGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBaptisiaMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIkwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIkwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIkwButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBaptisiaMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIkwStone(on root: SCNNode) {
        if root.childNode(withName: "htIkwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIkwStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBaptisiaMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIkwSoil(on root: SCNNode) {
        if root.childNode(withName: "htIkwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIkwSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBaptisiaMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIkwCloth(on root: SCNNode) {
        if root.childNode(withName: "htIkwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIkwCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBaptisiaMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIkwBase(on root: SCNNode) {
        if root.childNode(withName: "htIkwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIkwBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBaptisiaMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIkwShadow(on root: SCNNode) {
        if root.childNode(withName: "htIkwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIkwShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBaptisiaMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBaptisiaMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
