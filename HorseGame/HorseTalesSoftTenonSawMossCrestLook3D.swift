import SceneKit
import UIKit

/// Soft HT SoftTenonSawMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTenonSawMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDCWBlooms(on: root)
        addDCWStems(on: root)
        addDCWLeaves(on: root)
        addDCWBees(on: root)
        addDCWDew(on: root)
        addDCWGrass(on: root)
        addDCWButterfly(on: root)
        addDCWStone(on: root)
        addDCWSoil(on: root)
        addDCWCloth(on: root)
        addDCWBase(on: root)
        addDCWShadow(on: root)
        polishSoftTenonSawMossCrestMaterials(on: root)
    }

    private static func addDCWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDCWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCWBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softTenonSawMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCWStems(on root: SCNNode) {
        if root.childNode(withName: "htDCWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCWStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softTenonSawMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDCWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDCWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCWLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softTenonSawMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDCWBees(on root: SCNNode) {
        if root.childNode(withName: "htDCWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCWBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softTenonSawMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCWDew(on root: SCNNode) {
        if root.childNode(withName: "htDCWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCWDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softTenonSawMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDCWGrass(on root: SCNNode) {
        if root.childNode(withName: "htDCWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCWGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softTenonSawMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDCWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDCWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCWButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softTenonSawMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCWStone(on root: SCNNode) {
        if root.childNode(withName: "htDCWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCWStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softTenonSawMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDCWSoil(on root: SCNNode) {
        if root.childNode(withName: "htDCWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCWSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTenonSawMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCWCloth(on root: SCNNode) {
        if root.childNode(withName: "htDCWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCWCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTenonSawMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCWBase(on root: SCNNode) {
        if root.childNode(withName: "htDCWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCWBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTenonSawMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCWShadow(on root: SCNNode) {
        if root.childNode(withName: "htDCWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCWShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTenonSawMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTenonSawMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
