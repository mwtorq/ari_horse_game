import SceneKit
import UIKit

/// Soft HT SoftChicoryBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChicoryBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addChxBlooms(on: root)
        addChxStems(on: root)
        addChxLeaves(on: root)
        addChxBees(on: root)
        addChxDew(on: root)
        addChxGrass(on: root)
        addChxButterfly(on: root)
        addChxStone(on: root)
        addChxSoil(on: root)
        addChxCloth(on: root)
        addChxBase(on: root)
        addChxShadow(on: root)
        polishSoftChicoryBloomMaterials(on: root)
    }

    private static func addChxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htChxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChxBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softChicoryBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.48 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addChxStems(on root: SCNNode) {
        if root.childNode(withName: "htChxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChxStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softChicoryBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.48 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addChxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htChxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChxLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softChicoryBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.43)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addChxBees(on root: SCNNode) {
        if root.childNode(withName: "htChxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChxBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softChicoryBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.58)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addChxDew(on root: SCNNode) {
        if root.childNode(withName: "htChxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChxDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softChicoryBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.53)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addChxGrass(on root: SCNNode) {
        if root.childNode(withName: "htChxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChxGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softChicoryBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.38)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addChxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htChxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChxButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softChicoryBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.63)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addChxStone(on root: SCNNode) {
        if root.childNode(withName: "htChxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChxStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softChicoryBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.63)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addChxSoil(on root: SCNNode) {
        if root.childNode(withName: "htChxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChxSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChicoryBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.53)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addChxCloth(on root: SCNNode) {
        if root.childNode(withName: "htChxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChxCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChicoryBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.53)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addChxBase(on root: SCNNode) {
        if root.childNode(withName: "htChxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChxBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChicoryBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.53)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addChxShadow(on root: SCNNode) {
        if root.childNode(withName: "htChxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChxShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChicoryBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.53)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChicoryBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
