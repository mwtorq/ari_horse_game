import SceneKit
import UIKit

/// Soft HT SoftSpringBarleyRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpringBarleyRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAEQBlooms(on: root)
        addAEQStems(on: root)
        addAEQLeaves(on: root)
        addAEQBees(on: root)
        addAEQDew(on: root)
        addAEQGrass(on: root)
        addAEQButterfly(on: root)
        addAEQStone(on: root)
        addAEQSoil(on: root)
        addAEQCloth(on: root)
        addAEQBase(on: root)
        addAEQShadow(on: root)
        polishSoftSpringBarleyRowMossCrestMaterials(on: root)
    }

    private static func addAEQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAEQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEQBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpringBarleyRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAEQStems(on root: SCNNode) {
        if root.childNode(withName: "htAEQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEQStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpringBarleyRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAEQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAEQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEQLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpringBarleyRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAEQBees(on root: SCNNode) {
        if root.childNode(withName: "htAEQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEQBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpringBarleyRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAEQDew(on root: SCNNode) {
        if root.childNode(withName: "htAEQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEQDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpringBarleyRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAEQGrass(on root: SCNNode) {
        if root.childNode(withName: "htAEQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEQGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpringBarleyRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAEQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAEQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEQButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpringBarleyRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAEQStone(on root: SCNNode) {
        if root.childNode(withName: "htAEQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEQStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpringBarleyRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAEQSoil(on root: SCNNode) {
        if root.childNode(withName: "htAEQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEQSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpringBarleyRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAEQCloth(on root: SCNNode) {
        if root.childNode(withName: "htAEQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEQCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpringBarleyRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAEQBase(on root: SCNNode) {
        if root.childNode(withName: "htAEQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEQBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpringBarleyRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAEQShadow(on root: SCNNode) {
        if root.childNode(withName: "htAEQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEQShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpringBarleyRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpringBarleyRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
