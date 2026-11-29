import SceneKit
import UIKit

/// Soft HT SoftBoxwoodHedgeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBoxwoodHedgeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAOQBlooms(on: root)
        addAOQStems(on: root)
        addAOQLeaves(on: root)
        addAOQBees(on: root)
        addAOQDew(on: root)
        addAOQGrass(on: root)
        addAOQButterfly(on: root)
        addAOQStone(on: root)
        addAOQSoil(on: root)
        addAOQCloth(on: root)
        addAOQBase(on: root)
        addAOQShadow(on: root)
        polishSoftBoxwoodHedgeMossCrestMaterials(on: root)
    }

    private static func addAOQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAOQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOQBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBoxwoodHedgeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAOQStems(on root: SCNNode) {
        if root.childNode(withName: "htAOQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOQStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBoxwoodHedgeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAOQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAOQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOQLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBoxwoodHedgeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAOQBees(on root: SCNNode) {
        if root.childNode(withName: "htAOQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOQBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBoxwoodHedgeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAOQDew(on root: SCNNode) {
        if root.childNode(withName: "htAOQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOQDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBoxwoodHedgeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAOQGrass(on root: SCNNode) {
        if root.childNode(withName: "htAOQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOQGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBoxwoodHedgeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAOQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAOQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOQButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBoxwoodHedgeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAOQStone(on root: SCNNode) {
        if root.childNode(withName: "htAOQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOQStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBoxwoodHedgeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAOQSoil(on root: SCNNode) {
        if root.childNode(withName: "htAOQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOQSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBoxwoodHedgeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAOQCloth(on root: SCNNode) {
        if root.childNode(withName: "htAOQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOQCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBoxwoodHedgeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAOQBase(on root: SCNNode) {
        if root.childNode(withName: "htAOQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOQBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBoxwoodHedgeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAOQShadow(on root: SCNNode) {
        if root.childNode(withName: "htAOQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOQShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBoxwoodHedgeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBoxwoodHedgeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
