import SceneKit
import UIKit

/// Soft HT SoftSketchPadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSketchPadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addUkiBlooms(on: root)
        addUkiStems(on: root)
        addUkiLeaves(on: root)
        addUkiBees(on: root)
        addUkiDew(on: root)
        addUkiGrass(on: root)
        addUkiButterfly(on: root)
        addUkiStone(on: root)
        addUkiSoil(on: root)
        addUkiCloth(on: root)
        addUkiBase(on: root)
        addUkiShadow(on: root)
        polishSoftSketchPadMossCrestMaterials(on: root)
    }

    private static func addUkiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htUkiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUkiBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softSketchPadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUkiStems(on root: SCNNode) {
        if root.childNode(withName: "htUkiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUkiStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softSketchPadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUkiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htUkiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUkiLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softSketchPadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addUkiBees(on root: SCNNode) {
        if root.childNode(withName: "htUkiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUkiBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softSketchPadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUkiDew(on root: SCNNode) {
        if root.childNode(withName: "htUkiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUkiDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softSketchPadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addUkiGrass(on root: SCNNode) {
        if root.childNode(withName: "htUkiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUkiGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softSketchPadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addUkiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htUkiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUkiButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softSketchPadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUkiStone(on root: SCNNode) {
        if root.childNode(withName: "htUkiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUkiStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softSketchPadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUkiSoil(on root: SCNNode) {
        if root.childNode(withName: "htUkiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUkiSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSketchPadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUkiCloth(on root: SCNNode) {
        if root.childNode(withName: "htUkiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUkiCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSketchPadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUkiBase(on root: SCNNode) {
        if root.childNode(withName: "htUkiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUkiBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSketchPadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUkiShadow(on root: SCNNode) {
        if root.childNode(withName: "htUkiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUkiShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSketchPadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSketchPadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
