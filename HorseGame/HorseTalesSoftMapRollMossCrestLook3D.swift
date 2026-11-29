import SceneKit
import UIKit

/// Soft HT SoftMapRollMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMapRollMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEsiBlooms(on: root)
        addEsiStems(on: root)
        addEsiLeaves(on: root)
        addEsiBees(on: root)
        addEsiDew(on: root)
        addEsiGrass(on: root)
        addEsiButterfly(on: root)
        addEsiStone(on: root)
        addEsiSoil(on: root)
        addEsiCloth(on: root)
        addEsiBase(on: root)
        addEsiShadow(on: root)
        polishSoftMapRollMossCrestMaterials(on: root)
    }

    private static func addEsiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEsiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEsiBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softMapRollMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEsiStems(on root: SCNNode) {
        if root.childNode(withName: "htEsiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEsiStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softMapRollMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEsiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEsiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEsiLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softMapRollMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEsiBees(on root: SCNNode) {
        if root.childNode(withName: "htEsiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEsiBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softMapRollMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEsiDew(on root: SCNNode) {
        if root.childNode(withName: "htEsiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEsiDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softMapRollMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEsiGrass(on root: SCNNode) {
        if root.childNode(withName: "htEsiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEsiGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softMapRollMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEsiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEsiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEsiButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softMapRollMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEsiStone(on root: SCNNode) {
        if root.childNode(withName: "htEsiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEsiStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softMapRollMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEsiSoil(on root: SCNNode) {
        if root.childNode(withName: "htEsiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEsiSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMapRollMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEsiCloth(on root: SCNNode) {
        if root.childNode(withName: "htEsiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEsiCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMapRollMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEsiBase(on root: SCNNode) {
        if root.childNode(withName: "htEsiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEsiBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMapRollMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEsiShadow(on root: SCNNode) {
        if root.childNode(withName: "htEsiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEsiShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMapRollMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMapRollMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
