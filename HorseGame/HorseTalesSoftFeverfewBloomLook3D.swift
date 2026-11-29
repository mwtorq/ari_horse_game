import SceneKit
import UIKit

/// Soft HT SoftFeverfewBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFeverfewBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addFfbBlooms(on: root)
        addFfbStems(on: root)
        addFfbLeaves(on: root)
        addFfbBees(on: root)
        addFfbDew(on: root)
        addFfbGrass(on: root)
        addFfbButterfly(on: root)
        addFfbStone(on: root)
        addFfbSoil(on: root)
        addFfbCloth(on: root)
        addFfbBase(on: root)
        addFfbShadow(on: root)
        polishSoftFeverfewBloomMaterials(on: root)
    }

    private static func addFfbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFfbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFfbBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFeverfewBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.49 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFfbStems(on root: SCNNode) {
        if root.childNode(withName: "htFfbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFfbStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFeverfewBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.49 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFfbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFfbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFfbLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFeverfewBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.44)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFfbBees(on root: SCNNode) {
        if root.childNode(withName: "htFfbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFfbBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFeverfewBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.59)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFfbDew(on root: SCNNode) {
        if root.childNode(withName: "htFfbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFfbDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFeverfewBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.54)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFfbGrass(on root: SCNNode) {
        if root.childNode(withName: "htFfbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFfbGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFeverfewBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.39)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFfbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFfbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFfbButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFeverfewBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.64)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFfbStone(on root: SCNNode) {
        if root.childNode(withName: "htFfbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFfbStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFeverfewBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.64)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFfbSoil(on root: SCNNode) {
        if root.childNode(withName: "htFfbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFfbSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFeverfewBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.54)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFfbCloth(on root: SCNNode) {
        if root.childNode(withName: "htFfbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFfbCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFeverfewBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.54)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFfbBase(on root: SCNNode) {
        if root.childNode(withName: "htFfbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFfbBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFeverfewBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.54)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFfbShadow(on root: SCNNode) {
        if root.childNode(withName: "htFfbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFfbShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFeverfewBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.54)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFeverfewBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
