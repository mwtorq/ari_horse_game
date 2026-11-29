import SceneKit
import UIKit

/// Soft HT SoftNyjerTubeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNyjerTubeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDSJBlooms(on: root)
        addDSJStems(on: root)
        addDSJLeaves(on: root)
        addDSJBees(on: root)
        addDSJDew(on: root)
        addDSJGrass(on: root)
        addDSJButterfly(on: root)
        addDSJStone(on: root)
        addDSJSoil(on: root)
        addDSJCloth(on: root)
        addDSJBase(on: root)
        addDSJShadow(on: root)
        polishSoftNyjerTubeMossCrestMaterials(on: root)
    }

    private static func addDSJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDSJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSJBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softNyjerTubeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSJStems(on root: SCNNode) {
        if root.childNode(withName: "htDSJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSJStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softNyjerTubeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDSJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDSJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSJLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softNyjerTubeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDSJBees(on root: SCNNode) {
        if root.childNode(withName: "htDSJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSJBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softNyjerTubeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSJDew(on root: SCNNode) {
        if root.childNode(withName: "htDSJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSJDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softNyjerTubeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDSJGrass(on root: SCNNode) {
        if root.childNode(withName: "htDSJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSJGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softNyjerTubeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDSJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDSJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSJButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softNyjerTubeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSJStone(on root: SCNNode) {
        if root.childNode(withName: "htDSJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSJStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softNyjerTubeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDSJSoil(on root: SCNNode) {
        if root.childNode(withName: "htDSJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSJSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softNyjerTubeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSJCloth(on root: SCNNode) {
        if root.childNode(withName: "htDSJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSJCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softNyjerTubeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSJBase(on root: SCNNode) {
        if root.childNode(withName: "htDSJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSJBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softNyjerTubeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSJShadow(on root: SCNNode) {
        if root.childNode(withName: "htDSJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSJShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softNyjerTubeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNyjerTubeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
