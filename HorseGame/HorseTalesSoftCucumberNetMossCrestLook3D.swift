import SceneKit
import UIKit

/// Soft HT SoftCucumberNetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCucumberNetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDPQBlooms(on: root)
        addDPQStems(on: root)
        addDPQLeaves(on: root)
        addDPQBees(on: root)
        addDPQDew(on: root)
        addDPQGrass(on: root)
        addDPQButterfly(on: root)
        addDPQStone(on: root)
        addDPQSoil(on: root)
        addDPQCloth(on: root)
        addDPQBase(on: root)
        addDPQShadow(on: root)
        polishSoftCucumberNetMossCrestMaterials(on: root)
    }

    private static func addDPQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDPQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPQBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCucumberNetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPQStems(on root: SCNNode) {
        if root.childNode(withName: "htDPQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPQStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCucumberNetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDPQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDPQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPQLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCucumberNetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDPQBees(on root: SCNNode) {
        if root.childNode(withName: "htDPQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPQBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCucumberNetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPQDew(on root: SCNNode) {
        if root.childNode(withName: "htDPQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPQDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCucumberNetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDPQGrass(on root: SCNNode) {
        if root.childNode(withName: "htDPQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPQGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCucumberNetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDPQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDPQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPQButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCucumberNetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPQStone(on root: SCNNode) {
        if root.childNode(withName: "htDPQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPQStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCucumberNetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDPQSoil(on root: SCNNode) {
        if root.childNode(withName: "htDPQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPQSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCucumberNetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPQCloth(on root: SCNNode) {
        if root.childNode(withName: "htDPQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPQCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCucumberNetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPQBase(on root: SCNNode) {
        if root.childNode(withName: "htDPQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPQBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCucumberNetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPQShadow(on root: SCNNode) {
        if root.childNode(withName: "htDPQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPQShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCucumberNetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCucumberNetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
