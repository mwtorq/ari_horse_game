import SceneKit
import UIKit

/// Soft HT SoftFilterWrenchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFilterWrenchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCQUBlooms(on: root)
        addCQUStems(on: root)
        addCQULeaves(on: root)
        addCQUBees(on: root)
        addCQUDew(on: root)
        addCQUGrass(on: root)
        addCQUButterfly(on: root)
        addCQUStone(on: root)
        addCQUSoil(on: root)
        addCQUCloth(on: root)
        addCQUBase(on: root)
        addCQUShadow(on: root)
        polishSoftFilterWrenchMossCrestMaterials(on: root)
    }

    private static func addCQUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCQUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQUBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softFilterWrenchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQUStems(on root: SCNNode) {
        if root.childNode(withName: "htCQUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQUStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softFilterWrenchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCQULeaves(on root: SCNNode) {
        if root.childNode(withName: "htCQULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQULeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softFilterWrenchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCQUBees(on root: SCNNode) {
        if root.childNode(withName: "htCQUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQUBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softFilterWrenchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQUDew(on root: SCNNode) {
        if root.childNode(withName: "htCQUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQUDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softFilterWrenchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCQUGrass(on root: SCNNode) {
        if root.childNode(withName: "htCQUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQUGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softFilterWrenchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCQUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCQUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQUButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softFilterWrenchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQUStone(on root: SCNNode) {
        if root.childNode(withName: "htCQUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQUStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softFilterWrenchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCQUSoil(on root: SCNNode) {
        if root.childNode(withName: "htCQUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQUSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFilterWrenchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQUCloth(on root: SCNNode) {
        if root.childNode(withName: "htCQUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQUCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFilterWrenchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQUBase(on root: SCNNode) {
        if root.childNode(withName: "htCQUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQUBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFilterWrenchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQUShadow(on root: SCNNode) {
        if root.childNode(withName: "htCQUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQUShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFilterWrenchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFilterWrenchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
