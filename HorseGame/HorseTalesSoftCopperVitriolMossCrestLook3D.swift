import SceneKit
import UIKit

/// Soft HT SoftCopperVitriolMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCopperVitriolMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFARBlooms(on: root)
        addFARStems(on: root)
        addFARLeaves(on: root)
        addFARBees(on: root)
        addFARDew(on: root)
        addFARGrass(on: root)
        addFARButterfly(on: root)
        addFARStone(on: root)
        addFARSoil(on: root)
        addFARCloth(on: root)
        addFARBase(on: root)
        addFARShadow(on: root)
        polishSoftCopperVitriolMossCrestMaterials(on: root)
    }

    private static func addFARBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFARBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFARBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCopperVitriolMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFARStems(on root: SCNNode) {
        if root.childNode(withName: "htFARStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFARStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCopperVitriolMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFARLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFARLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFARLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCopperVitriolMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFARBees(on root: SCNNode) {
        if root.childNode(withName: "htFARBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFARBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCopperVitriolMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFARDew(on root: SCNNode) {
        if root.childNode(withName: "htFARDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFARDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCopperVitriolMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFARGrass(on root: SCNNode) {
        if root.childNode(withName: "htFARGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFARGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCopperVitriolMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFARButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFARButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFARButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCopperVitriolMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFARStone(on root: SCNNode) {
        if root.childNode(withName: "htFARStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFARStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCopperVitriolMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFARSoil(on root: SCNNode) {
        if root.childNode(withName: "htFARSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFARSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCopperVitriolMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFARCloth(on root: SCNNode) {
        if root.childNode(withName: "htFARCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFARCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCopperVitriolMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFARBase(on root: SCNNode) {
        if root.childNode(withName: "htFARBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFARBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCopperVitriolMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFARShadow(on root: SCNNode) {
        if root.childNode(withName: "htFARShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFARShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCopperVitriolMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCopperVitriolMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
