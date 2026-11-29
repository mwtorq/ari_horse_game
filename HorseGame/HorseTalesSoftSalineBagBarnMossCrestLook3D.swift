import SceneKit
import UIKit

/// Soft HT SoftSalineBagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSalineBagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGDUBlooms(on: root)
        addGDUStems(on: root)
        addGDULeaves(on: root)
        addGDUBees(on: root)
        addGDUDew(on: root)
        addGDUGrass(on: root)
        addGDUButterfly(on: root)
        addGDUStone(on: root)
        addGDUSoil(on: root)
        addGDUCloth(on: root)
        addGDUBase(on: root)
        addGDUShadow(on: root)
        polishSoftSalineBagBarnMossCrestMaterials(on: root)
    }

    private static func addGDUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGDUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDUBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSalineBagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDUStems(on root: SCNNode) {
        if root.childNode(withName: "htGDUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDUStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSalineBagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGDULeaves(on root: SCNNode) {
        if root.childNode(withName: "htGDULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDULeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSalineBagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGDUBees(on root: SCNNode) {
        if root.childNode(withName: "htGDUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDUBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSalineBagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDUDew(on root: SCNNode) {
        if root.childNode(withName: "htGDUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDUDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSalineBagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGDUGrass(on root: SCNNode) {
        if root.childNode(withName: "htGDUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDUGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSalineBagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGDUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGDUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDUButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSalineBagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDUStone(on root: SCNNode) {
        if root.childNode(withName: "htGDUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDUStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSalineBagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGDUSoil(on root: SCNNode) {
        if root.childNode(withName: "htGDUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDUSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSalineBagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDUCloth(on root: SCNNode) {
        if root.childNode(withName: "htGDUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDUCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSalineBagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDUBase(on root: SCNNode) {
        if root.childNode(withName: "htGDUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDUBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSalineBagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDUShadow(on root: SCNNode) {
        if root.childNode(withName: "htGDUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDUShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSalineBagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSalineBagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
