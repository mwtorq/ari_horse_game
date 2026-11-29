import SceneKit
import UIKit

/// Soft HT SoftCormorantNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCormorantNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBLPBlooms(on: root)
        addBLPStems(on: root)
        addBLPLeaves(on: root)
        addBLPBees(on: root)
        addBLPDew(on: root)
        addBLPGrass(on: root)
        addBLPButterfly(on: root)
        addBLPStone(on: root)
        addBLPSoil(on: root)
        addBLPCloth(on: root)
        addBLPBase(on: root)
        addBLPShadow(on: root)
        polishSoftCormorantNestMossCrestMaterials(on: root)
    }

    private static func addBLPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBLPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLPBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCormorantNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLPStems(on root: SCNNode) {
        if root.childNode(withName: "htBLPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLPStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCormorantNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBLPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBLPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLPLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCormorantNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBLPBees(on root: SCNNode) {
        if root.childNode(withName: "htBLPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLPBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCormorantNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLPDew(on root: SCNNode) {
        if root.childNode(withName: "htBLPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLPDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCormorantNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBLPGrass(on root: SCNNode) {
        if root.childNode(withName: "htBLPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLPGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCormorantNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBLPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBLPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLPButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCormorantNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLPStone(on root: SCNNode) {
        if root.childNode(withName: "htBLPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLPStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCormorantNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBLPSoil(on root: SCNNode) {
        if root.childNode(withName: "htBLPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLPSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCormorantNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLPCloth(on root: SCNNode) {
        if root.childNode(withName: "htBLPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLPCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCormorantNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLPBase(on root: SCNNode) {
        if root.childNode(withName: "htBLPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLPBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCormorantNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLPShadow(on root: SCNNode) {
        if root.childNode(withName: "htBLPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLPShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCormorantNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCormorantNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
