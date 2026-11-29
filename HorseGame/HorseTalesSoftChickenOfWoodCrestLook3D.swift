import SceneKit
import UIKit

/// Soft HT SoftChickenOfWoodCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChickenOfWoodCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDccBlooms(on: root)
        addDccStems(on: root)
        addDccLeaves(on: root)
        addDccBees(on: root)
        addDccDew(on: root)
        addDccGrass(on: root)
        addDccButterfly(on: root)
        addDccStone(on: root)
        addDccSoil(on: root)
        addDccCloth(on: root)
        addDccBase(on: root)
        addDccShadow(on: root)
        polishSoftChickenOfWoodCrestMaterials(on: root)
    }

    private static func addDccBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDccBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDccBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softChickenOfWoodCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDccStems(on root: SCNNode) {
        if root.childNode(withName: "htDccStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDccStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softChickenOfWoodCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDccLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDccLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDccLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softChickenOfWoodCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDccBees(on root: SCNNode) {
        if root.childNode(withName: "htDccBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDccBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softChickenOfWoodCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDccDew(on root: SCNNode) {
        if root.childNode(withName: "htDccDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDccDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softChickenOfWoodCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDccGrass(on root: SCNNode) {
        if root.childNode(withName: "htDccGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDccGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softChickenOfWoodCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDccButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDccButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDccButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softChickenOfWoodCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDccStone(on root: SCNNode) {
        if root.childNode(withName: "htDccStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDccStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softChickenOfWoodCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDccSoil(on root: SCNNode) {
        if root.childNode(withName: "htDccSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDccSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChickenOfWoodCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDccCloth(on root: SCNNode) {
        if root.childNode(withName: "htDccCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDccCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChickenOfWoodCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDccBase(on root: SCNNode) {
        if root.childNode(withName: "htDccBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDccBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChickenOfWoodCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDccShadow(on root: SCNNode) {
        if root.childNode(withName: "htDccShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDccShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChickenOfWoodCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChickenOfWoodCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
