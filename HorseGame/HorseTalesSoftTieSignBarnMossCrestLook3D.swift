import SceneKit
import UIKit

/// Soft HT SoftTieSignBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTieSignBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addILUBlooms(on: root)
        addILUStems(on: root)
        addILULeaves(on: root)
        addILUBees(on: root)
        addILUDew(on: root)
        addILUGrass(on: root)
        addILUButterfly(on: root)
        addILUStone(on: root)
        addILUSoil(on: root)
        addILUCloth(on: root)
        addILUBase(on: root)
        addILUShadow(on: root)
        polishSoftTieSignBarnMossCrestMaterials(on: root)
    }

    private static func addILUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htILUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILUBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softTieSignBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addILUStems(on root: SCNNode) {
        if root.childNode(withName: "htILUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILUStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softTieSignBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addILULeaves(on root: SCNNode) {
        if root.childNode(withName: "htILULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILULeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softTieSignBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addILUBees(on root: SCNNode) {
        if root.childNode(withName: "htILUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILUBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softTieSignBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addILUDew(on root: SCNNode) {
        if root.childNode(withName: "htILUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILUDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softTieSignBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addILUGrass(on root: SCNNode) {
        if root.childNode(withName: "htILUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILUGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softTieSignBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addILUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htILUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILUButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softTieSignBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addILUStone(on root: SCNNode) {
        if root.childNode(withName: "htILUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILUStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softTieSignBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addILUSoil(on root: SCNNode) {
        if root.childNode(withName: "htILUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILUSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTieSignBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addILUCloth(on root: SCNNode) {
        if root.childNode(withName: "htILUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILUCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTieSignBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addILUBase(on root: SCNNode) {
        if root.childNode(withName: "htILUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILUBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTieSignBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addILUShadow(on root: SCNNode) {
        if root.childNode(withName: "htILUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILUShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTieSignBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTieSignBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
