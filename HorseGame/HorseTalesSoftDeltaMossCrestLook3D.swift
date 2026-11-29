import SceneKit
import UIKit

/// Soft HT SoftDeltaMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDeltaMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWpiBlooms(on: root)
        addWpiStems(on: root)
        addWpiLeaves(on: root)
        addWpiBees(on: root)
        addWpiDew(on: root)
        addWpiGrass(on: root)
        addWpiButterfly(on: root)
        addWpiStone(on: root)
        addWpiSoil(on: root)
        addWpiCloth(on: root)
        addWpiBase(on: root)
        addWpiShadow(on: root)
        polishSoftDeltaMossCrestMaterials(on: root)
    }

    private static func addWpiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWpiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWpiBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softDeltaMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWpiStems(on root: SCNNode) {
        if root.childNode(withName: "htWpiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWpiStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softDeltaMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWpiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWpiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWpiLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softDeltaMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWpiBees(on root: SCNNode) {
        if root.childNode(withName: "htWpiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWpiBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softDeltaMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWpiDew(on root: SCNNode) {
        if root.childNode(withName: "htWpiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWpiDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softDeltaMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWpiGrass(on root: SCNNode) {
        if root.childNode(withName: "htWpiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWpiGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softDeltaMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWpiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWpiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWpiButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softDeltaMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWpiStone(on root: SCNNode) {
        if root.childNode(withName: "htWpiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWpiStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softDeltaMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWpiSoil(on root: SCNNode) {
        if root.childNode(withName: "htWpiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWpiSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDeltaMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWpiCloth(on root: SCNNode) {
        if root.childNode(withName: "htWpiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWpiCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDeltaMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWpiBase(on root: SCNNode) {
        if root.childNode(withName: "htWpiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWpiBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDeltaMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWpiShadow(on root: SCNNode) {
        if root.childNode(withName: "htWpiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWpiShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDeltaMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDeltaMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
