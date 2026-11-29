import SceneKit
import UIKit

/// Soft HT SoftShedMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShedMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGbwBlooms(on: root)
        addGbwStems(on: root)
        addGbwLeaves(on: root)
        addGbwBees(on: root)
        addGbwDew(on: root)
        addGbwGrass(on: root)
        addGbwButterfly(on: root)
        addGbwStone(on: root)
        addGbwSoil(on: root)
        addGbwCloth(on: root)
        addGbwBase(on: root)
        addGbwShadow(on: root)
        polishSoftShedMossCrestMaterials(on: root)
    }

    private static func addGbwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGbwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbwBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softShedMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGbwStems(on root: SCNNode) {
        if root.childNode(withName: "htGbwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbwStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softShedMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGbwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGbwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbwLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softShedMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGbwBees(on root: SCNNode) {
        if root.childNode(withName: "htGbwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbwBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softShedMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGbwDew(on root: SCNNode) {
        if root.childNode(withName: "htGbwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbwDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softShedMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGbwGrass(on root: SCNNode) {
        if root.childNode(withName: "htGbwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbwGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softShedMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGbwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGbwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbwButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softShedMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGbwStone(on root: SCNNode) {
        if root.childNode(withName: "htGbwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbwStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softShedMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGbwSoil(on root: SCNNode) {
        if root.childNode(withName: "htGbwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbwSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softShedMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGbwCloth(on root: SCNNode) {
        if root.childNode(withName: "htGbwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbwCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softShedMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGbwBase(on root: SCNNode) {
        if root.childNode(withName: "htGbwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbwBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softShedMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGbwShadow(on root: SCNNode) {
        if root.childNode(withName: "htGbwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbwShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softShedMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShedMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
