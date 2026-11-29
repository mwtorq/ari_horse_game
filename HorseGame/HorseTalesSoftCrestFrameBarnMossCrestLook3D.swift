import SceneKit
import UIKit

/// Soft HT SoftCrestFrameBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrestFrameBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJVUBlooms(on: root)
        addJVUStems(on: root)
        addJVULeaves(on: root)
        addJVUBees(on: root)
        addJVUDew(on: root)
        addJVUGrass(on: root)
        addJVUButterfly(on: root)
        addJVUStone(on: root)
        addJVUSoil(on: root)
        addJVUCloth(on: root)
        addJVUBase(on: root)
        addJVUShadow(on: root)
        polishSoftCrestFrameBarnMossCrestMaterials(on: root)
    }

    private static func addJVUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJVUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVUBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrestFrameBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVUStems(on root: SCNNode) {
        if root.childNode(withName: "htJVUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVUStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrestFrameBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJVULeaves(on root: SCNNode) {
        if root.childNode(withName: "htJVULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVULeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrestFrameBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJVUBees(on root: SCNNode) {
        if root.childNode(withName: "htJVUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVUBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrestFrameBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVUDew(on root: SCNNode) {
        if root.childNode(withName: "htJVUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVUDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrestFrameBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJVUGrass(on root: SCNNode) {
        if root.childNode(withName: "htJVUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVUGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrestFrameBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJVUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJVUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVUButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrestFrameBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVUStone(on root: SCNNode) {
        if root.childNode(withName: "htJVUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVUStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrestFrameBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJVUSoil(on root: SCNNode) {
        if root.childNode(withName: "htJVUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVUSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCrestFrameBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVUCloth(on root: SCNNode) {
        if root.childNode(withName: "htJVUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVUCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCrestFrameBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVUBase(on root: SCNNode) {
        if root.childNode(withName: "htJVUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVUBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCrestFrameBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVUShadow(on root: SCNNode) {
        if root.childNode(withName: "htJVUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVUShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCrestFrameBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrestFrameBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
