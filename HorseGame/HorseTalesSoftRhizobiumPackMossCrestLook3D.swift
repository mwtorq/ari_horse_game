import SceneKit
import UIKit

/// Soft HT SoftRhizobiumPackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRhizobiumPackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDQZBlooms(on: root)
        addDQZStems(on: root)
        addDQZLeaves(on: root)
        addDQZBees(on: root)
        addDQZDew(on: root)
        addDQZGrass(on: root)
        addDQZButterfly(on: root)
        addDQZStone(on: root)
        addDQZSoil(on: root)
        addDQZCloth(on: root)
        addDQZBase(on: root)
        addDQZShadow(on: root)
        polishSoftRhizobiumPackMossCrestMaterials(on: root)
    }

    private static func addDQZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDQZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQZBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softRhizobiumPackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQZStems(on root: SCNNode) {
        if root.childNode(withName: "htDQZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQZStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softRhizobiumPackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDQZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDQZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQZLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softRhizobiumPackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDQZBees(on root: SCNNode) {
        if root.childNode(withName: "htDQZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQZBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softRhizobiumPackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQZDew(on root: SCNNode) {
        if root.childNode(withName: "htDQZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQZDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softRhizobiumPackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDQZGrass(on root: SCNNode) {
        if root.childNode(withName: "htDQZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQZGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softRhizobiumPackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDQZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDQZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQZButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softRhizobiumPackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQZStone(on root: SCNNode) {
        if root.childNode(withName: "htDQZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQZStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softRhizobiumPackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDQZSoil(on root: SCNNode) {
        if root.childNode(withName: "htDQZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQZSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRhizobiumPackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQZCloth(on root: SCNNode) {
        if root.childNode(withName: "htDQZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQZCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRhizobiumPackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQZBase(on root: SCNNode) {
        if root.childNode(withName: "htDQZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQZBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRhizobiumPackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQZShadow(on root: SCNNode) {
        if root.childNode(withName: "htDQZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQZShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRhizobiumPackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRhizobiumPackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
