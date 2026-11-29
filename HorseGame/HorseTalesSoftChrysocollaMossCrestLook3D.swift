import SceneKit
import UIKit

/// Soft HT SoftChrysocollaMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChrysocollaMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGbqBlooms(on: root)
        addGbqStems(on: root)
        addGbqLeaves(on: root)
        addGbqBees(on: root)
        addGbqDew(on: root)
        addGbqGrass(on: root)
        addGbqButterfly(on: root)
        addGbqStone(on: root)
        addGbqSoil(on: root)
        addGbqCloth(on: root)
        addGbqBase(on: root)
        addGbqShadow(on: root)
        polishSoftChrysocollaMossCrestMaterials(on: root)
    }

    private static func addGbqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGbqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbqBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softChrysocollaMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGbqStems(on root: SCNNode) {
        if root.childNode(withName: "htGbqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbqStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softChrysocollaMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGbqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGbqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbqLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softChrysocollaMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGbqBees(on root: SCNNode) {
        if root.childNode(withName: "htGbqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbqBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softChrysocollaMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGbqDew(on root: SCNNode) {
        if root.childNode(withName: "htGbqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbqDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softChrysocollaMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGbqGrass(on root: SCNNode) {
        if root.childNode(withName: "htGbqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbqGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softChrysocollaMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGbqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGbqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbqButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softChrysocollaMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGbqStone(on root: SCNNode) {
        if root.childNode(withName: "htGbqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbqStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softChrysocollaMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGbqSoil(on root: SCNNode) {
        if root.childNode(withName: "htGbqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbqSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChrysocollaMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGbqCloth(on root: SCNNode) {
        if root.childNode(withName: "htGbqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbqCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChrysocollaMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGbqBase(on root: SCNNode) {
        if root.childNode(withName: "htGbqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbqBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChrysocollaMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGbqShadow(on root: SCNNode) {
        if root.childNode(withName: "htGbqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbqShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChrysocollaMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChrysocollaMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
