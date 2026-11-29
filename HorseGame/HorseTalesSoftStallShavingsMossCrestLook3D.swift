import SceneKit
import UIKit

/// Soft HT SoftStallShavingsMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStallShavingsMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBmkBlooms(on: root)
        addBmkStems(on: root)
        addBmkLeaves(on: root)
        addBmkBees(on: root)
        addBmkDew(on: root)
        addBmkGrass(on: root)
        addBmkButterfly(on: root)
        addBmkStone(on: root)
        addBmkSoil(on: root)
        addBmkCloth(on: root)
        addBmkBase(on: root)
        addBmkShadow(on: root)
        polishSoftStallShavingsMossCrestMaterials(on: root)
    }

    private static func addBmkBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBmkBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmkBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softStallShavingsMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBmkStems(on root: SCNNode) {
        if root.childNode(withName: "htBmkStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmkStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softStallShavingsMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBmkLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBmkLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmkLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softStallShavingsMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBmkBees(on root: SCNNode) {
        if root.childNode(withName: "htBmkBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmkBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softStallShavingsMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBmkDew(on root: SCNNode) {
        if root.childNode(withName: "htBmkDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmkDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softStallShavingsMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBmkGrass(on root: SCNNode) {
        if root.childNode(withName: "htBmkGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmkGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softStallShavingsMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBmkButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBmkButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmkButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softStallShavingsMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBmkStone(on root: SCNNode) {
        if root.childNode(withName: "htBmkStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmkStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softStallShavingsMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBmkSoil(on root: SCNNode) {
        if root.childNode(withName: "htBmkSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmkSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStallShavingsMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBmkCloth(on root: SCNNode) {
        if root.childNode(withName: "htBmkCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmkCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStallShavingsMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBmkBase(on root: SCNNode) {
        if root.childNode(withName: "htBmkBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmkBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStallShavingsMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBmkShadow(on root: SCNNode) {
        if root.childNode(withName: "htBmkShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmkShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStallShavingsMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStallShavingsMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
