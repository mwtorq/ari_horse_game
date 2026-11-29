import SceneKit
import UIKit

/// Soft HT SoftRoundPenCurveMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRoundPenCurveMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHBPBlooms(on: root)
        addHBPStems(on: root)
        addHBPLeaves(on: root)
        addHBPBees(on: root)
        addHBPDew(on: root)
        addHBPGrass(on: root)
        addHBPButterfly(on: root)
        addHBPStone(on: root)
        addHBPSoil(on: root)
        addHBPCloth(on: root)
        addHBPBase(on: root)
        addHBPShadow(on: root)
        polishSoftRoundPenCurveMossCrestMaterials(on: root)
    }

    private static func addHBPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHBPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBPBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softRoundPenCurveMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBPStems(on root: SCNNode) {
        if root.childNode(withName: "htHBPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBPStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softRoundPenCurveMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHBPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHBPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBPLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softRoundPenCurveMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHBPBees(on root: SCNNode) {
        if root.childNode(withName: "htHBPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBPBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softRoundPenCurveMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBPDew(on root: SCNNode) {
        if root.childNode(withName: "htHBPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBPDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softRoundPenCurveMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHBPGrass(on root: SCNNode) {
        if root.childNode(withName: "htHBPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBPGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softRoundPenCurveMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHBPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHBPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBPButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softRoundPenCurveMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBPStone(on root: SCNNode) {
        if root.childNode(withName: "htHBPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBPStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softRoundPenCurveMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHBPSoil(on root: SCNNode) {
        if root.childNode(withName: "htHBPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBPSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRoundPenCurveMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBPCloth(on root: SCNNode) {
        if root.childNode(withName: "htHBPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBPCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRoundPenCurveMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBPBase(on root: SCNNode) {
        if root.childNode(withName: "htHBPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBPBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRoundPenCurveMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBPShadow(on root: SCNNode) {
        if root.childNode(withName: "htHBPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBPShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRoundPenCurveMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRoundPenCurveMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
