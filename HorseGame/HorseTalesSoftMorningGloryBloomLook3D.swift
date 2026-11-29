import SceneKit
import UIKit

/// Soft HT SoftMorningGloryBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMorningGloryBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addMgbBlooms(on: root)
        addMgbStems(on: root)
        addMgbLeaves(on: root)
        addMgbBees(on: root)
        addMgbDew(on: root)
        addMgbGrass(on: root)
        addMgbButterfly(on: root)
        addMgbStone(on: root)
        addMgbSoil(on: root)
        addMgbCloth(on: root)
        addMgbBase(on: root)
        addMgbShadow(on: root)
        polishSoftMorningGloryBloomMaterials(on: root)
    }

    private static func addMgbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMgbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMgbBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softMorningGloryBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.56 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMgbStems(on root: SCNNode) {
        if root.childNode(withName: "htMgbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMgbStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softMorningGloryBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.56 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMgbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMgbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMgbLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softMorningGloryBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.51)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMgbBees(on root: SCNNode) {
        if root.childNode(withName: "htMgbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMgbBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softMorningGloryBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.66)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMgbDew(on root: SCNNode) {
        if root.childNode(withName: "htMgbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMgbDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softMorningGloryBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.61)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMgbGrass(on root: SCNNode) {
        if root.childNode(withName: "htMgbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMgbGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softMorningGloryBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.46)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMgbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMgbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMgbButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softMorningGloryBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.71)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMgbStone(on root: SCNNode) {
        if root.childNode(withName: "htMgbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMgbStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softMorningGloryBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.71)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMgbSoil(on root: SCNNode) {
        if root.childNode(withName: "htMgbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMgbSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMorningGloryBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.61)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMgbCloth(on root: SCNNode) {
        if root.childNode(withName: "htMgbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMgbCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMorningGloryBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.61)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMgbBase(on root: SCNNode) {
        if root.childNode(withName: "htMgbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMgbBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMorningGloryBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.61)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMgbShadow(on root: SCNNode) {
        if root.childNode(withName: "htMgbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMgbShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMorningGloryBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.61)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMorningGloryBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
