import SceneKit
import UIKit

/// Soft HT SoftHayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDjwBlooms(on: root)
        addDjwStems(on: root)
        addDjwLeaves(on: root)
        addDjwBees(on: root)
        addDjwDew(on: root)
        addDjwGrass(on: root)
        addDjwButterfly(on: root)
        addDjwStone(on: root)
        addDjwSoil(on: root)
        addDjwCloth(on: root)
        addDjwBase(on: root)
        addDjwShadow(on: root)
        polishSoftHayMossCrestMaterials(on: root)
    }

    private static func addDjwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDjwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDjwBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDjwStems(on root: SCNNode) {
        if root.childNode(withName: "htDjwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDjwStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDjwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDjwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDjwLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDjwBees(on root: SCNNode) {
        if root.childNode(withName: "htDjwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDjwBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDjwDew(on root: SCNNode) {
        if root.childNode(withName: "htDjwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDjwDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDjwGrass(on root: SCNNode) {
        if root.childNode(withName: "htDjwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDjwGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDjwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDjwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDjwButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDjwStone(on root: SCNNode) {
        if root.childNode(withName: "htDjwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDjwStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDjwSoil(on root: SCNNode) {
        if root.childNode(withName: "htDjwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDjwSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDjwCloth(on root: SCNNode) {
        if root.childNode(withName: "htDjwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDjwCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDjwBase(on root: SCNNode) {
        if root.childNode(withName: "htDjwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDjwBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDjwShadow(on root: SCNNode) {
        if root.childNode(withName: "htDjwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDjwShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
