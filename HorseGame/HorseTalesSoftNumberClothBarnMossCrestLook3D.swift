import SceneKit
import UIKit

/// Soft HT SoftNumberClothBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNumberClothBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGKCBlooms(on: root)
        addGKCStems(on: root)
        addGKCLeaves(on: root)
        addGKCBees(on: root)
        addGKCDew(on: root)
        addGKCGrass(on: root)
        addGKCButterfly(on: root)
        addGKCStone(on: root)
        addGKCSoil(on: root)
        addGKCCloth(on: root)
        addGKCBase(on: root)
        addGKCShadow(on: root)
        polishSoftNumberClothBarnMossCrestMaterials(on: root)
    }

    private static func addGKCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGKCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKCBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softNumberClothBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGKCStems(on root: SCNNode) {
        if root.childNode(withName: "htGKCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKCStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softNumberClothBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGKCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGKCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKCLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softNumberClothBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGKCBees(on root: SCNNode) {
        if root.childNode(withName: "htGKCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKCBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softNumberClothBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGKCDew(on root: SCNNode) {
        if root.childNode(withName: "htGKCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKCDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softNumberClothBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGKCGrass(on root: SCNNode) {
        if root.childNode(withName: "htGKCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKCGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softNumberClothBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGKCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGKCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKCButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softNumberClothBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGKCStone(on root: SCNNode) {
        if root.childNode(withName: "htGKCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKCStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softNumberClothBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGKCSoil(on root: SCNNode) {
        if root.childNode(withName: "htGKCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKCSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNumberClothBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGKCCloth(on root: SCNNode) {
        if root.childNode(withName: "htGKCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKCCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNumberClothBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGKCBase(on root: SCNNode) {
        if root.childNode(withName: "htGKCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKCBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNumberClothBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGKCShadow(on root: SCNNode) {
        if root.childNode(withName: "htGKCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKCShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNumberClothBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNumberClothBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
