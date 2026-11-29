import SceneKit
import UIKit

/// Soft HT SoftBatHouseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBatHouseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addXaeBlooms(on: root)
        addXaeStems(on: root)
        addXaeLeaves(on: root)
        addXaeBees(on: root)
        addXaeDew(on: root)
        addXaeGrass(on: root)
        addXaeButterfly(on: root)
        addXaeStone(on: root)
        addXaeSoil(on: root)
        addXaeCloth(on: root)
        addXaeBase(on: root)
        addXaeShadow(on: root)
        polishSoftBatHouseMossCrestMaterials(on: root)
    }

    private static func addXaeBlooms(on root: SCNNode) {
        if root.childNode(withName: "htXaeBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXaeBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBatHouseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXaeStems(on root: SCNNode) {
        if root.childNode(withName: "htXaeStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXaeStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBatHouseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXaeLeaves(on root: SCNNode) {
        if root.childNode(withName: "htXaeLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXaeLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBatHouseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addXaeBees(on root: SCNNode) {
        if root.childNode(withName: "htXaeBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXaeBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBatHouseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXaeDew(on root: SCNNode) {
        if root.childNode(withName: "htXaeDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXaeDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBatHouseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addXaeGrass(on root: SCNNode) {
        if root.childNode(withName: "htXaeGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXaeGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBatHouseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addXaeButterfly(on root: SCNNode) {
        if root.childNode(withName: "htXaeButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXaeButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBatHouseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXaeStone(on root: SCNNode) {
        if root.childNode(withName: "htXaeStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXaeStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBatHouseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXaeSoil(on root: SCNNode) {
        if root.childNode(withName: "htXaeSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXaeSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBatHouseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXaeCloth(on root: SCNNode) {
        if root.childNode(withName: "htXaeCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXaeCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBatHouseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXaeBase(on root: SCNNode) {
        if root.childNode(withName: "htXaeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXaeBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBatHouseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXaeShadow(on root: SCNNode) {
        if root.childNode(withName: "htXaeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXaeShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBatHouseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBatHouseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
