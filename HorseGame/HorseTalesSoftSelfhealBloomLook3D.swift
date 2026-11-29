import SceneKit
import UIKit

/// Soft HT SoftSelfhealBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSelfhealBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addShxBlooms(on: root)
        addShxStems(on: root)
        addShxLeaves(on: root)
        addShxBees(on: root)
        addShxDew(on: root)
        addShxGrass(on: root)
        addShxButterfly(on: root)
        addShxStone(on: root)
        addShxSoil(on: root)
        addShxCloth(on: root)
        addShxBase(on: root)
        addShxShadow(on: root)
        polishSoftSelfhealBloomMaterials(on: root)
    }

    private static func addShxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htShxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShxBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSelfhealBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.53 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addShxStems(on root: SCNNode) {
        if root.childNode(withName: "htShxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShxStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSelfhealBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.53 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addShxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htShxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShxLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSelfhealBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.48)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addShxBees(on root: SCNNode) {
        if root.childNode(withName: "htShxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShxBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSelfhealBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.63)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addShxDew(on root: SCNNode) {
        if root.childNode(withName: "htShxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShxDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSelfhealBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.58)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addShxGrass(on root: SCNNode) {
        if root.childNode(withName: "htShxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShxGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSelfhealBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.43)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addShxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htShxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShxButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSelfhealBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.68)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addShxStone(on root: SCNNode) {
        if root.childNode(withName: "htShxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShxStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSelfhealBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.68)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addShxSoil(on root: SCNNode) {
        if root.childNode(withName: "htShxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShxSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSelfhealBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.58)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addShxCloth(on root: SCNNode) {
        if root.childNode(withName: "htShxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShxCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSelfhealBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.58)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addShxBase(on root: SCNNode) {
        if root.childNode(withName: "htShxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShxBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSelfhealBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.58)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addShxShadow(on root: SCNNode) {
        if root.childNode(withName: "htShxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShxShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSelfhealBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.58)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSelfhealBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
