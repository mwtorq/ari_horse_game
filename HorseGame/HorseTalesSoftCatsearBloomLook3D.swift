import SceneKit
import UIKit

/// Soft HT SoftCatsearBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCatsearBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addCsbBlooms(on: root)
        addCsbStems(on: root)
        addCsbLeaves(on: root)
        addCsbBees(on: root)
        addCsbDew(on: root)
        addCsbGrass(on: root)
        addCsbButterfly(on: root)
        addCsbStone(on: root)
        addCsbSoil(on: root)
        addCsbCloth(on: root)
        addCsbBase(on: root)
        addCsbShadow(on: root)
        polishSoftCatsearBloomMaterials(on: root)
    }

    private static func addCsbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCsbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCsbBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCatsearBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.53 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCsbStems(on root: SCNNode) {
        if root.childNode(withName: "htCsbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCsbStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCatsearBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.53 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCsbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCsbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCsbLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCatsearBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.48)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCsbBees(on root: SCNNode) {
        if root.childNode(withName: "htCsbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCsbBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCatsearBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.63)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCsbDew(on root: SCNNode) {
        if root.childNode(withName: "htCsbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCsbDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCatsearBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.58)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCsbGrass(on root: SCNNode) {
        if root.childNode(withName: "htCsbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCsbGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCatsearBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.43)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCsbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCsbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCsbButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCatsearBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.68)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCsbStone(on root: SCNNode) {
        if root.childNode(withName: "htCsbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCsbStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCatsearBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.68)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCsbSoil(on root: SCNNode) {
        if root.childNode(withName: "htCsbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCsbSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCatsearBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.58)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCsbCloth(on root: SCNNode) {
        if root.childNode(withName: "htCsbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCsbCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCatsearBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.58)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCsbBase(on root: SCNNode) {
        if root.childNode(withName: "htCsbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCsbBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCatsearBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.58)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCsbShadow(on root: SCNNode) {
        if root.childNode(withName: "htCsbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCsbShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCatsearBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.58)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCatsearBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
