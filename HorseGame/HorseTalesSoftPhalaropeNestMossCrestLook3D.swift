import SceneKit
import UIKit

/// Soft HT SoftPhalaropeNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPhalaropeNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBMNBlooms(on: root)
        addBMNStems(on: root)
        addBMNLeaves(on: root)
        addBMNBees(on: root)
        addBMNDew(on: root)
        addBMNGrass(on: root)
        addBMNButterfly(on: root)
        addBMNStone(on: root)
        addBMNSoil(on: root)
        addBMNCloth(on: root)
        addBMNBase(on: root)
        addBMNShadow(on: root)
        polishSoftPhalaropeNestMossCrestMaterials(on: root)
    }

    private static func addBMNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBMNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMNBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPhalaropeNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMNStems(on root: SCNNode) {
        if root.childNode(withName: "htBMNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMNStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPhalaropeNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBMNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBMNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMNLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPhalaropeNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBMNBees(on root: SCNNode) {
        if root.childNode(withName: "htBMNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMNBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPhalaropeNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMNDew(on root: SCNNode) {
        if root.childNode(withName: "htBMNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMNDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPhalaropeNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBMNGrass(on root: SCNNode) {
        if root.childNode(withName: "htBMNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMNGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPhalaropeNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBMNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBMNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMNButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPhalaropeNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMNStone(on root: SCNNode) {
        if root.childNode(withName: "htBMNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMNStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPhalaropeNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBMNSoil(on root: SCNNode) {
        if root.childNode(withName: "htBMNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMNSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPhalaropeNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMNCloth(on root: SCNNode) {
        if root.childNode(withName: "htBMNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMNCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPhalaropeNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMNBase(on root: SCNNode) {
        if root.childNode(withName: "htBMNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMNBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPhalaropeNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMNShadow(on root: SCNNode) {
        if root.childNode(withName: "htBMNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMNShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPhalaropeNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPhalaropeNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
