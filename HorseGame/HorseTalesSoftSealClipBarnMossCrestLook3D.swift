import SceneKit
import UIKit

/// Soft HT SoftSealClipBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSealClipBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJKUBlooms(on: root)
        addJKUStems(on: root)
        addJKULeaves(on: root)
        addJKUBees(on: root)
        addJKUDew(on: root)
        addJKUGrass(on: root)
        addJKUButterfly(on: root)
        addJKUStone(on: root)
        addJKUSoil(on: root)
        addJKUCloth(on: root)
        addJKUBase(on: root)
        addJKUShadow(on: root)
        polishSoftSealClipBarnMossCrestMaterials(on: root)
    }

    private static func addJKUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJKUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKUBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softSealClipBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKUStems(on root: SCNNode) {
        if root.childNode(withName: "htJKUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKUStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softSealClipBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJKULeaves(on root: SCNNode) {
        if root.childNode(withName: "htJKULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKULeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softSealClipBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJKUBees(on root: SCNNode) {
        if root.childNode(withName: "htJKUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKUBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softSealClipBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKUDew(on root: SCNNode) {
        if root.childNode(withName: "htJKUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKUDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softSealClipBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJKUGrass(on root: SCNNode) {
        if root.childNode(withName: "htJKUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKUGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softSealClipBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJKUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJKUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKUButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softSealClipBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKUStone(on root: SCNNode) {
        if root.childNode(withName: "htJKUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKUStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softSealClipBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJKUSoil(on root: SCNNode) {
        if root.childNode(withName: "htJKUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKUSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSealClipBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKUCloth(on root: SCNNode) {
        if root.childNode(withName: "htJKUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKUCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSealClipBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKUBase(on root: SCNNode) {
        if root.childNode(withName: "htJKUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKUBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSealClipBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKUShadow(on root: SCNNode) {
        if root.childNode(withName: "htJKUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKUShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSealClipBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSealClipBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
