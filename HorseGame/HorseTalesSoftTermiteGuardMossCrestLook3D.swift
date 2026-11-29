import SceneKit
import UIKit

/// Soft HT SoftTermiteGuardMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTermiteGuardMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBGPBlooms(on: root)
        addBGPStems(on: root)
        addBGPLeaves(on: root)
        addBGPBees(on: root)
        addBGPDew(on: root)
        addBGPGrass(on: root)
        addBGPButterfly(on: root)
        addBGPStone(on: root)
        addBGPSoil(on: root)
        addBGPCloth(on: root)
        addBGPBase(on: root)
        addBGPShadow(on: root)
        polishSoftTermiteGuardMossCrestMaterials(on: root)
    }

    private static func addBGPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBGPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGPBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softTermiteGuardMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGPStems(on root: SCNNode) {
        if root.childNode(withName: "htBGPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGPStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softTermiteGuardMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBGPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBGPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGPLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softTermiteGuardMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBGPBees(on root: SCNNode) {
        if root.childNode(withName: "htBGPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGPBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softTermiteGuardMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGPDew(on root: SCNNode) {
        if root.childNode(withName: "htBGPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGPDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softTermiteGuardMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBGPGrass(on root: SCNNode) {
        if root.childNode(withName: "htBGPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGPGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softTermiteGuardMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBGPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBGPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGPButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softTermiteGuardMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGPStone(on root: SCNNode) {
        if root.childNode(withName: "htBGPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGPStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softTermiteGuardMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBGPSoil(on root: SCNNode) {
        if root.childNode(withName: "htBGPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGPSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTermiteGuardMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGPCloth(on root: SCNNode) {
        if root.childNode(withName: "htBGPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGPCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTermiteGuardMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGPBase(on root: SCNNode) {
        if root.childNode(withName: "htBGPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGPBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTermiteGuardMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGPShadow(on root: SCNNode) {
        if root.childNode(withName: "htBGPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGPShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTermiteGuardMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTermiteGuardMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
