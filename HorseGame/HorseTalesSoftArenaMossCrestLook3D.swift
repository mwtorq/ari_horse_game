import SceneKit
import UIKit

/// Soft HT SoftArenaMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftArenaMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJbwBlooms(on: root)
        addJbwStems(on: root)
        addJbwLeaves(on: root)
        addJbwBees(on: root)
        addJbwDew(on: root)
        addJbwGrass(on: root)
        addJbwButterfly(on: root)
        addJbwStone(on: root)
        addJbwSoil(on: root)
        addJbwCloth(on: root)
        addJbwBase(on: root)
        addJbwShadow(on: root)
        polishSoftArenaMossCrestMaterials(on: root)
    }

    private static func addJbwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJbwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbwBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softArenaMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJbwStems(on root: SCNNode) {
        if root.childNode(withName: "htJbwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbwStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softArenaMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJbwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJbwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbwLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softArenaMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJbwBees(on root: SCNNode) {
        if root.childNode(withName: "htJbwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbwBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softArenaMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJbwDew(on root: SCNNode) {
        if root.childNode(withName: "htJbwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbwDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softArenaMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJbwGrass(on root: SCNNode) {
        if root.childNode(withName: "htJbwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbwGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softArenaMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJbwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJbwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbwButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softArenaMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJbwStone(on root: SCNNode) {
        if root.childNode(withName: "htJbwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbwStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softArenaMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJbwSoil(on root: SCNNode) {
        if root.childNode(withName: "htJbwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbwSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softArenaMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJbwCloth(on root: SCNNode) {
        if root.childNode(withName: "htJbwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbwCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softArenaMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJbwBase(on root: SCNNode) {
        if root.childNode(withName: "htJbwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbwBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softArenaMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJbwShadow(on root: SCNNode) {
        if root.childNode(withName: "htJbwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbwShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softArenaMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftArenaMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
