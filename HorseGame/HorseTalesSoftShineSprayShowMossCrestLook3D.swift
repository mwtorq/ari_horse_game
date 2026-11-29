import SceneKit
import UIKit

/// Soft HT SoftShineSprayShowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShineSprayShowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGAWBlooms(on: root)
        addGAWStems(on: root)
        addGAWLeaves(on: root)
        addGAWBees(on: root)
        addGAWDew(on: root)
        addGAWGrass(on: root)
        addGAWButterfly(on: root)
        addGAWStone(on: root)
        addGAWSoil(on: root)
        addGAWCloth(on: root)
        addGAWBase(on: root)
        addGAWShadow(on: root)
        polishSoftShineSprayShowMossCrestMaterials(on: root)
    }

    private static func addGAWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGAWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAWBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softShineSprayShowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGAWStems(on root: SCNNode) {
        if root.childNode(withName: "htGAWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAWStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softShineSprayShowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGAWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGAWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAWLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softShineSprayShowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGAWBees(on root: SCNNode) {
        if root.childNode(withName: "htGAWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAWBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softShineSprayShowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGAWDew(on root: SCNNode) {
        if root.childNode(withName: "htGAWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAWDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softShineSprayShowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGAWGrass(on root: SCNNode) {
        if root.childNode(withName: "htGAWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAWGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softShineSprayShowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGAWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGAWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAWButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softShineSprayShowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGAWStone(on root: SCNNode) {
        if root.childNode(withName: "htGAWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAWStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softShineSprayShowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGAWSoil(on root: SCNNode) {
        if root.childNode(withName: "htGAWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAWSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShineSprayShowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGAWCloth(on root: SCNNode) {
        if root.childNode(withName: "htGAWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAWCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShineSprayShowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGAWBase(on root: SCNNode) {
        if root.childNode(withName: "htGAWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAWBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShineSprayShowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGAWShadow(on root: SCNNode) {
        if root.childNode(withName: "htGAWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAWShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShineSprayShowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShineSprayShowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
