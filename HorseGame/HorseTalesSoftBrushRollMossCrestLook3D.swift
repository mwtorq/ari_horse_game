import SceneKit
import UIKit

/// Soft HT SoftBrushRollMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBrushRollMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addXkiBlooms(on: root)
        addXkiStems(on: root)
        addXkiLeaves(on: root)
        addXkiBees(on: root)
        addXkiDew(on: root)
        addXkiGrass(on: root)
        addXkiButterfly(on: root)
        addXkiStone(on: root)
        addXkiSoil(on: root)
        addXkiCloth(on: root)
        addXkiBase(on: root)
        addXkiShadow(on: root)
        polishSoftBrushRollMossCrestMaterials(on: root)
    }

    private static func addXkiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htXkiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXkiBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBrushRollMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXkiStems(on root: SCNNode) {
        if root.childNode(withName: "htXkiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXkiStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBrushRollMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXkiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htXkiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXkiLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBrushRollMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addXkiBees(on root: SCNNode) {
        if root.childNode(withName: "htXkiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXkiBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBrushRollMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXkiDew(on root: SCNNode) {
        if root.childNode(withName: "htXkiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXkiDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBrushRollMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addXkiGrass(on root: SCNNode) {
        if root.childNode(withName: "htXkiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXkiGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBrushRollMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addXkiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htXkiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXkiButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBrushRollMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXkiStone(on root: SCNNode) {
        if root.childNode(withName: "htXkiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXkiStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBrushRollMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXkiSoil(on root: SCNNode) {
        if root.childNode(withName: "htXkiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXkiSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBrushRollMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXkiCloth(on root: SCNNode) {
        if root.childNode(withName: "htXkiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXkiCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBrushRollMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXkiBase(on root: SCNNode) {
        if root.childNode(withName: "htXkiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXkiBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBrushRollMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXkiShadow(on root: SCNNode) {
        if root.childNode(withName: "htXkiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXkiShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBrushRollMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBrushRollMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
