import SceneKit
import UIKit

/// Soft HT SoftBarnKickPlateMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnKickPlateMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGOPBlooms(on: root)
        addGOPStems(on: root)
        addGOPLeaves(on: root)
        addGOPBees(on: root)
        addGOPDew(on: root)
        addGOPGrass(on: root)
        addGOPButterfly(on: root)
        addGOPStone(on: root)
        addGOPSoil(on: root)
        addGOPCloth(on: root)
        addGOPBase(on: root)
        addGOPShadow(on: root)
        polishSoftBarnKickPlateMossCrestMaterials(on: root)
    }

    private static func addGOPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGOPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOPBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnKickPlateMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGOPStems(on root: SCNNode) {
        if root.childNode(withName: "htGOPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOPStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnKickPlateMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGOPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGOPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOPLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnKickPlateMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGOPBees(on root: SCNNode) {
        if root.childNode(withName: "htGOPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOPBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnKickPlateMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGOPDew(on root: SCNNode) {
        if root.childNode(withName: "htGOPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOPDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnKickPlateMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGOPGrass(on root: SCNNode) {
        if root.childNode(withName: "htGOPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOPGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnKickPlateMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGOPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGOPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOPButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnKickPlateMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGOPStone(on root: SCNNode) {
        if root.childNode(withName: "htGOPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOPStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnKickPlateMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGOPSoil(on root: SCNNode) {
        if root.childNode(withName: "htGOPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOPSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBarnKickPlateMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGOPCloth(on root: SCNNode) {
        if root.childNode(withName: "htGOPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOPCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBarnKickPlateMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGOPBase(on root: SCNNode) {
        if root.childNode(withName: "htGOPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOPBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBarnKickPlateMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGOPShadow(on root: SCNNode) {
        if root.childNode(withName: "htGOPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOPShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBarnKickPlateMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnKickPlateMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
