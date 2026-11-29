import SceneKit
import UIKit

/// Soft HT SoftSaddleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaddleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNbwBlooms(on: root)
        addNbwStems(on: root)
        addNbwLeaves(on: root)
        addNbwBees(on: root)
        addNbwDew(on: root)
        addNbwGrass(on: root)
        addNbwButterfly(on: root)
        addNbwStone(on: root)
        addNbwSoil(on: root)
        addNbwCloth(on: root)
        addNbwBase(on: root)
        addNbwShadow(on: root)
        polishSoftSaddleMossCrestMaterials(on: root)
    }

    private static func addNbwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNbwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbwBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaddleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNbwStems(on root: SCNNode) {
        if root.childNode(withName: "htNbwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbwStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaddleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNbwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNbwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbwLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaddleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNbwBees(on root: SCNNode) {
        if root.childNode(withName: "htNbwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbwBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaddleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNbwDew(on root: SCNNode) {
        if root.childNode(withName: "htNbwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbwDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaddleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNbwGrass(on root: SCNNode) {
        if root.childNode(withName: "htNbwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbwGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaddleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNbwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNbwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbwButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaddleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNbwStone(on root: SCNNode) {
        if root.childNode(withName: "htNbwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbwStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaddleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNbwSoil(on root: SCNNode) {
        if root.childNode(withName: "htNbwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbwSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSaddleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNbwCloth(on root: SCNNode) {
        if root.childNode(withName: "htNbwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbwCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSaddleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNbwBase(on root: SCNNode) {
        if root.childNode(withName: "htNbwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbwBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSaddleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNbwShadow(on root: SCNNode) {
        if root.childNode(withName: "htNbwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbwShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSaddleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaddleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
