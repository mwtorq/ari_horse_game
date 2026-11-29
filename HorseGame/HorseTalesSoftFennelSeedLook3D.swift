import SceneKit
import UIKit

/// Soft HT SoftFennelSeed accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFennelSeedLook3D {

    static func applyAll(on root: SCNNode) {
        addFnsBlooms(on: root)
        addFnsStems(on: root)
        addFnsLeaves(on: root)
        addFnsBees(on: root)
        addFnsDew(on: root)
        addFnsGrass(on: root)
        addFnsButterfly(on: root)
        addFnsStone(on: root)
        addFnsSoil(on: root)
        addFnsCloth(on: root)
        addFnsBase(on: root)
        addFnsShadow(on: root)
        polishSoftFennelSeedMaterials(on: root)
    }

    private static func addFnsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFnsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFnsBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFennelSeedBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFnsStems(on root: SCNNode) {
        if root.childNode(withName: "htFnsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFnsStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFennelSeedStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFnsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFnsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFnsLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFennelSeedLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFnsBees(on root: SCNNode) {
        if root.childNode(withName: "htFnsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFnsBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFennelSeedBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFnsDew(on root: SCNNode) {
        if root.childNode(withName: "htFnsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFnsDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFennelSeedDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFnsGrass(on root: SCNNode) {
        if root.childNode(withName: "htFnsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFnsGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFennelSeedGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFnsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFnsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFnsButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFennelSeedButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFnsStone(on root: SCNNode) {
        if root.childNode(withName: "htFnsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFnsStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFennelSeedStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFnsSoil(on root: SCNNode) {
        if root.childNode(withName: "htFnsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFnsSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFennelSeedSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFnsCloth(on root: SCNNode) {
        if root.childNode(withName: "htFnsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFnsCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFennelSeedCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFnsBase(on root: SCNNode) {
        if root.childNode(withName: "htFnsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFnsBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFennelSeedBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFnsShadow(on root: SCNNode) {
        if root.childNode(withName: "htFnsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFnsShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFennelSeedShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFennelSeedMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
