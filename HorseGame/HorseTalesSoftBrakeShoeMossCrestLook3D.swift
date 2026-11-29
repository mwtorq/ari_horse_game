import SceneKit
import UIKit

/// Soft HT SoftBrakeShoeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBrakeShoeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWdwBlooms(on: root)
        addWdwStems(on: root)
        addWdwLeaves(on: root)
        addWdwBees(on: root)
        addWdwDew(on: root)
        addWdwGrass(on: root)
        addWdwButterfly(on: root)
        addWdwStone(on: root)
        addWdwSoil(on: root)
        addWdwCloth(on: root)
        addWdwBase(on: root)
        addWdwShadow(on: root)
        polishSoftBrakeShoeMossCrestMaterials(on: root)
    }

    private static func addWdwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWdwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWdwBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBrakeShoeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWdwStems(on root: SCNNode) {
        if root.childNode(withName: "htWdwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWdwStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBrakeShoeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWdwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWdwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWdwLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBrakeShoeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWdwBees(on root: SCNNode) {
        if root.childNode(withName: "htWdwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWdwBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBrakeShoeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWdwDew(on root: SCNNode) {
        if root.childNode(withName: "htWdwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWdwDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBrakeShoeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWdwGrass(on root: SCNNode) {
        if root.childNode(withName: "htWdwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWdwGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBrakeShoeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWdwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWdwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWdwButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBrakeShoeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWdwStone(on root: SCNNode) {
        if root.childNode(withName: "htWdwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWdwStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBrakeShoeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWdwSoil(on root: SCNNode) {
        if root.childNode(withName: "htWdwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWdwSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBrakeShoeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWdwCloth(on root: SCNNode) {
        if root.childNode(withName: "htWdwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWdwCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBrakeShoeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWdwBase(on root: SCNNode) {
        if root.childNode(withName: "htWdwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWdwBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBrakeShoeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWdwShadow(on root: SCNNode) {
        if root.childNode(withName: "htWdwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWdwShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBrakeShoeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBrakeShoeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
