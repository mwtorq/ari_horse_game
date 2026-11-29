import SceneKit
import UIKit

/// Soft HT SoftOakWoodwartCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOakWoodwartCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDawBlooms(on: root)
        addDawStems(on: root)
        addDawLeaves(on: root)
        addDawBees(on: root)
        addDawDew(on: root)
        addDawGrass(on: root)
        addDawButterfly(on: root)
        addDawStone(on: root)
        addDawSoil(on: root)
        addDawCloth(on: root)
        addDawBase(on: root)
        addDawShadow(on: root)
        polishSoftOakWoodwartCrestMaterials(on: root)
    }

    private static func addDawBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDawBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDawBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softOakWoodwartCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDawStems(on root: SCNNode) {
        if root.childNode(withName: "htDawStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDawStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softOakWoodwartCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDawLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDawLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDawLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softOakWoodwartCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDawBees(on root: SCNNode) {
        if root.childNode(withName: "htDawBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDawBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softOakWoodwartCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDawDew(on root: SCNNode) {
        if root.childNode(withName: "htDawDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDawDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softOakWoodwartCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDawGrass(on root: SCNNode) {
        if root.childNode(withName: "htDawGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDawGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softOakWoodwartCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDawButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDawButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDawButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softOakWoodwartCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDawStone(on root: SCNNode) {
        if root.childNode(withName: "htDawStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDawStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softOakWoodwartCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDawSoil(on root: SCNNode) {
        if root.childNode(withName: "htDawSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDawSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softOakWoodwartCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDawCloth(on root: SCNNode) {
        if root.childNode(withName: "htDawCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDawCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softOakWoodwartCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDawBase(on root: SCNNode) {
        if root.childNode(withName: "htDawBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDawBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softOakWoodwartCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDawShadow(on root: SCNNode) {
        if root.childNode(withName: "htDawShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDawShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softOakWoodwartCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOakWoodwartCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
