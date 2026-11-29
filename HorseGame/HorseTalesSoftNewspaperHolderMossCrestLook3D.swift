import SceneKit
import UIKit

/// Soft HT SoftNewspaperHolderMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNewspaperHolderMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDUBBlooms(on: root)
        addDUBStems(on: root)
        addDUBLeaves(on: root)
        addDUBBees(on: root)
        addDUBDew(on: root)
        addDUBGrass(on: root)
        addDUBButterfly(on: root)
        addDUBStone(on: root)
        addDUBSoil(on: root)
        addDUBCloth(on: root)
        addDUBBase(on: root)
        addDUBShadow(on: root)
        polishSoftNewspaperHolderMossCrestMaterials(on: root)
    }

    private static func addDUBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDUBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUBBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softNewspaperHolderMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDUBStems(on root: SCNNode) {
        if root.childNode(withName: "htDUBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUBStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softNewspaperHolderMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDUBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDUBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUBLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softNewspaperHolderMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDUBBees(on root: SCNNode) {
        if root.childNode(withName: "htDUBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUBBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softNewspaperHolderMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDUBDew(on root: SCNNode) {
        if root.childNode(withName: "htDUBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUBDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softNewspaperHolderMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDUBGrass(on root: SCNNode) {
        if root.childNode(withName: "htDUBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUBGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softNewspaperHolderMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDUBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDUBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUBButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softNewspaperHolderMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDUBStone(on root: SCNNode) {
        if root.childNode(withName: "htDUBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUBStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softNewspaperHolderMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDUBSoil(on root: SCNNode) {
        if root.childNode(withName: "htDUBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUBSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNewspaperHolderMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDUBCloth(on root: SCNNode) {
        if root.childNode(withName: "htDUBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUBCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNewspaperHolderMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDUBBase(on root: SCNNode) {
        if root.childNode(withName: "htDUBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUBBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNewspaperHolderMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDUBShadow(on root: SCNNode) {
        if root.childNode(withName: "htDUBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUBShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNewspaperHolderMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNewspaperHolderMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
