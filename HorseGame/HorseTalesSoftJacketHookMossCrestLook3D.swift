import SceneKit
import UIKit

/// Soft HT SoftJacketHookMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJacketHookMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBELBlooms(on: root)
        addBELStems(on: root)
        addBELLeaves(on: root)
        addBELBees(on: root)
        addBELDew(on: root)
        addBELGrass(on: root)
        addBELButterfly(on: root)
        addBELStone(on: root)
        addBELSoil(on: root)
        addBELCloth(on: root)
        addBELBase(on: root)
        addBELShadow(on: root)
        polishSoftJacketHookMossCrestMaterials(on: root)
    }

    private static func addBELBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBELBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBELBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softJacketHookMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBELStems(on root: SCNNode) {
        if root.childNode(withName: "htBELStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBELStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softJacketHookMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBELLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBELLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBELLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softJacketHookMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBELBees(on root: SCNNode) {
        if root.childNode(withName: "htBELBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBELBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softJacketHookMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBELDew(on root: SCNNode) {
        if root.childNode(withName: "htBELDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBELDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softJacketHookMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBELGrass(on root: SCNNode) {
        if root.childNode(withName: "htBELGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBELGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softJacketHookMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBELButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBELButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBELButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softJacketHookMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBELStone(on root: SCNNode) {
        if root.childNode(withName: "htBELStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBELStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softJacketHookMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBELSoil(on root: SCNNode) {
        if root.childNode(withName: "htBELSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBELSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJacketHookMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBELCloth(on root: SCNNode) {
        if root.childNode(withName: "htBELCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBELCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJacketHookMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBELBase(on root: SCNNode) {
        if root.childNode(withName: "htBELBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBELBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJacketHookMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBELShadow(on root: SCNNode) {
        if root.childNode(withName: "htBELShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBELShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJacketHookMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJacketHookMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
