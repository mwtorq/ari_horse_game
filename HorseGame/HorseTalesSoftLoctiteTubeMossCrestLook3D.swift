import SceneKit
import UIKit

/// Soft HT SoftLoctiteTubeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLoctiteTubeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCSUBlooms(on: root)
        addCSUStems(on: root)
        addCSULeaves(on: root)
        addCSUBees(on: root)
        addCSUDew(on: root)
        addCSUGrass(on: root)
        addCSUButterfly(on: root)
        addCSUStone(on: root)
        addCSUSoil(on: root)
        addCSUCloth(on: root)
        addCSUBase(on: root)
        addCSUShadow(on: root)
        polishSoftLoctiteTubeMossCrestMaterials(on: root)
    }

    private static func addCSUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCSUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSUBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLoctiteTubeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCSUStems(on root: SCNNode) {
        if root.childNode(withName: "htCSUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSUStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLoctiteTubeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCSULeaves(on root: SCNNode) {
        if root.childNode(withName: "htCSULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSULeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLoctiteTubeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCSUBees(on root: SCNNode) {
        if root.childNode(withName: "htCSUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSUBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLoctiteTubeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCSUDew(on root: SCNNode) {
        if root.childNode(withName: "htCSUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSUDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLoctiteTubeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCSUGrass(on root: SCNNode) {
        if root.childNode(withName: "htCSUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSUGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLoctiteTubeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCSUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCSUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSUButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLoctiteTubeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCSUStone(on root: SCNNode) {
        if root.childNode(withName: "htCSUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSUStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLoctiteTubeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCSUSoil(on root: SCNNode) {
        if root.childNode(withName: "htCSUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSUSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLoctiteTubeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCSUCloth(on root: SCNNode) {
        if root.childNode(withName: "htCSUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSUCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLoctiteTubeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCSUBase(on root: SCNNode) {
        if root.childNode(withName: "htCSUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSUBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLoctiteTubeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCSUShadow(on root: SCNNode) {
        if root.childNode(withName: "htCSUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSUShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLoctiteTubeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLoctiteTubeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
