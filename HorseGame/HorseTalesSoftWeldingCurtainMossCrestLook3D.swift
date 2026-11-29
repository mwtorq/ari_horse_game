import SceneKit
import UIKit

/// Soft HT SoftWeldingCurtainMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWeldingCurtainMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEHUBlooms(on: root)
        addEHUStems(on: root)
        addEHULeaves(on: root)
        addEHUBees(on: root)
        addEHUDew(on: root)
        addEHUGrass(on: root)
        addEHUButterfly(on: root)
        addEHUStone(on: root)
        addEHUSoil(on: root)
        addEHUCloth(on: root)
        addEHUBase(on: root)
        addEHUShadow(on: root)
        polishSoftWeldingCurtainMossCrestMaterials(on: root)
    }

    private static func addEHUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEHUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHUBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softWeldingCurtainMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHUStems(on root: SCNNode) {
        if root.childNode(withName: "htEHUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHUStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softWeldingCurtainMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEHULeaves(on root: SCNNode) {
        if root.childNode(withName: "htEHULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHULeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softWeldingCurtainMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEHUBees(on root: SCNNode) {
        if root.childNode(withName: "htEHUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHUBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softWeldingCurtainMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHUDew(on root: SCNNode) {
        if root.childNode(withName: "htEHUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHUDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softWeldingCurtainMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEHUGrass(on root: SCNNode) {
        if root.childNode(withName: "htEHUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHUGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softWeldingCurtainMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEHUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEHUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHUButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softWeldingCurtainMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHUStone(on root: SCNNode) {
        if root.childNode(withName: "htEHUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHUStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softWeldingCurtainMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEHUSoil(on root: SCNNode) {
        if root.childNode(withName: "htEHUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHUSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWeldingCurtainMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHUCloth(on root: SCNNode) {
        if root.childNode(withName: "htEHUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHUCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWeldingCurtainMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHUBase(on root: SCNNode) {
        if root.childNode(withName: "htEHUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHUBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWeldingCurtainMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHUShadow(on root: SCNNode) {
        if root.childNode(withName: "htEHUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHUShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWeldingCurtainMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWeldingCurtainMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
