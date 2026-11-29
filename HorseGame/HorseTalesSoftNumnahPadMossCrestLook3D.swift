import SceneKit
import UIKit

/// Soft HT SoftNumnahPadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNumnahPadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFKBBlooms(on: root)
        addFKBStems(on: root)
        addFKBLeaves(on: root)
        addFKBBees(on: root)
        addFKBDew(on: root)
        addFKBGrass(on: root)
        addFKBButterfly(on: root)
        addFKBStone(on: root)
        addFKBSoil(on: root)
        addFKBCloth(on: root)
        addFKBBase(on: root)
        addFKBShadow(on: root)
        polishSoftNumnahPadMossCrestMaterials(on: root)
    }

    private static func addFKBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFKBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKBBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softNumnahPadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKBStems(on root: SCNNode) {
        if root.childNode(withName: "htFKBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKBStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softNumnahPadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFKBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFKBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKBLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softNumnahPadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFKBBees(on root: SCNNode) {
        if root.childNode(withName: "htFKBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKBBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softNumnahPadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKBDew(on root: SCNNode) {
        if root.childNode(withName: "htFKBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKBDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softNumnahPadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFKBGrass(on root: SCNNode) {
        if root.childNode(withName: "htFKBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKBGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softNumnahPadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFKBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFKBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKBButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softNumnahPadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKBStone(on root: SCNNode) {
        if root.childNode(withName: "htFKBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKBStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softNumnahPadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFKBSoil(on root: SCNNode) {
        if root.childNode(withName: "htFKBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKBSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNumnahPadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKBCloth(on root: SCNNode) {
        if root.childNode(withName: "htFKBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKBCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNumnahPadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKBBase(on root: SCNNode) {
        if root.childNode(withName: "htFKBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKBBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNumnahPadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKBShadow(on root: SCNNode) {
        if root.childNode(withName: "htFKBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKBShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNumnahPadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNumnahPadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
