import SceneKit
import UIKit

/// Soft HT SoftBananaRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBananaRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addANBBlooms(on: root)
        addANBStems(on: root)
        addANBLeaves(on: root)
        addANBBees(on: root)
        addANBDew(on: root)
        addANBGrass(on: root)
        addANBButterfly(on: root)
        addANBStone(on: root)
        addANBSoil(on: root)
        addANBCloth(on: root)
        addANBBase(on: root)
        addANBShadow(on: root)
        polishSoftBananaRowMossCrestMaterials(on: root)
    }

    private static func addANBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htANBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANBBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBananaRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANBStems(on root: SCNNode) {
        if root.childNode(withName: "htANBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANBStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBananaRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addANBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htANBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANBLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBananaRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addANBBees(on root: SCNNode) {
        if root.childNode(withName: "htANBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANBBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBananaRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANBDew(on root: SCNNode) {
        if root.childNode(withName: "htANBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANBDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBananaRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addANBGrass(on root: SCNNode) {
        if root.childNode(withName: "htANBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANBGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBananaRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addANBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htANBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANBButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBananaRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANBStone(on root: SCNNode) {
        if root.childNode(withName: "htANBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANBStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBananaRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addANBSoil(on root: SCNNode) {
        if root.childNode(withName: "htANBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANBSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBananaRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANBCloth(on root: SCNNode) {
        if root.childNode(withName: "htANBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANBCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBananaRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANBBase(on root: SCNNode) {
        if root.childNode(withName: "htANBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANBBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBananaRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANBShadow(on root: SCNNode) {
        if root.childNode(withName: "htANBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANBShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBananaRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBananaRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
