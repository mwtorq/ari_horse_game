import SceneKit
import UIKit

/// Soft HT SoftAbrasivePadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAbrasivePadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDJQBlooms(on: root)
        addDJQStems(on: root)
        addDJQLeaves(on: root)
        addDJQBees(on: root)
        addDJQDew(on: root)
        addDJQGrass(on: root)
        addDJQButterfly(on: root)
        addDJQStone(on: root)
        addDJQSoil(on: root)
        addDJQCloth(on: root)
        addDJQBase(on: root)
        addDJQShadow(on: root)
        polishSoftAbrasivePadMossCrestMaterials(on: root)
    }

    private static func addDJQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDJQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJQBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softAbrasivePadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJQStems(on root: SCNNode) {
        if root.childNode(withName: "htDJQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJQStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softAbrasivePadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDJQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDJQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJQLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softAbrasivePadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDJQBees(on root: SCNNode) {
        if root.childNode(withName: "htDJQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJQBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softAbrasivePadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJQDew(on root: SCNNode) {
        if root.childNode(withName: "htDJQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJQDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softAbrasivePadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDJQGrass(on root: SCNNode) {
        if root.childNode(withName: "htDJQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJQGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softAbrasivePadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDJQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDJQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJQButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softAbrasivePadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJQStone(on root: SCNNode) {
        if root.childNode(withName: "htDJQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJQStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softAbrasivePadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDJQSoil(on root: SCNNode) {
        if root.childNode(withName: "htDJQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJQSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAbrasivePadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJQCloth(on root: SCNNode) {
        if root.childNode(withName: "htDJQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJQCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAbrasivePadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJQBase(on root: SCNNode) {
        if root.childNode(withName: "htDJQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJQBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAbrasivePadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJQShadow(on root: SCNNode) {
        if root.childNode(withName: "htDJQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJQShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAbrasivePadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAbrasivePadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
