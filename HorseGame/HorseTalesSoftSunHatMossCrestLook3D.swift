import SceneKit
import UIKit

/// Soft HT SoftSunHatMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSunHatMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFkiBlooms(on: root)
        addFkiStems(on: root)
        addFkiLeaves(on: root)
        addFkiBees(on: root)
        addFkiDew(on: root)
        addFkiGrass(on: root)
        addFkiButterfly(on: root)
        addFkiStone(on: root)
        addFkiSoil(on: root)
        addFkiCloth(on: root)
        addFkiBase(on: root)
        addFkiShadow(on: root)
        polishSoftSunHatMossCrestMaterials(on: root)
    }

    private static func addFkiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFkiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFkiBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softSunHatMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFkiStems(on root: SCNNode) {
        if root.childNode(withName: "htFkiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFkiStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softSunHatMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFkiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFkiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFkiLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softSunHatMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFkiBees(on root: SCNNode) {
        if root.childNode(withName: "htFkiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFkiBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softSunHatMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFkiDew(on root: SCNNode) {
        if root.childNode(withName: "htFkiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFkiDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softSunHatMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFkiGrass(on root: SCNNode) {
        if root.childNode(withName: "htFkiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFkiGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softSunHatMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFkiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFkiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFkiButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softSunHatMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFkiStone(on root: SCNNode) {
        if root.childNode(withName: "htFkiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFkiStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softSunHatMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFkiSoil(on root: SCNNode) {
        if root.childNode(withName: "htFkiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFkiSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSunHatMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFkiCloth(on root: SCNNode) {
        if root.childNode(withName: "htFkiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFkiCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSunHatMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFkiBase(on root: SCNNode) {
        if root.childNode(withName: "htFkiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFkiBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSunHatMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFkiShadow(on root: SCNNode) {
        if root.childNode(withName: "htFkiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFkiShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSunHatMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSunHatMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
