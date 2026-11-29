import SceneKit
import UIKit

/// Soft HT SoftEarTwitchBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEarTwitchBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGEPBlooms(on: root)
        addGEPStems(on: root)
        addGEPLeaves(on: root)
        addGEPBees(on: root)
        addGEPDew(on: root)
        addGEPGrass(on: root)
        addGEPButterfly(on: root)
        addGEPStone(on: root)
        addGEPSoil(on: root)
        addGEPCloth(on: root)
        addGEPBase(on: root)
        addGEPShadow(on: root)
        polishSoftEarTwitchBarnMossCrestMaterials(on: root)
    }

    private static func addGEPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGEPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEPBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softEarTwitchBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGEPStems(on root: SCNNode) {
        if root.childNode(withName: "htGEPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEPStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softEarTwitchBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGEPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGEPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEPLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softEarTwitchBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGEPBees(on root: SCNNode) {
        if root.childNode(withName: "htGEPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEPBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softEarTwitchBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGEPDew(on root: SCNNode) {
        if root.childNode(withName: "htGEPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEPDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softEarTwitchBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGEPGrass(on root: SCNNode) {
        if root.childNode(withName: "htGEPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEPGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softEarTwitchBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGEPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGEPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEPButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softEarTwitchBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGEPStone(on root: SCNNode) {
        if root.childNode(withName: "htGEPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEPStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softEarTwitchBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGEPSoil(on root: SCNNode) {
        if root.childNode(withName: "htGEPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEPSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEarTwitchBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGEPCloth(on root: SCNNode) {
        if root.childNode(withName: "htGEPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEPCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEarTwitchBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGEPBase(on root: SCNNode) {
        if root.childNode(withName: "htGEPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEPBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEarTwitchBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGEPShadow(on root: SCNNode) {
        if root.childNode(withName: "htGEPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEPShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEarTwitchBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEarTwitchBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
