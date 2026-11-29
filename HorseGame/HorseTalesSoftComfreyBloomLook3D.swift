import SceneKit
import UIKit

/// Soft HT SoftComfreyBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftComfreyBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addCfbBlooms(on: root)
        addCfbStems(on: root)
        addCfbLeaves(on: root)
        addCfbBees(on: root)
        addCfbDew(on: root)
        addCfbGrass(on: root)
        addCfbButterfly(on: root)
        addCfbStone(on: root)
        addCfbSoil(on: root)
        addCfbCloth(on: root)
        addCfbBase(on: root)
        addCfbShadow(on: root)
        polishSoftComfreyBloomMaterials(on: root)
    }

    private static func addCfbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCfbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfbBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softComfreyBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.60 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCfbStems(on root: SCNNode) {
        if root.childNode(withName: "htCfbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfbStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softComfreyBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.60 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCfbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCfbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfbLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softComfreyBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.55)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCfbBees(on root: SCNNode) {
        if root.childNode(withName: "htCfbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfbBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softComfreyBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.70)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCfbDew(on root: SCNNode) {
        if root.childNode(withName: "htCfbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfbDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softComfreyBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.65)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCfbGrass(on root: SCNNode) {
        if root.childNode(withName: "htCfbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfbGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softComfreyBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.50)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCfbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCfbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfbButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softComfreyBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.75)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCfbStone(on root: SCNNode) {
        if root.childNode(withName: "htCfbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfbStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softComfreyBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.75)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCfbSoil(on root: SCNNode) {
        if root.childNode(withName: "htCfbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfbSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softComfreyBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.65)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCfbCloth(on root: SCNNode) {
        if root.childNode(withName: "htCfbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfbCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softComfreyBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.65)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCfbBase(on root: SCNNode) {
        if root.childNode(withName: "htCfbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfbBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softComfreyBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.65)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCfbShadow(on root: SCNNode) {
        if root.childNode(withName: "htCfbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfbShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softComfreyBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.65)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftComfreyBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
