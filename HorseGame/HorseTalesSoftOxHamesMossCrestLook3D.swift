import SceneKit
import UIKit

/// Soft HT SoftOxHamesMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOxHamesMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBZIBlooms(on: root)
        addBZIStems(on: root)
        addBZILeaves(on: root)
        addBZIBees(on: root)
        addBZIDew(on: root)
        addBZIGrass(on: root)
        addBZIButterfly(on: root)
        addBZIStone(on: root)
        addBZISoil(on: root)
        addBZICloth(on: root)
        addBZIBase(on: root)
        addBZIShadow(on: root)
        polishSoftOxHamesMossCrestMaterials(on: root)
    }

    private static func addBZIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBZIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZIBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softOxHamesMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZIStems(on root: SCNNode) {
        if root.childNode(withName: "htBZIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZIStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softOxHamesMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBZILeaves(on root: SCNNode) {
        if root.childNode(withName: "htBZILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZILeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softOxHamesMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBZIBees(on root: SCNNode) {
        if root.childNode(withName: "htBZIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZIBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softOxHamesMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZIDew(on root: SCNNode) {
        if root.childNode(withName: "htBZIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZIDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softOxHamesMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBZIGrass(on root: SCNNode) {
        if root.childNode(withName: "htBZIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZIGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softOxHamesMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBZIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBZIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZIButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softOxHamesMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZIStone(on root: SCNNode) {
        if root.childNode(withName: "htBZIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZIStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softOxHamesMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBZISoil(on root: SCNNode) {
        if root.childNode(withName: "htBZISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZISoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softOxHamesMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZICloth(on root: SCNNode) {
        if root.childNode(withName: "htBZICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZICloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softOxHamesMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZIBase(on root: SCNNode) {
        if root.childNode(withName: "htBZIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZIBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softOxHamesMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZIShadow(on root: SCNNode) {
        if root.childNode(withName: "htBZIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZIShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softOxHamesMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOxHamesMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
