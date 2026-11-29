import SceneKit
import UIKit

/// Soft HT SoftDiplomaSprayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDiplomaSprayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJNUBlooms(on: root)
        addJNUStems(on: root)
        addJNULeaves(on: root)
        addJNUBees(on: root)
        addJNUDew(on: root)
        addJNUGrass(on: root)
        addJNUButterfly(on: root)
        addJNUStone(on: root)
        addJNUSoil(on: root)
        addJNUCloth(on: root)
        addJNUBase(on: root)
        addJNUShadow(on: root)
        polishSoftDiplomaSprayMossCrestMaterials(on: root)
    }

    private static func addJNUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJNUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNUBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softDiplomaSprayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNUStems(on root: SCNNode) {
        if root.childNode(withName: "htJNUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNUStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softDiplomaSprayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJNULeaves(on root: SCNNode) {
        if root.childNode(withName: "htJNULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNULeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softDiplomaSprayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJNUBees(on root: SCNNode) {
        if root.childNode(withName: "htJNUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNUBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softDiplomaSprayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNUDew(on root: SCNNode) {
        if root.childNode(withName: "htJNUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNUDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softDiplomaSprayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJNUGrass(on root: SCNNode) {
        if root.childNode(withName: "htJNUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNUGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softDiplomaSprayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJNUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJNUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNUButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softDiplomaSprayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNUStone(on root: SCNNode) {
        if root.childNode(withName: "htJNUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNUStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softDiplomaSprayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJNUSoil(on root: SCNNode) {
        if root.childNode(withName: "htJNUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNUSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDiplomaSprayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNUCloth(on root: SCNNode) {
        if root.childNode(withName: "htJNUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNUCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDiplomaSprayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNUBase(on root: SCNNode) {
        if root.childNode(withName: "htJNUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNUBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDiplomaSprayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNUShadow(on root: SCNNode) {
        if root.childNode(withName: "htJNUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNUShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDiplomaSprayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDiplomaSprayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
