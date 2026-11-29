import SceneKit
import UIKit

/// Soft HT SoftHalterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHalterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPjwBlooms(on: root)
        addPjwStems(on: root)
        addPjwLeaves(on: root)
        addPjwBees(on: root)
        addPjwDew(on: root)
        addPjwGrass(on: root)
        addPjwButterfly(on: root)
        addPjwStone(on: root)
        addPjwSoil(on: root)
        addPjwCloth(on: root)
        addPjwBase(on: root)
        addPjwShadow(on: root)
        polishSoftHalterMossCrestMaterials(on: root)
    }

    private static func addPjwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPjwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPjwBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHalterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPjwStems(on root: SCNNode) {
        if root.childNode(withName: "htPjwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPjwStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHalterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPjwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPjwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPjwLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHalterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPjwBees(on root: SCNNode) {
        if root.childNode(withName: "htPjwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPjwBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHalterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPjwDew(on root: SCNNode) {
        if root.childNode(withName: "htPjwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPjwDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHalterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPjwGrass(on root: SCNNode) {
        if root.childNode(withName: "htPjwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPjwGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHalterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPjwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPjwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPjwButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHalterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPjwStone(on root: SCNNode) {
        if root.childNode(withName: "htPjwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPjwStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHalterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPjwSoil(on root: SCNNode) {
        if root.childNode(withName: "htPjwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPjwSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHalterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPjwCloth(on root: SCNNode) {
        if root.childNode(withName: "htPjwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPjwCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHalterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPjwBase(on root: SCNNode) {
        if root.childNode(withName: "htPjwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPjwBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHalterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPjwShadow(on root: SCNNode) {
        if root.childNode(withName: "htPjwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPjwShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHalterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHalterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
