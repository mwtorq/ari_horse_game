import SceneKit
import UIKit

/// Soft HT DaffodilCluster accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesDaffodilClusterLook3D {

    static func applyAll(on root: SCNNode) {
        addDfcBlooms(on: root)
        addDfcStems(on: root)
        addDfcLeaves(on: root)
        addDfcBees(on: root)
        addDfcDew(on: root)
        addDfcGrass(on: root)
        addDfcButterfly(on: root)
        addDfcStone(on: root)
        addDfcSoil(on: root)
        addDfcCloth(on: root)
        addDfcBase(on: root)
        addDfcShadow(on: root)
        polishDaffodilClusterMaterials(on: root)
    }

    private static func addDfcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDfcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDfcBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.daffodilClusterBloom(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i % 4) * 0.12, 0.16, p.z + 0.7 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDfcStems(on root: SCNNode) {
        if root.childNode(withName: "htDfcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDfcStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.daffodilClusterStem(index: i)
            st.position = SCNVector3(p.x + -0.25 + Float(i % 4) * 0.12, 0.08, p.z + 0.7 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDfcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDfcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDfcLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.daffodilClusterLeaf(index: i)
            l.position = SCNVector3(p.x + -0.3 + Float(i) * 0.12, 0.19, p.z + 0.6499999999999999)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDfcBees(on root: SCNNode) {
        if root.childNode(withName: "htDfcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDfcBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.daffodilClusterBee(index: i)
            b.position = SCNVector3(p.x + -0.15 + Float(i) * 0.12, 0.26, p.z + 0.7999999999999999)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDfcDew(on root: SCNNode) {
        if root.childNode(withName: "htDfcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDfcDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.daffodilClusterDew(index: i)
            d.position = SCNVector3(p.x + -0.2 + Float(i) * 0.08, 0.09, p.z + 0.75)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDfcGrass(on root: SCNNode) {
        if root.childNode(withName: "htDfcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDfcGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.daffodilClusterGrass(index: i)
            g.position = SCNVector3(p.x + -0.35 + Float(i) * 0.1, 0.18, p.z + 0.6)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDfcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDfcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDfcButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.daffodilClusterButterfly(index: i)
            b.position = SCNVector3(p.x + -0.1 + Float(i) * 0.2, 0.32, p.z + 0.85)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDfcStone(on root: SCNNode) {
        if root.childNode(withName: "htDfcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDfcStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.daffodilClusterStone(index: i)
            st.position = SCNVector3(p.x + -0.4 + Float(i) * 0.18, 0.05, p.z + 0.85)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDfcSoil(on root: SCNNode) {
        if root.childNode(withName: "htDfcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDfcSoil"
        let p = WorldCoords3D.place(.lawn)
        let so = GeometryKit3D.daffodilClusterSoil()
        so.position = SCNVector3(p.x + -0.1, 0.03, p.z + 0.75)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addDfcCloth(on root: SCNNode) {
        if root.childNode(withName: "htDfcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDfcCloth"
        let p = WorldCoords3D.place(.lawn)
        let c = GeometryKit3D.daffodilClusterCloth()
        c.position = SCNVector3(p.x + -0.1, 0.04, p.z + 0.75)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addDfcBase(on root: SCNNode) {
        if root.childNode(withName: "htDfcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDfcBase"
        let p = WorldCoords3D.place(.lawn)
        let b = GeometryKit3D.daffodilClusterBase()
        b.position = SCNVector3(p.x + -0.1, 0.01, p.z + 0.75)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addDfcShadow(on root: SCNNode) {
        if root.childNode(withName: "htDfcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDfcShadow"
        let p = WorldCoords3D.place(.lawn)
        let sh = GeometryKit3D.daffodilClusterShadow()
        sh.position = SCNVector3(p.x + -0.1, 0.005, p.z + 0.75)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishDaffodilClusterMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
