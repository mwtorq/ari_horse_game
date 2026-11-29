import SceneKit
import UIKit

/// Soft HT SoftBreedingTwitchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBreedingTwitchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGBSBlooms(on: root)
        addGBSStems(on: root)
        addGBSLeaves(on: root)
        addGBSBees(on: root)
        addGBSDew(on: root)
        addGBSGrass(on: root)
        addGBSButterfly(on: root)
        addGBSStone(on: root)
        addGBSSoil(on: root)
        addGBSCloth(on: root)
        addGBSBase(on: root)
        addGBSShadow(on: root)
        polishSoftBreedingTwitchMossCrestMaterials(on: root)
    }

    private static func addGBSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGBSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBSBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBreedingTwitchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBSStems(on root: SCNNode) {
        if root.childNode(withName: "htGBSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBSStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBreedingTwitchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGBSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGBSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBSLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBreedingTwitchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGBSBees(on root: SCNNode) {
        if root.childNode(withName: "htGBSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBSBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBreedingTwitchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBSDew(on root: SCNNode) {
        if root.childNode(withName: "htGBSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBSDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBreedingTwitchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGBSGrass(on root: SCNNode) {
        if root.childNode(withName: "htGBSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBSGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBreedingTwitchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGBSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGBSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBSButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBreedingTwitchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBSStone(on root: SCNNode) {
        if root.childNode(withName: "htGBSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBSStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBreedingTwitchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGBSSoil(on root: SCNNode) {
        if root.childNode(withName: "htGBSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBSSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBreedingTwitchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBSCloth(on root: SCNNode) {
        if root.childNode(withName: "htGBSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBSCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBreedingTwitchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBSBase(on root: SCNNode) {
        if root.childNode(withName: "htGBSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBSBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBreedingTwitchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBSShadow(on root: SCNNode) {
        if root.childNode(withName: "htGBSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBSShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBreedingTwitchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBreedingTwitchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
