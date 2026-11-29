import SceneKit
import UIKit

/// Soft HT SoftCatnipBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCatnipBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addCnbBlooms(on: root)
        addCnbStems(on: root)
        addCnbLeaves(on: root)
        addCnbBees(on: root)
        addCnbDew(on: root)
        addCnbGrass(on: root)
        addCnbButterfly(on: root)
        addCnbStone(on: root)
        addCnbSoil(on: root)
        addCnbCloth(on: root)
        addCnbBase(on: root)
        addCnbShadow(on: root)
        polishSoftCatnipBloomMaterials(on: root)
    }

    private static func addCnbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCnbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnbBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCatnipBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.53 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCnbStems(on root: SCNNode) {
        if root.childNode(withName: "htCnbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnbStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCatnipBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.53 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCnbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCnbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnbLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCatnipBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.48)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCnbBees(on root: SCNNode) {
        if root.childNode(withName: "htCnbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnbBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCatnipBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.63)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCnbDew(on root: SCNNode) {
        if root.childNode(withName: "htCnbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnbDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCatnipBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.58)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCnbGrass(on root: SCNNode) {
        if root.childNode(withName: "htCnbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnbGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCatnipBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.43)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCnbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCnbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnbButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCatnipBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.68)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCnbStone(on root: SCNNode) {
        if root.childNode(withName: "htCnbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnbStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCatnipBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.68)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCnbSoil(on root: SCNNode) {
        if root.childNode(withName: "htCnbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnbSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCatnipBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.58)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCnbCloth(on root: SCNNode) {
        if root.childNode(withName: "htCnbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnbCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCatnipBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.58)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCnbBase(on root: SCNNode) {
        if root.childNode(withName: "htCnbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnbBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCatnipBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.58)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCnbShadow(on root: SCNNode) {
        if root.childNode(withName: "htCnbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnbShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCatnipBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.58)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCatnipBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
