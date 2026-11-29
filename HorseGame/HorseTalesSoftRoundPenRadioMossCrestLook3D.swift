import SceneKit
import UIKit

/// Soft HT SoftRoundPenRadioMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRoundPenRadioMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHCJBlooms(on: root)
        addHCJStems(on: root)
        addHCJLeaves(on: root)
        addHCJBees(on: root)
        addHCJDew(on: root)
        addHCJGrass(on: root)
        addHCJButterfly(on: root)
        addHCJStone(on: root)
        addHCJSoil(on: root)
        addHCJCloth(on: root)
        addHCJBase(on: root)
        addHCJShadow(on: root)
        polishSoftRoundPenRadioMossCrestMaterials(on: root)
    }

    private static func addHCJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHCJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCJBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softRoundPenRadioMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHCJStems(on root: SCNNode) {
        if root.childNode(withName: "htHCJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCJStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softRoundPenRadioMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHCJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHCJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCJLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softRoundPenRadioMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHCJBees(on root: SCNNode) {
        if root.childNode(withName: "htHCJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCJBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softRoundPenRadioMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHCJDew(on root: SCNNode) {
        if root.childNode(withName: "htHCJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCJDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softRoundPenRadioMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHCJGrass(on root: SCNNode) {
        if root.childNode(withName: "htHCJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCJGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softRoundPenRadioMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHCJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHCJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCJButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softRoundPenRadioMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHCJStone(on root: SCNNode) {
        if root.childNode(withName: "htHCJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCJStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softRoundPenRadioMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHCJSoil(on root: SCNNode) {
        if root.childNode(withName: "htHCJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCJSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRoundPenRadioMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHCJCloth(on root: SCNNode) {
        if root.childNode(withName: "htHCJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCJCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRoundPenRadioMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHCJBase(on root: SCNNode) {
        if root.childNode(withName: "htHCJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCJBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRoundPenRadioMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHCJShadow(on root: SCNNode) {
        if root.childNode(withName: "htHCJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCJShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRoundPenRadioMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRoundPenRadioMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
