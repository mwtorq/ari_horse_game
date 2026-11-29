import SceneKit
import UIKit

/// Soft HT SoftSaladBowlMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaladBowlMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDXDBlooms(on: root)
        addDXDStems(on: root)
        addDXDLeaves(on: root)
        addDXDBees(on: root)
        addDXDDew(on: root)
        addDXDGrass(on: root)
        addDXDButterfly(on: root)
        addDXDStone(on: root)
        addDXDSoil(on: root)
        addDXDCloth(on: root)
        addDXDBase(on: root)
        addDXDShadow(on: root)
        polishSoftSaladBowlMossCrestMaterials(on: root)
    }

    private static func addDXDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDXDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXDBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaladBowlMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXDStems(on root: SCNNode) {
        if root.childNode(withName: "htDXDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXDStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaladBowlMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDXDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDXDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXDLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaladBowlMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDXDBees(on root: SCNNode) {
        if root.childNode(withName: "htDXDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXDBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaladBowlMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXDDew(on root: SCNNode) {
        if root.childNode(withName: "htDXDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXDDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaladBowlMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDXDGrass(on root: SCNNode) {
        if root.childNode(withName: "htDXDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXDGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaladBowlMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDXDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDXDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXDButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaladBowlMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXDStone(on root: SCNNode) {
        if root.childNode(withName: "htDXDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXDStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaladBowlMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDXDSoil(on root: SCNNode) {
        if root.childNode(withName: "htDXDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXDSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSaladBowlMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXDCloth(on root: SCNNode) {
        if root.childNode(withName: "htDXDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXDCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSaladBowlMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXDBase(on root: SCNNode) {
        if root.childNode(withName: "htDXDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXDBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSaladBowlMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXDShadow(on root: SCNNode) {
        if root.childNode(withName: "htDXDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXDShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSaladBowlMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaladBowlMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
