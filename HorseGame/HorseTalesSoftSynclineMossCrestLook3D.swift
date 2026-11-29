import SceneKit
import UIKit

/// Soft HT SoftSynclineMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSynclineMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addByeBlooms(on: root)
        addByeStems(on: root)
        addByeLeaves(on: root)
        addByeBees(on: root)
        addByeDew(on: root)
        addByeGrass(on: root)
        addByeButterfly(on: root)
        addByeStone(on: root)
        addByeSoil(on: root)
        addByeCloth(on: root)
        addByeBase(on: root)
        addByeShadow(on: root)
        polishSoftSynclineMossCrestMaterials(on: root)
    }

    private static func addByeBlooms(on root: SCNNode) {
        if root.childNode(withName: "htByeBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htByeBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSynclineMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addByeStems(on root: SCNNode) {
        if root.childNode(withName: "htByeStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htByeStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSynclineMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addByeLeaves(on root: SCNNode) {
        if root.childNode(withName: "htByeLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htByeLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSynclineMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addByeBees(on root: SCNNode) {
        if root.childNode(withName: "htByeBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htByeBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSynclineMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addByeDew(on root: SCNNode) {
        if root.childNode(withName: "htByeDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htByeDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSynclineMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addByeGrass(on root: SCNNode) {
        if root.childNode(withName: "htByeGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htByeGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSynclineMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addByeButterfly(on root: SCNNode) {
        if root.childNode(withName: "htByeButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htByeButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSynclineMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addByeStone(on root: SCNNode) {
        if root.childNode(withName: "htByeStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htByeStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSynclineMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addByeSoil(on root: SCNNode) {
        if root.childNode(withName: "htByeSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htByeSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSynclineMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addByeCloth(on root: SCNNode) {
        if root.childNode(withName: "htByeCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htByeCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSynclineMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addByeBase(on root: SCNNode) {
        if root.childNode(withName: "htByeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htByeBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSynclineMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addByeShadow(on root: SCNNode) {
        if root.childNode(withName: "htByeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htByeShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSynclineMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSynclineMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
