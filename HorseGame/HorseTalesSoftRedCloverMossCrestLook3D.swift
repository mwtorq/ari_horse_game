import SceneKit
import UIKit

/// Soft HT SoftRedCloverMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRedCloverMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addVkxBlooms(on: root)
        addVkxStems(on: root)
        addVkxLeaves(on: root)
        addVkxBees(on: root)
        addVkxDew(on: root)
        addVkxGrass(on: root)
        addVkxButterfly(on: root)
        addVkxStone(on: root)
        addVkxSoil(on: root)
        addVkxCloth(on: root)
        addVkxBase(on: root)
        addVkxShadow(on: root)
        polishSoftRedCloverMossCrestMaterials(on: root)
    }

    private static func addVkxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htVkxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVkxBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRedCloverMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVkxStems(on root: SCNNode) {
        if root.childNode(withName: "htVkxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVkxStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRedCloverMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVkxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htVkxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVkxLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRedCloverMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addVkxBees(on root: SCNNode) {
        if root.childNode(withName: "htVkxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVkxBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRedCloverMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVkxDew(on root: SCNNode) {
        if root.childNode(withName: "htVkxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVkxDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRedCloverMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addVkxGrass(on root: SCNNode) {
        if root.childNode(withName: "htVkxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVkxGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRedCloverMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addVkxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htVkxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVkxButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRedCloverMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVkxStone(on root: SCNNode) {
        if root.childNode(withName: "htVkxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVkxStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRedCloverMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVkxSoil(on root: SCNNode) {
        if root.childNode(withName: "htVkxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVkxSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRedCloverMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVkxCloth(on root: SCNNode) {
        if root.childNode(withName: "htVkxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVkxCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRedCloverMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVkxBase(on root: SCNNode) {
        if root.childNode(withName: "htVkxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVkxBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRedCloverMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVkxShadow(on root: SCNNode) {
        if root.childNode(withName: "htVkxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVkxShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRedCloverMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRedCloverMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
