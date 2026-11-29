import SceneKit
import UIKit

/// Soft HT SoftIvoryMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIvoryMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAyiBlooms(on: root)
        addAyiStems(on: root)
        addAyiLeaves(on: root)
        addAyiBees(on: root)
        addAyiDew(on: root)
        addAyiGrass(on: root)
        addAyiButterfly(on: root)
        addAyiStone(on: root)
        addAyiSoil(on: root)
        addAyiCloth(on: root)
        addAyiBase(on: root)
        addAyiShadow(on: root)
        polishSoftIvoryMossCrestMaterials(on: root)
    }

    private static func addAyiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAyiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAyiBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softIvoryMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAyiStems(on root: SCNNode) {
        if root.childNode(withName: "htAyiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAyiStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softIvoryMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAyiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAyiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAyiLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softIvoryMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAyiBees(on root: SCNNode) {
        if root.childNode(withName: "htAyiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAyiBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softIvoryMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAyiDew(on root: SCNNode) {
        if root.childNode(withName: "htAyiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAyiDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softIvoryMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAyiGrass(on root: SCNNode) {
        if root.childNode(withName: "htAyiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAyiGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softIvoryMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAyiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAyiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAyiButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softIvoryMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAyiStone(on root: SCNNode) {
        if root.childNode(withName: "htAyiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAyiStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softIvoryMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAyiSoil(on root: SCNNode) {
        if root.childNode(withName: "htAyiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAyiSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softIvoryMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAyiCloth(on root: SCNNode) {
        if root.childNode(withName: "htAyiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAyiCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softIvoryMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAyiBase(on root: SCNNode) {
        if root.childNode(withName: "htAyiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAyiBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softIvoryMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAyiShadow(on root: SCNNode) {
        if root.childNode(withName: "htAyiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAyiShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softIvoryMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIvoryMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
