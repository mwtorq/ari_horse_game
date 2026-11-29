import SceneKit
import UIKit

/// Soft HT SoftFleabaneBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFleabaneBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addFbxBlooms(on: root)
        addFbxStems(on: root)
        addFbxLeaves(on: root)
        addFbxBees(on: root)
        addFbxDew(on: root)
        addFbxGrass(on: root)
        addFbxButterfly(on: root)
        addFbxStone(on: root)
        addFbxSoil(on: root)
        addFbxCloth(on: root)
        addFbxBase(on: root)
        addFbxShadow(on: root)
        polishSoftFleabaneBloomMaterials(on: root)
    }

    private static func addFbxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFbxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbxBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFleabaneBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.60 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFbxStems(on root: SCNNode) {
        if root.childNode(withName: "htFbxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbxStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFleabaneBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.60 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFbxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFbxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbxLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFleabaneBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.55)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFbxBees(on root: SCNNode) {
        if root.childNode(withName: "htFbxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbxBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFleabaneBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.70)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFbxDew(on root: SCNNode) {
        if root.childNode(withName: "htFbxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbxDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFleabaneBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.65)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFbxGrass(on root: SCNNode) {
        if root.childNode(withName: "htFbxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbxGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFleabaneBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.50)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFbxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFbxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbxButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFleabaneBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.75)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFbxStone(on root: SCNNode) {
        if root.childNode(withName: "htFbxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbxStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFleabaneBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.75)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFbxSoil(on root: SCNNode) {
        if root.childNode(withName: "htFbxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbxSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFleabaneBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.65)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFbxCloth(on root: SCNNode) {
        if root.childNode(withName: "htFbxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbxCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFleabaneBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.65)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFbxBase(on root: SCNNode) {
        if root.childNode(withName: "htFbxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbxBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFleabaneBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.65)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFbxShadow(on root: SCNNode) {
        if root.childNode(withName: "htFbxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbxShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFleabaneBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.65)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFleabaneBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
