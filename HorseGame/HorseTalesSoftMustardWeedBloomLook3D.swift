import SceneKit
import UIKit

/// Soft HT SoftMustardWeedBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMustardWeedBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addMwxBlooms(on: root)
        addMwxStems(on: root)
        addMwxLeaves(on: root)
        addMwxBees(on: root)
        addMwxDew(on: root)
        addMwxGrass(on: root)
        addMwxButterfly(on: root)
        addMwxStone(on: root)
        addMwxSoil(on: root)
        addMwxCloth(on: root)
        addMwxBase(on: root)
        addMwxShadow(on: root)
        polishSoftMustardWeedBloomMaterials(on: root)
    }

    private static func addMwxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMwxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwxBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMustardWeedBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.60 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMwxStems(on root: SCNNode) {
        if root.childNode(withName: "htMwxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwxStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMustardWeedBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.60 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMwxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMwxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwxLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMustardWeedBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.55)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMwxBees(on root: SCNNode) {
        if root.childNode(withName: "htMwxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwxBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMustardWeedBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.70)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMwxDew(on root: SCNNode) {
        if root.childNode(withName: "htMwxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwxDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMustardWeedBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.65)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMwxGrass(on root: SCNNode) {
        if root.childNode(withName: "htMwxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwxGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMustardWeedBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.50)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMwxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMwxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwxButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMustardWeedBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.75)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMwxStone(on root: SCNNode) {
        if root.childNode(withName: "htMwxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwxStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMustardWeedBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.75)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMwxSoil(on root: SCNNode) {
        if root.childNode(withName: "htMwxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwxSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMustardWeedBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.65)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMwxCloth(on root: SCNNode) {
        if root.childNode(withName: "htMwxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwxCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMustardWeedBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.65)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMwxBase(on root: SCNNode) {
        if root.childNode(withName: "htMwxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwxBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMustardWeedBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.65)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMwxShadow(on root: SCNNode) {
        if root.childNode(withName: "htMwxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwxShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMustardWeedBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.65)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMustardWeedBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
