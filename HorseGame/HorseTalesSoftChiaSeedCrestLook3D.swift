import SceneKit
import UIKit

/// Soft HT SoftChiaSeedCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChiaSeedCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPhhBlooms(on: root)
        addPhhStems(on: root)
        addPhhLeaves(on: root)
        addPhhBees(on: root)
        addPhhDew(on: root)
        addPhhGrass(on: root)
        addPhhButterfly(on: root)
        addPhhStone(on: root)
        addPhhSoil(on: root)
        addPhhCloth(on: root)
        addPhhBase(on: root)
        addPhhShadow(on: root)
        polishSoftChiaSeedCrestMaterials(on: root)
    }

    private static func addPhhBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPhhBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPhhBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softChiaSeedCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPhhStems(on root: SCNNode) {
        if root.childNode(withName: "htPhhStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPhhStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softChiaSeedCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPhhLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPhhLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPhhLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softChiaSeedCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPhhBees(on root: SCNNode) {
        if root.childNode(withName: "htPhhBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPhhBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softChiaSeedCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPhhDew(on root: SCNNode) {
        if root.childNode(withName: "htPhhDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPhhDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softChiaSeedCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPhhGrass(on root: SCNNode) {
        if root.childNode(withName: "htPhhGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPhhGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softChiaSeedCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPhhButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPhhButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPhhButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softChiaSeedCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPhhStone(on root: SCNNode) {
        if root.childNode(withName: "htPhhStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPhhStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softChiaSeedCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPhhSoil(on root: SCNNode) {
        if root.childNode(withName: "htPhhSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPhhSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChiaSeedCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPhhCloth(on root: SCNNode) {
        if root.childNode(withName: "htPhhCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPhhCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChiaSeedCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPhhBase(on root: SCNNode) {
        if root.childNode(withName: "htPhhBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPhhBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChiaSeedCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPhhShadow(on root: SCNNode) {
        if root.childNode(withName: "htPhhShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPhhShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChiaSeedCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChiaSeedCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
