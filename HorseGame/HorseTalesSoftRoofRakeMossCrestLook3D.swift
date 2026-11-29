import SceneKit
import UIKit

/// Soft HT SoftRoofRakeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRoofRakeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDLQBlooms(on: root)
        addDLQStems(on: root)
        addDLQLeaves(on: root)
        addDLQBees(on: root)
        addDLQDew(on: root)
        addDLQGrass(on: root)
        addDLQButterfly(on: root)
        addDLQStone(on: root)
        addDLQSoil(on: root)
        addDLQCloth(on: root)
        addDLQBase(on: root)
        addDLQShadow(on: root)
        polishSoftRoofRakeMossCrestMaterials(on: root)
    }

    private static func addDLQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDLQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLQBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softRoofRakeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLQStems(on root: SCNNode) {
        if root.childNode(withName: "htDLQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLQStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softRoofRakeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDLQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDLQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLQLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softRoofRakeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDLQBees(on root: SCNNode) {
        if root.childNode(withName: "htDLQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLQBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softRoofRakeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLQDew(on root: SCNNode) {
        if root.childNode(withName: "htDLQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLQDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softRoofRakeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDLQGrass(on root: SCNNode) {
        if root.childNode(withName: "htDLQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLQGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softRoofRakeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDLQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDLQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLQButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softRoofRakeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLQStone(on root: SCNNode) {
        if root.childNode(withName: "htDLQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLQStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softRoofRakeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDLQSoil(on root: SCNNode) {
        if root.childNode(withName: "htDLQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLQSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRoofRakeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLQCloth(on root: SCNNode) {
        if root.childNode(withName: "htDLQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLQCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRoofRakeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLQBase(on root: SCNNode) {
        if root.childNode(withName: "htDLQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLQBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRoofRakeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLQShadow(on root: SCNNode) {
        if root.childNode(withName: "htDLQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLQShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRoofRakeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRoofRakeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
