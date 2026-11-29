import SceneKit
import UIKit

/// Soft HT SoftGrainMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGrainMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCjwBlooms(on: root)
        addCjwStems(on: root)
        addCjwLeaves(on: root)
        addCjwBees(on: root)
        addCjwDew(on: root)
        addCjwGrass(on: root)
        addCjwButterfly(on: root)
        addCjwStone(on: root)
        addCjwSoil(on: root)
        addCjwCloth(on: root)
        addCjwBase(on: root)
        addCjwShadow(on: root)
        polishSoftGrainMossCrestMaterials(on: root)
    }

    private static func addCjwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCjwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCjwBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGrainMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCjwStems(on root: SCNNode) {
        if root.childNode(withName: "htCjwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCjwStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGrainMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCjwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCjwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCjwLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGrainMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCjwBees(on root: SCNNode) {
        if root.childNode(withName: "htCjwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCjwBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGrainMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCjwDew(on root: SCNNode) {
        if root.childNode(withName: "htCjwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCjwDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGrainMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCjwGrass(on root: SCNNode) {
        if root.childNode(withName: "htCjwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCjwGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGrainMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCjwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCjwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCjwButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGrainMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCjwStone(on root: SCNNode) {
        if root.childNode(withName: "htCjwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCjwStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGrainMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCjwSoil(on root: SCNNode) {
        if root.childNode(withName: "htCjwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCjwSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGrainMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCjwCloth(on root: SCNNode) {
        if root.childNode(withName: "htCjwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCjwCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGrainMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCjwBase(on root: SCNNode) {
        if root.childNode(withName: "htCjwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCjwBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGrainMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCjwShadow(on root: SCNNode) {
        if root.childNode(withName: "htCjwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCjwShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGrainMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGrainMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
