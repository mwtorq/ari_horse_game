import SceneKit
import UIKit

/// Soft HT SoftSumacClusterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSumacClusterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTlwBlooms(on: root)
        addTlwStems(on: root)
        addTlwLeaves(on: root)
        addTlwBees(on: root)
        addTlwDew(on: root)
        addTlwGrass(on: root)
        addTlwButterfly(on: root)
        addTlwStone(on: root)
        addTlwSoil(on: root)
        addTlwCloth(on: root)
        addTlwBase(on: root)
        addTlwShadow(on: root)
        polishSoftSumacClusterMossCrestMaterials(on: root)
    }

    private static func addTlwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTlwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTlwBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSumacClusterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTlwStems(on root: SCNNode) {
        if root.childNode(withName: "htTlwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTlwStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSumacClusterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTlwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTlwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTlwLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSumacClusterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTlwBees(on root: SCNNode) {
        if root.childNode(withName: "htTlwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTlwBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSumacClusterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTlwDew(on root: SCNNode) {
        if root.childNode(withName: "htTlwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTlwDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSumacClusterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTlwGrass(on root: SCNNode) {
        if root.childNode(withName: "htTlwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTlwGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSumacClusterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTlwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTlwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTlwButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSumacClusterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTlwStone(on root: SCNNode) {
        if root.childNode(withName: "htTlwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTlwStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSumacClusterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTlwSoil(on root: SCNNode) {
        if root.childNode(withName: "htTlwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTlwSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSumacClusterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTlwCloth(on root: SCNNode) {
        if root.childNode(withName: "htTlwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTlwCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSumacClusterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTlwBase(on root: SCNNode) {
        if root.childNode(withName: "htTlwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTlwBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSumacClusterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTlwShadow(on root: SCNNode) {
        if root.childNode(withName: "htTlwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTlwShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSumacClusterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSumacClusterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
