import SceneKit
import UIKit

/// Soft HT SoftCAGlueMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCAGlueMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDFUBlooms(on: root)
        addDFUStems(on: root)
        addDFULeaves(on: root)
        addDFUBees(on: root)
        addDFUDew(on: root)
        addDFUGrass(on: root)
        addDFUButterfly(on: root)
        addDFUStone(on: root)
        addDFUSoil(on: root)
        addDFUCloth(on: root)
        addDFUBase(on: root)
        addDFUShadow(on: root)
        polishSoftCAGlueMossCrestMaterials(on: root)
    }

    private static func addDFUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDFUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFUBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCAGlueMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFUStems(on root: SCNNode) {
        if root.childNode(withName: "htDFUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFUStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCAGlueMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDFULeaves(on root: SCNNode) {
        if root.childNode(withName: "htDFULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFULeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCAGlueMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDFUBees(on root: SCNNode) {
        if root.childNode(withName: "htDFUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFUBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCAGlueMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFUDew(on root: SCNNode) {
        if root.childNode(withName: "htDFUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFUDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCAGlueMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDFUGrass(on root: SCNNode) {
        if root.childNode(withName: "htDFUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFUGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCAGlueMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDFUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDFUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFUButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCAGlueMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFUStone(on root: SCNNode) {
        if root.childNode(withName: "htDFUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFUStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCAGlueMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDFUSoil(on root: SCNNode) {
        if root.childNode(withName: "htDFUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFUSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCAGlueMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFUCloth(on root: SCNNode) {
        if root.childNode(withName: "htDFUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFUCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCAGlueMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFUBase(on root: SCNNode) {
        if root.childNode(withName: "htDFUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFUBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCAGlueMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFUShadow(on root: SCNNode) {
        if root.childNode(withName: "htDFUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFUShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCAGlueMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCAGlueMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
