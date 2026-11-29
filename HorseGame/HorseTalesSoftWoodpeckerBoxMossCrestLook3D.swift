import SceneKit
import UIKit

/// Soft HT SoftWoodpeckerBoxMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWoodpeckerBoxMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBHIBlooms(on: root)
        addBHIStems(on: root)
        addBHILeaves(on: root)
        addBHIBees(on: root)
        addBHIDew(on: root)
        addBHIGrass(on: root)
        addBHIButterfly(on: root)
        addBHIStone(on: root)
        addBHISoil(on: root)
        addBHICloth(on: root)
        addBHIBase(on: root)
        addBHIShadow(on: root)
        polishSoftWoodpeckerBoxMossCrestMaterials(on: root)
    }

    private static func addBHIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBHIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHIBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softWoodpeckerBoxMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHIStems(on root: SCNNode) {
        if root.childNode(withName: "htBHIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHIStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softWoodpeckerBoxMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBHILeaves(on root: SCNNode) {
        if root.childNode(withName: "htBHILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHILeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softWoodpeckerBoxMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBHIBees(on root: SCNNode) {
        if root.childNode(withName: "htBHIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHIBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softWoodpeckerBoxMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHIDew(on root: SCNNode) {
        if root.childNode(withName: "htBHIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHIDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softWoodpeckerBoxMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBHIGrass(on root: SCNNode) {
        if root.childNode(withName: "htBHIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHIGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softWoodpeckerBoxMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBHIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBHIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHIButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softWoodpeckerBoxMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHIStone(on root: SCNNode) {
        if root.childNode(withName: "htBHIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHIStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softWoodpeckerBoxMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBHISoil(on root: SCNNode) {
        if root.childNode(withName: "htBHISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHISoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWoodpeckerBoxMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHICloth(on root: SCNNode) {
        if root.childNode(withName: "htBHICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHICloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWoodpeckerBoxMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHIBase(on root: SCNNode) {
        if root.childNode(withName: "htBHIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHIBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWoodpeckerBoxMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHIShadow(on root: SCNNode) {
        if root.childNode(withName: "htBHIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHIShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWoodpeckerBoxMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWoodpeckerBoxMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
