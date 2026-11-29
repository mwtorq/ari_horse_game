import SceneKit
import UIKit

/// Soft HT SoftSandCastleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSandCastleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSleBlooms(on: root)
        addSleStems(on: root)
        addSleLeaves(on: root)
        addSleBees(on: root)
        addSleDew(on: root)
        addSleGrass(on: root)
        addSleButterfly(on: root)
        addSleStone(on: root)
        addSleSoil(on: root)
        addSleCloth(on: root)
        addSleBase(on: root)
        addSleShadow(on: root)
        polishSoftSandCastleMossCrestMaterials(on: root)
    }

    private static func addSleBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSleBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSleBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSandCastleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSleStems(on root: SCNNode) {
        if root.childNode(withName: "htSleStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSleStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSandCastleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSleLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSleLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSleLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSandCastleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSleBees(on root: SCNNode) {
        if root.childNode(withName: "htSleBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSleBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSandCastleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSleDew(on root: SCNNode) {
        if root.childNode(withName: "htSleDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSleDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSandCastleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSleGrass(on root: SCNNode) {
        if root.childNode(withName: "htSleGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSleGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSandCastleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSleButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSleButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSleButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSandCastleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSleStone(on root: SCNNode) {
        if root.childNode(withName: "htSleStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSleStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSandCastleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSleSoil(on root: SCNNode) {
        if root.childNode(withName: "htSleSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSleSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSandCastleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSleCloth(on root: SCNNode) {
        if root.childNode(withName: "htSleCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSleCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSandCastleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSleBase(on root: SCNNode) {
        if root.childNode(withName: "htSleBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSleBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSandCastleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSleShadow(on root: SCNNode) {
        if root.childNode(withName: "htSleShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSleShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSandCastleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSandCastleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
