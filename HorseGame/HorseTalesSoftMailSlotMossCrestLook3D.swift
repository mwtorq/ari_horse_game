import SceneKit
import UIKit

/// Soft HT SoftMailSlotMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMailSlotMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addOaeBlooms(on: root)
        addOaeStems(on: root)
        addOaeLeaves(on: root)
        addOaeBees(on: root)
        addOaeDew(on: root)
        addOaeGrass(on: root)
        addOaeButterfly(on: root)
        addOaeStone(on: root)
        addOaeSoil(on: root)
        addOaeCloth(on: root)
        addOaeBase(on: root)
        addOaeShadow(on: root)
        polishSoftMailSlotMossCrestMaterials(on: root)
    }

    private static func addOaeBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOaeBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOaeBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softMailSlotMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOaeStems(on root: SCNNode) {
        if root.childNode(withName: "htOaeStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOaeStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softMailSlotMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOaeLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOaeLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOaeLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softMailSlotMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOaeBees(on root: SCNNode) {
        if root.childNode(withName: "htOaeBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOaeBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softMailSlotMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOaeDew(on root: SCNNode) {
        if root.childNode(withName: "htOaeDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOaeDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softMailSlotMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOaeGrass(on root: SCNNode) {
        if root.childNode(withName: "htOaeGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOaeGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softMailSlotMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOaeButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOaeButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOaeButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softMailSlotMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOaeStone(on root: SCNNode) {
        if root.childNode(withName: "htOaeStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOaeStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softMailSlotMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOaeSoil(on root: SCNNode) {
        if root.childNode(withName: "htOaeSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOaeSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMailSlotMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOaeCloth(on root: SCNNode) {
        if root.childNode(withName: "htOaeCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOaeCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMailSlotMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOaeBase(on root: SCNNode) {
        if root.childNode(withName: "htOaeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOaeBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMailSlotMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOaeShadow(on root: SCNNode) {
        if root.childNode(withName: "htOaeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOaeShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMailSlotMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMailSlotMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
