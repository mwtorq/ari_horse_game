import SceneKit
import UIKit

/// Soft HT SoftEaselMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEaselMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addYkiBlooms(on: root)
        addYkiStems(on: root)
        addYkiLeaves(on: root)
        addYkiBees(on: root)
        addYkiDew(on: root)
        addYkiGrass(on: root)
        addYkiButterfly(on: root)
        addYkiStone(on: root)
        addYkiSoil(on: root)
        addYkiCloth(on: root)
        addYkiBase(on: root)
        addYkiShadow(on: root)
        polishSoftEaselMossCrestMaterials(on: root)
    }

    private static func addYkiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYkiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYkiBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softEaselMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYkiStems(on root: SCNNode) {
        if root.childNode(withName: "htYkiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYkiStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softEaselMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYkiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYkiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYkiLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softEaselMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYkiBees(on root: SCNNode) {
        if root.childNode(withName: "htYkiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYkiBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softEaselMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYkiDew(on root: SCNNode) {
        if root.childNode(withName: "htYkiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYkiDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softEaselMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYkiGrass(on root: SCNNode) {
        if root.childNode(withName: "htYkiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYkiGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softEaselMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYkiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYkiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYkiButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softEaselMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYkiStone(on root: SCNNode) {
        if root.childNode(withName: "htYkiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYkiStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softEaselMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYkiSoil(on root: SCNNode) {
        if root.childNode(withName: "htYkiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYkiSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEaselMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYkiCloth(on root: SCNNode) {
        if root.childNode(withName: "htYkiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYkiCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEaselMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYkiBase(on root: SCNNode) {
        if root.childNode(withName: "htYkiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYkiBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEaselMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYkiShadow(on root: SCNNode) {
        if root.childNode(withName: "htYkiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYkiShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEaselMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEaselMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
