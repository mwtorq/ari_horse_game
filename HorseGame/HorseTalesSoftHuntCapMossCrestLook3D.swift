import SceneKit
import UIKit

/// Soft HT SoftHuntCapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHuntCapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBETBlooms(on: root)
        addBETStems(on: root)
        addBETLeaves(on: root)
        addBETBees(on: root)
        addBETDew(on: root)
        addBETGrass(on: root)
        addBETButterfly(on: root)
        addBETStone(on: root)
        addBETSoil(on: root)
        addBETCloth(on: root)
        addBETBase(on: root)
        addBETShadow(on: root)
        polishSoftHuntCapMossCrestMaterials(on: root)
    }

    private static func addBETBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBETBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBETBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softHuntCapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBETStems(on root: SCNNode) {
        if root.childNode(withName: "htBETStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBETStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softHuntCapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBETLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBETLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBETLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softHuntCapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBETBees(on root: SCNNode) {
        if root.childNode(withName: "htBETBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBETBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softHuntCapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBETDew(on root: SCNNode) {
        if root.childNode(withName: "htBETDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBETDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softHuntCapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBETGrass(on root: SCNNode) {
        if root.childNode(withName: "htBETGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBETGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softHuntCapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBETButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBETButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBETButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softHuntCapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBETStone(on root: SCNNode) {
        if root.childNode(withName: "htBETStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBETStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softHuntCapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBETSoil(on root: SCNNode) {
        if root.childNode(withName: "htBETSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBETSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHuntCapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBETCloth(on root: SCNNode) {
        if root.childNode(withName: "htBETCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBETCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHuntCapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBETBase(on root: SCNNode) {
        if root.childNode(withName: "htBETBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBETBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHuntCapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBETShadow(on root: SCNNode) {
        if root.childNode(withName: "htBETShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBETShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHuntCapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHuntCapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
