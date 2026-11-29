import SceneKit
import UIKit

/// Soft HT SoftHollyBerryMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHollyBerryMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWlwBlooms(on: root)
        addWlwStems(on: root)
        addWlwLeaves(on: root)
        addWlwBees(on: root)
        addWlwDew(on: root)
        addWlwGrass(on: root)
        addWlwButterfly(on: root)
        addWlwStone(on: root)
        addWlwSoil(on: root)
        addWlwCloth(on: root)
        addWlwBase(on: root)
        addWlwShadow(on: root)
        polishSoftHollyBerryMossCrestMaterials(on: root)
    }

    private static func addWlwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWlwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWlwBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softHollyBerryMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWlwStems(on root: SCNNode) {
        if root.childNode(withName: "htWlwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWlwStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softHollyBerryMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWlwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWlwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWlwLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softHollyBerryMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWlwBees(on root: SCNNode) {
        if root.childNode(withName: "htWlwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWlwBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softHollyBerryMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWlwDew(on root: SCNNode) {
        if root.childNode(withName: "htWlwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWlwDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softHollyBerryMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWlwGrass(on root: SCNNode) {
        if root.childNode(withName: "htWlwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWlwGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softHollyBerryMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWlwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWlwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWlwButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softHollyBerryMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWlwStone(on root: SCNNode) {
        if root.childNode(withName: "htWlwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWlwStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softHollyBerryMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWlwSoil(on root: SCNNode) {
        if root.childNode(withName: "htWlwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWlwSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHollyBerryMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWlwCloth(on root: SCNNode) {
        if root.childNode(withName: "htWlwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWlwCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHollyBerryMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWlwBase(on root: SCNNode) {
        if root.childNode(withName: "htWlwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWlwBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHollyBerryMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWlwShadow(on root: SCNNode) {
        if root.childNode(withName: "htWlwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWlwShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHollyBerryMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHollyBerryMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
