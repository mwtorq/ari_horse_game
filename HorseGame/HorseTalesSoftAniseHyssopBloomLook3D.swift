import SceneKit
import UIKit

/// Soft HT SoftAniseHyssopBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAniseHyssopBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addAhbBlooms(on: root)
        addAhbStems(on: root)
        addAhbLeaves(on: root)
        addAhbBees(on: root)
        addAhbDew(on: root)
        addAhbGrass(on: root)
        addAhbButterfly(on: root)
        addAhbStone(on: root)
        addAhbSoil(on: root)
        addAhbCloth(on: root)
        addAhbBase(on: root)
        addAhbShadow(on: root)
        polishSoftAniseHyssopBloomMaterials(on: root)
    }

    private static func addAhbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAhbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhbBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softAniseHyssopBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.50 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAhbStems(on root: SCNNode) {
        if root.childNode(withName: "htAhbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhbStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softAniseHyssopBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.50 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAhbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAhbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhbLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softAniseHyssopBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.45)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAhbBees(on root: SCNNode) {
        if root.childNode(withName: "htAhbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhbBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softAniseHyssopBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.60)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAhbDew(on root: SCNNode) {
        if root.childNode(withName: "htAhbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhbDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softAniseHyssopBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.55)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAhbGrass(on root: SCNNode) {
        if root.childNode(withName: "htAhbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhbGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softAniseHyssopBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.40)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAhbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAhbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhbButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softAniseHyssopBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAhbStone(on root: SCNNode) {
        if root.childNode(withName: "htAhbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhbStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softAniseHyssopBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.65)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAhbSoil(on root: SCNNode) {
        if root.childNode(withName: "htAhbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhbSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAniseHyssopBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.55)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAhbCloth(on root: SCNNode) {
        if root.childNode(withName: "htAhbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhbCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAniseHyssopBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.55)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAhbBase(on root: SCNNode) {
        if root.childNode(withName: "htAhbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhbBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAniseHyssopBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.55)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAhbShadow(on root: SCNNode) {
        if root.childNode(withName: "htAhbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhbShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAniseHyssopBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.55)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAniseHyssopBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
