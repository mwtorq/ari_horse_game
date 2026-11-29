import SceneKit
import UIKit

/// Soft HT SoftWrenNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWrenNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBIWBlooms(on: root)
        addBIWStems(on: root)
        addBIWLeaves(on: root)
        addBIWBees(on: root)
        addBIWDew(on: root)
        addBIWGrass(on: root)
        addBIWButterfly(on: root)
        addBIWStone(on: root)
        addBIWSoil(on: root)
        addBIWCloth(on: root)
        addBIWBase(on: root)
        addBIWShadow(on: root)
        polishSoftWrenNestMossCrestMaterials(on: root)
    }

    private static func addBIWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBIWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIWBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softWrenNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBIWStems(on root: SCNNode) {
        if root.childNode(withName: "htBIWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIWStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softWrenNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBIWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBIWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIWLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softWrenNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBIWBees(on root: SCNNode) {
        if root.childNode(withName: "htBIWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIWBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softWrenNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBIWDew(on root: SCNNode) {
        if root.childNode(withName: "htBIWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIWDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softWrenNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBIWGrass(on root: SCNNode) {
        if root.childNode(withName: "htBIWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIWGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softWrenNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBIWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBIWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIWButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softWrenNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBIWStone(on root: SCNNode) {
        if root.childNode(withName: "htBIWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIWStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softWrenNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBIWSoil(on root: SCNNode) {
        if root.childNode(withName: "htBIWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIWSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWrenNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBIWCloth(on root: SCNNode) {
        if root.childNode(withName: "htBIWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIWCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWrenNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBIWBase(on root: SCNNode) {
        if root.childNode(withName: "htBIWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIWBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWrenNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBIWShadow(on root: SCNNode) {
        if root.childNode(withName: "htBIWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIWShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWrenNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWrenNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
