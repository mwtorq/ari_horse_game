import SceneKit
import UIKit

/// Soft HT SoftSandingSpongeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSandingSpongeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDIWBlooms(on: root)
        addDIWStems(on: root)
        addDIWLeaves(on: root)
        addDIWBees(on: root)
        addDIWDew(on: root)
        addDIWGrass(on: root)
        addDIWButterfly(on: root)
        addDIWStone(on: root)
        addDIWSoil(on: root)
        addDIWCloth(on: root)
        addDIWBase(on: root)
        addDIWShadow(on: root)
        polishSoftSandingSpongeMossCrestMaterials(on: root)
    }

    private static func addDIWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDIWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIWBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSandingSpongeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDIWStems(on root: SCNNode) {
        if root.childNode(withName: "htDIWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIWStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSandingSpongeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDIWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDIWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIWLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSandingSpongeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDIWBees(on root: SCNNode) {
        if root.childNode(withName: "htDIWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIWBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSandingSpongeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDIWDew(on root: SCNNode) {
        if root.childNode(withName: "htDIWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIWDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSandingSpongeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDIWGrass(on root: SCNNode) {
        if root.childNode(withName: "htDIWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIWGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSandingSpongeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDIWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDIWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIWButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSandingSpongeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDIWStone(on root: SCNNode) {
        if root.childNode(withName: "htDIWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIWStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSandingSpongeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDIWSoil(on root: SCNNode) {
        if root.childNode(withName: "htDIWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIWSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSandingSpongeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDIWCloth(on root: SCNNode) {
        if root.childNode(withName: "htDIWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIWCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSandingSpongeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDIWBase(on root: SCNNode) {
        if root.childNode(withName: "htDIWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIWBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSandingSpongeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDIWShadow(on root: SCNNode) {
        if root.childNode(withName: "htDIWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIWShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSandingSpongeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSandingSpongeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
