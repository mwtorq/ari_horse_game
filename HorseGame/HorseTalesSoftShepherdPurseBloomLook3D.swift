import SceneKit
import UIKit

/// Soft HT SoftShepherdPurseBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShepherdPurseBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addSpxBlooms(on: root)
        addSpxStems(on: root)
        addSpxLeaves(on: root)
        addSpxBees(on: root)
        addSpxDew(on: root)
        addSpxGrass(on: root)
        addSpxButterfly(on: root)
        addSpxStone(on: root)
        addSpxSoil(on: root)
        addSpxCloth(on: root)
        addSpxBase(on: root)
        addSpxShadow(on: root)
        polishSoftShepherdPurseBloomMaterials(on: root)
    }

    private static func addSpxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSpxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpxBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softShepherdPurseBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.47 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSpxStems(on root: SCNNode) {
        if root.childNode(withName: "htSpxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpxStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softShepherdPurseBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.47 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSpxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSpxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpxLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softShepherdPurseBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.42)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSpxBees(on root: SCNNode) {
        if root.childNode(withName: "htSpxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpxBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softShepherdPurseBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.57)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSpxDew(on root: SCNNode) {
        if root.childNode(withName: "htSpxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpxDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softShepherdPurseBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.52)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSpxGrass(on root: SCNNode) {
        if root.childNode(withName: "htSpxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpxGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softShepherdPurseBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.37)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSpxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSpxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpxButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softShepherdPurseBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.62)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSpxStone(on root: SCNNode) {
        if root.childNode(withName: "htSpxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpxStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softShepherdPurseBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.62)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSpxSoil(on root: SCNNode) {
        if root.childNode(withName: "htSpxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpxSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShepherdPurseBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.52)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSpxCloth(on root: SCNNode) {
        if root.childNode(withName: "htSpxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpxCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShepherdPurseBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.52)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSpxBase(on root: SCNNode) {
        if root.childNode(withName: "htSpxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpxBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShepherdPurseBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.52)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSpxShadow(on root: SCNNode) {
        if root.childNode(withName: "htSpxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpxShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShepherdPurseBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.52)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShepherdPurseBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
