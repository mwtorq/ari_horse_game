import SceneKit
import UIKit

/// Soft HT SoftCabbageRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCabbageRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAIQBlooms(on: root)
        addAIQStems(on: root)
        addAIQLeaves(on: root)
        addAIQBees(on: root)
        addAIQDew(on: root)
        addAIQGrass(on: root)
        addAIQButterfly(on: root)
        addAIQStone(on: root)
        addAIQSoil(on: root)
        addAIQCloth(on: root)
        addAIQBase(on: root)
        addAIQShadow(on: root)
        polishSoftCabbageRowMossCrestMaterials(on: root)
    }

    private static func addAIQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAIQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIQBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCabbageRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAIQStems(on root: SCNNode) {
        if root.childNode(withName: "htAIQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIQStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCabbageRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAIQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAIQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIQLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCabbageRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAIQBees(on root: SCNNode) {
        if root.childNode(withName: "htAIQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIQBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCabbageRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAIQDew(on root: SCNNode) {
        if root.childNode(withName: "htAIQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIQDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCabbageRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAIQGrass(on root: SCNNode) {
        if root.childNode(withName: "htAIQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIQGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCabbageRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAIQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAIQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIQButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCabbageRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAIQStone(on root: SCNNode) {
        if root.childNode(withName: "htAIQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIQStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCabbageRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAIQSoil(on root: SCNNode) {
        if root.childNode(withName: "htAIQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIQSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCabbageRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAIQCloth(on root: SCNNode) {
        if root.childNode(withName: "htAIQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIQCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCabbageRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAIQBase(on root: SCNNode) {
        if root.childNode(withName: "htAIQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIQBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCabbageRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAIQShadow(on root: SCNNode) {
        if root.childNode(withName: "htAIQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIQShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCabbageRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCabbageRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
