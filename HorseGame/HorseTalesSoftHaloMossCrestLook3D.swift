import SceneKit
import UIKit

/// Soft HT SoftHaloMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHaloMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBoyBlooms(on: root)
        addBoyStems(on: root)
        addBoyLeaves(on: root)
        addBoyBees(on: root)
        addBoyDew(on: root)
        addBoyGrass(on: root)
        addBoyButterfly(on: root)
        addBoyStone(on: root)
        addBoySoil(on: root)
        addBoyCloth(on: root)
        addBoyBase(on: root)
        addBoyShadow(on: root)
        polishSoftHaloMossCrestMaterials(on: root)
    }

    private static func addBoyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBoyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBoyBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softHaloMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBoyStems(on root: SCNNode) {
        if root.childNode(withName: "htBoyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBoyStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softHaloMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBoyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBoyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBoyLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softHaloMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBoyBees(on root: SCNNode) {
        if root.childNode(withName: "htBoyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBoyBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softHaloMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBoyDew(on root: SCNNode) {
        if root.childNode(withName: "htBoyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBoyDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softHaloMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBoyGrass(on root: SCNNode) {
        if root.childNode(withName: "htBoyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBoyGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softHaloMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBoyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBoyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBoyButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softHaloMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBoyStone(on root: SCNNode) {
        if root.childNode(withName: "htBoyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBoyStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softHaloMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBoySoil(on root: SCNNode) {
        if root.childNode(withName: "htBoySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBoySoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHaloMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBoyCloth(on root: SCNNode) {
        if root.childNode(withName: "htBoyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBoyCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHaloMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBoyBase(on root: SCNNode) {
        if root.childNode(withName: "htBoyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBoyBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHaloMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBoyShadow(on root: SCNNode) {
        if root.childNode(withName: "htBoyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBoyShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHaloMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHaloMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
