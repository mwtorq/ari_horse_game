import SceneKit
import UIKit

/// Soft HT SoftBreedingRollerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBreedingRollerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGBQBlooms(on: root)
        addGBQStems(on: root)
        addGBQLeaves(on: root)
        addGBQBees(on: root)
        addGBQDew(on: root)
        addGBQGrass(on: root)
        addGBQButterfly(on: root)
        addGBQStone(on: root)
        addGBQSoil(on: root)
        addGBQCloth(on: root)
        addGBQBase(on: root)
        addGBQShadow(on: root)
        polishSoftBreedingRollerMossCrestMaterials(on: root)
    }

    private static func addGBQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGBQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBQBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBreedingRollerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBQStems(on root: SCNNode) {
        if root.childNode(withName: "htGBQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBQStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBreedingRollerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGBQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGBQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBQLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBreedingRollerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGBQBees(on root: SCNNode) {
        if root.childNode(withName: "htGBQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBQBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBreedingRollerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBQDew(on root: SCNNode) {
        if root.childNode(withName: "htGBQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBQDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBreedingRollerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGBQGrass(on root: SCNNode) {
        if root.childNode(withName: "htGBQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBQGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBreedingRollerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGBQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGBQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBQButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBreedingRollerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBQStone(on root: SCNNode) {
        if root.childNode(withName: "htGBQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBQStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBreedingRollerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGBQSoil(on root: SCNNode) {
        if root.childNode(withName: "htGBQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBQSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBreedingRollerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBQCloth(on root: SCNNode) {
        if root.childNode(withName: "htGBQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBQCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBreedingRollerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBQBase(on root: SCNNode) {
        if root.childNode(withName: "htGBQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBQBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBreedingRollerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBQShadow(on root: SCNNode) {
        if root.childNode(withName: "htGBQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBQShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBreedingRollerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBreedingRollerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
