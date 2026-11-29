import SceneKit
import UIKit

/// Soft HT SoftManureCartMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftManureCartMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBZQBlooms(on: root)
        addBZQStems(on: root)
        addBZQLeaves(on: root)
        addBZQBees(on: root)
        addBZQDew(on: root)
        addBZQGrass(on: root)
        addBZQButterfly(on: root)
        addBZQStone(on: root)
        addBZQSoil(on: root)
        addBZQCloth(on: root)
        addBZQBase(on: root)
        addBZQShadow(on: root)
        polishSoftManureCartMossCrestMaterials(on: root)
    }

    private static func addBZQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBZQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZQBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softManureCartMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZQStems(on root: SCNNode) {
        if root.childNode(withName: "htBZQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZQStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softManureCartMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBZQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBZQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZQLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softManureCartMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBZQBees(on root: SCNNode) {
        if root.childNode(withName: "htBZQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZQBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softManureCartMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZQDew(on root: SCNNode) {
        if root.childNode(withName: "htBZQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZQDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softManureCartMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBZQGrass(on root: SCNNode) {
        if root.childNode(withName: "htBZQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZQGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softManureCartMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBZQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBZQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZQButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softManureCartMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZQStone(on root: SCNNode) {
        if root.childNode(withName: "htBZQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZQStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softManureCartMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBZQSoil(on root: SCNNode) {
        if root.childNode(withName: "htBZQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZQSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softManureCartMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZQCloth(on root: SCNNode) {
        if root.childNode(withName: "htBZQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZQCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softManureCartMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZQBase(on root: SCNNode) {
        if root.childNode(withName: "htBZQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZQBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softManureCartMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZQShadow(on root: SCNNode) {
        if root.childNode(withName: "htBZQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZQShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softManureCartMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftManureCartMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
