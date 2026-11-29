import SceneKit
import UIKit

/// Soft HT SoftHayloftDoveMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHayloftDoveMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGTUBlooms(on: root)
        addGTUStems(on: root)
        addGTULeaves(on: root)
        addGTUBees(on: root)
        addGTUDew(on: root)
        addGTUGrass(on: root)
        addGTUButterfly(on: root)
        addGTUStone(on: root)
        addGTUSoil(on: root)
        addGTUCloth(on: root)
        addGTUBase(on: root)
        addGTUShadow(on: root)
        polishSoftHayloftDoveMossCrestMaterials(on: root)
    }

    private static func addGTUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGTUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTUBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHayloftDoveMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGTUStems(on root: SCNNode) {
        if root.childNode(withName: "htGTUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTUStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHayloftDoveMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGTULeaves(on root: SCNNode) {
        if root.childNode(withName: "htGTULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTULeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHayloftDoveMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGTUBees(on root: SCNNode) {
        if root.childNode(withName: "htGTUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTUBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHayloftDoveMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGTUDew(on root: SCNNode) {
        if root.childNode(withName: "htGTUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTUDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHayloftDoveMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGTUGrass(on root: SCNNode) {
        if root.childNode(withName: "htGTUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTUGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHayloftDoveMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGTUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGTUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTUButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHayloftDoveMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGTUStone(on root: SCNNode) {
        if root.childNode(withName: "htGTUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTUStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHayloftDoveMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGTUSoil(on root: SCNNode) {
        if root.childNode(withName: "htGTUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTUSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHayloftDoveMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGTUCloth(on root: SCNNode) {
        if root.childNode(withName: "htGTUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTUCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHayloftDoveMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGTUBase(on root: SCNNode) {
        if root.childNode(withName: "htGTUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTUBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHayloftDoveMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGTUShadow(on root: SCNNode) {
        if root.childNode(withName: "htGTUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTUShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHayloftDoveMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHayloftDoveMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
