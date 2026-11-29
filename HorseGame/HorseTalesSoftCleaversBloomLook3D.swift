import SceneKit
import UIKit

/// Soft HT SoftCleaversBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCleaversBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addClxBlooms(on: root)
        addClxStems(on: root)
        addClxLeaves(on: root)
        addClxBees(on: root)
        addClxDew(on: root)
        addClxGrass(on: root)
        addClxButterfly(on: root)
        addClxStone(on: root)
        addClxSoil(on: root)
        addClxCloth(on: root)
        addClxBase(on: root)
        addClxShadow(on: root)
        polishSoftCleaversBloomMaterials(on: root)
    }

    private static func addClxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htClxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClxBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCleaversBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.60 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addClxStems(on root: SCNNode) {
        if root.childNode(withName: "htClxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClxStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCleaversBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.60 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addClxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htClxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClxLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCleaversBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.55)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addClxBees(on root: SCNNode) {
        if root.childNode(withName: "htClxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClxBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCleaversBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.70)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addClxDew(on root: SCNNode) {
        if root.childNode(withName: "htClxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClxDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCleaversBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.65)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addClxGrass(on root: SCNNode) {
        if root.childNode(withName: "htClxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClxGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCleaversBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.50)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addClxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htClxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClxButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCleaversBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.75)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addClxStone(on root: SCNNode) {
        if root.childNode(withName: "htClxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClxStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCleaversBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.75)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addClxSoil(on root: SCNNode) {
        if root.childNode(withName: "htClxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClxSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCleaversBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.65)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addClxCloth(on root: SCNNode) {
        if root.childNode(withName: "htClxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClxCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCleaversBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.65)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addClxBase(on root: SCNNode) {
        if root.childNode(withName: "htClxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClxBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCleaversBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.65)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addClxShadow(on root: SCNNode) {
        if root.childNode(withName: "htClxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClxShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCleaversBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.65)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCleaversBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
