import SceneKit
import UIKit

/// Soft HT SoftFoghornMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFoghornMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDtqBlooms(on: root)
        addDtqStems(on: root)
        addDtqLeaves(on: root)
        addDtqBees(on: root)
        addDtqDew(on: root)
        addDtqGrass(on: root)
        addDtqButterfly(on: root)
        addDtqStone(on: root)
        addDtqSoil(on: root)
        addDtqCloth(on: root)
        addDtqBase(on: root)
        addDtqShadow(on: root)
        polishSoftFoghornMossCrestMaterials(on: root)
    }

    private static func addDtqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDtqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtqBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softFoghornMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDtqStems(on root: SCNNode) {
        if root.childNode(withName: "htDtqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtqStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softFoghornMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDtqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDtqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtqLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softFoghornMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDtqBees(on root: SCNNode) {
        if root.childNode(withName: "htDtqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtqBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softFoghornMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDtqDew(on root: SCNNode) {
        if root.childNode(withName: "htDtqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtqDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softFoghornMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDtqGrass(on root: SCNNode) {
        if root.childNode(withName: "htDtqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtqGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softFoghornMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDtqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDtqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtqButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softFoghornMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDtqStone(on root: SCNNode) {
        if root.childNode(withName: "htDtqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtqStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softFoghornMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDtqSoil(on root: SCNNode) {
        if root.childNode(withName: "htDtqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtqSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFoghornMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDtqCloth(on root: SCNNode) {
        if root.childNode(withName: "htDtqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtqCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFoghornMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDtqBase(on root: SCNNode) {
        if root.childNode(withName: "htDtqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtqBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFoghornMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDtqShadow(on root: SCNNode) {
        if root.childNode(withName: "htDtqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtqShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFoghornMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFoghornMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
