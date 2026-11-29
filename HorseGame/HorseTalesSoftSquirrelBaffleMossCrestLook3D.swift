import SceneKit
import UIKit

/// Soft HT SoftSquirrelBaffleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSquirrelBaffleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addUaeBlooms(on: root)
        addUaeStems(on: root)
        addUaeLeaves(on: root)
        addUaeBees(on: root)
        addUaeDew(on: root)
        addUaeGrass(on: root)
        addUaeButterfly(on: root)
        addUaeStone(on: root)
        addUaeSoil(on: root)
        addUaeCloth(on: root)
        addUaeBase(on: root)
        addUaeShadow(on: root)
        polishSoftSquirrelBaffleMossCrestMaterials(on: root)
    }

    private static func addUaeBlooms(on root: SCNNode) {
        if root.childNode(withName: "htUaeBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUaeBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSquirrelBaffleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUaeStems(on root: SCNNode) {
        if root.childNode(withName: "htUaeStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUaeStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSquirrelBaffleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUaeLeaves(on root: SCNNode) {
        if root.childNode(withName: "htUaeLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUaeLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSquirrelBaffleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addUaeBees(on root: SCNNode) {
        if root.childNode(withName: "htUaeBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUaeBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSquirrelBaffleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUaeDew(on root: SCNNode) {
        if root.childNode(withName: "htUaeDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUaeDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSquirrelBaffleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addUaeGrass(on root: SCNNode) {
        if root.childNode(withName: "htUaeGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUaeGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSquirrelBaffleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addUaeButterfly(on root: SCNNode) {
        if root.childNode(withName: "htUaeButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUaeButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSquirrelBaffleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUaeStone(on root: SCNNode) {
        if root.childNode(withName: "htUaeStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUaeStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSquirrelBaffleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUaeSoil(on root: SCNNode) {
        if root.childNode(withName: "htUaeSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUaeSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSquirrelBaffleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUaeCloth(on root: SCNNode) {
        if root.childNode(withName: "htUaeCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUaeCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSquirrelBaffleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUaeBase(on root: SCNNode) {
        if root.childNode(withName: "htUaeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUaeBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSquirrelBaffleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUaeShadow(on root: SCNNode) {
        if root.childNode(withName: "htUaeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUaeShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSquirrelBaffleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSquirrelBaffleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
