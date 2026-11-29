import SceneKit
import UIKit

/// Soft HT SoftCuminSeed accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCuminSeedLook3D {

    static func applyAll(on root: SCNNode) {
        addCmsBlooms(on: root)
        addCmsStems(on: root)
        addCmsLeaves(on: root)
        addCmsBees(on: root)
        addCmsDew(on: root)
        addCmsGrass(on: root)
        addCmsButterfly(on: root)
        addCmsStone(on: root)
        addCmsSoil(on: root)
        addCmsCloth(on: root)
        addCmsBase(on: root)
        addCmsShadow(on: root)
        polishSoftCuminSeedMaterials(on: root)
    }

    private static func addCmsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCmsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmsBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCuminSeedBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCmsStems(on root: SCNNode) {
        if root.childNode(withName: "htCmsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmsStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCuminSeedStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCmsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCmsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmsLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCuminSeedLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCmsBees(on root: SCNNode) {
        if root.childNode(withName: "htCmsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmsBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCuminSeedBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCmsDew(on root: SCNNode) {
        if root.childNode(withName: "htCmsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmsDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCuminSeedDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCmsGrass(on root: SCNNode) {
        if root.childNode(withName: "htCmsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmsGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCuminSeedGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCmsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCmsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmsButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCuminSeedButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCmsStone(on root: SCNNode) {
        if root.childNode(withName: "htCmsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmsStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCuminSeedStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCmsSoil(on root: SCNNode) {
        if root.childNode(withName: "htCmsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmsSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCuminSeedSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCmsCloth(on root: SCNNode) {
        if root.childNode(withName: "htCmsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmsCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCuminSeedCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCmsBase(on root: SCNNode) {
        if root.childNode(withName: "htCmsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmsBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCuminSeedBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCmsShadow(on root: SCNNode) {
        if root.childNode(withName: "htCmsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmsShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCuminSeedShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCuminSeedMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
