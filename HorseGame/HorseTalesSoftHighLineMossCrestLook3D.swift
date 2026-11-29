import SceneKit
import UIKit

/// Soft HT SoftHighLineMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHighLineMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCNQBlooms(on: root)
        addCNQStems(on: root)
        addCNQLeaves(on: root)
        addCNQBees(on: root)
        addCNQDew(on: root)
        addCNQGrass(on: root)
        addCNQButterfly(on: root)
        addCNQStone(on: root)
        addCNQSoil(on: root)
        addCNQCloth(on: root)
        addCNQBase(on: root)
        addCNQShadow(on: root)
        polishSoftHighLineMossCrestMaterials(on: root)
    }

    private static func addCNQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCNQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNQBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softHighLineMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNQStems(on root: SCNNode) {
        if root.childNode(withName: "htCNQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNQStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softHighLineMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCNQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCNQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNQLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softHighLineMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCNQBees(on root: SCNNode) {
        if root.childNode(withName: "htCNQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNQBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softHighLineMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNQDew(on root: SCNNode) {
        if root.childNode(withName: "htCNQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNQDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softHighLineMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCNQGrass(on root: SCNNode) {
        if root.childNode(withName: "htCNQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNQGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softHighLineMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCNQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCNQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNQButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softHighLineMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNQStone(on root: SCNNode) {
        if root.childNode(withName: "htCNQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNQStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softHighLineMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCNQSoil(on root: SCNNode) {
        if root.childNode(withName: "htCNQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNQSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHighLineMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNQCloth(on root: SCNNode) {
        if root.childNode(withName: "htCNQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNQCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHighLineMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNQBase(on root: SCNNode) {
        if root.childNode(withName: "htCNQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNQBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHighLineMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNQShadow(on root: SCNNode) {
        if root.childNode(withName: "htCNQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNQShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHighLineMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHighLineMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
