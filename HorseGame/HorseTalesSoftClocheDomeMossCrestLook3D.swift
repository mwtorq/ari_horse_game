import SceneKit
import UIKit

/// Soft HT SoftClocheDomeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftClocheDomeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDQDBlooms(on: root)
        addDQDStems(on: root)
        addDQDLeaves(on: root)
        addDQDBees(on: root)
        addDQDDew(on: root)
        addDQDGrass(on: root)
        addDQDButterfly(on: root)
        addDQDStone(on: root)
        addDQDSoil(on: root)
        addDQDCloth(on: root)
        addDQDBase(on: root)
        addDQDShadow(on: root)
        polishSoftClocheDomeMossCrestMaterials(on: root)
    }

    private static func addDQDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDQDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQDBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softClocheDomeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQDStems(on root: SCNNode) {
        if root.childNode(withName: "htDQDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQDStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softClocheDomeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDQDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDQDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQDLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softClocheDomeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDQDBees(on root: SCNNode) {
        if root.childNode(withName: "htDQDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQDBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softClocheDomeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQDDew(on root: SCNNode) {
        if root.childNode(withName: "htDQDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQDDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softClocheDomeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDQDGrass(on root: SCNNode) {
        if root.childNode(withName: "htDQDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQDGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softClocheDomeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDQDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDQDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQDButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softClocheDomeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQDStone(on root: SCNNode) {
        if root.childNode(withName: "htDQDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQDStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softClocheDomeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDQDSoil(on root: SCNNode) {
        if root.childNode(withName: "htDQDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQDSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softClocheDomeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQDCloth(on root: SCNNode) {
        if root.childNode(withName: "htDQDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQDCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softClocheDomeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQDBase(on root: SCNNode) {
        if root.childNode(withName: "htDQDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQDBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softClocheDomeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQDShadow(on root: SCNNode) {
        if root.childNode(withName: "htDQDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQDShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softClocheDomeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftClocheDomeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
