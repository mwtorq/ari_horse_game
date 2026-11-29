import SceneKit
import UIKit

/// Soft HT SoftWaxoylCanMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWaxoylCanMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addERBBlooms(on: root)
        addERBStems(on: root)
        addERBLeaves(on: root)
        addERBBees(on: root)
        addERBDew(on: root)
        addERBGrass(on: root)
        addERBButterfly(on: root)
        addERBStone(on: root)
        addERBSoil(on: root)
        addERBCloth(on: root)
        addERBBase(on: root)
        addERBShadow(on: root)
        polishSoftWaxoylCanMossCrestMaterials(on: root)
    }

    private static func addERBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htERBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERBBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softWaxoylCanMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addERBStems(on root: SCNNode) {
        if root.childNode(withName: "htERBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERBStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softWaxoylCanMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addERBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htERBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERBLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softWaxoylCanMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addERBBees(on root: SCNNode) {
        if root.childNode(withName: "htERBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERBBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softWaxoylCanMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addERBDew(on root: SCNNode) {
        if root.childNode(withName: "htERBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERBDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softWaxoylCanMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addERBGrass(on root: SCNNode) {
        if root.childNode(withName: "htERBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERBGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softWaxoylCanMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addERBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htERBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERBButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softWaxoylCanMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addERBStone(on root: SCNNode) {
        if root.childNode(withName: "htERBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERBStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softWaxoylCanMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addERBSoil(on root: SCNNode) {
        if root.childNode(withName: "htERBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERBSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWaxoylCanMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addERBCloth(on root: SCNNode) {
        if root.childNode(withName: "htERBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERBCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWaxoylCanMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addERBBase(on root: SCNNode) {
        if root.childNode(withName: "htERBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERBBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWaxoylCanMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addERBShadow(on root: SCNNode) {
        if root.childNode(withName: "htERBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERBShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWaxoylCanMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWaxoylCanMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
