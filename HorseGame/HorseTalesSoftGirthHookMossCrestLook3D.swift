import SceneKit
import UIKit

/// Soft HT SoftGirthHookMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGirthHookMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKmkBlooms(on: root)
        addKmkStems(on: root)
        addKmkLeaves(on: root)
        addKmkBees(on: root)
        addKmkDew(on: root)
        addKmkGrass(on: root)
        addKmkButterfly(on: root)
        addKmkStone(on: root)
        addKmkSoil(on: root)
        addKmkCloth(on: root)
        addKmkBase(on: root)
        addKmkShadow(on: root)
        polishSoftGirthHookMossCrestMaterials(on: root)
    }

    private static func addKmkBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKmkBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmkBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softGirthHookMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKmkStems(on root: SCNNode) {
        if root.childNode(withName: "htKmkStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmkStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softGirthHookMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKmkLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKmkLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmkLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softGirthHookMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKmkBees(on root: SCNNode) {
        if root.childNode(withName: "htKmkBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmkBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softGirthHookMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKmkDew(on root: SCNNode) {
        if root.childNode(withName: "htKmkDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmkDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softGirthHookMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKmkGrass(on root: SCNNode) {
        if root.childNode(withName: "htKmkGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmkGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softGirthHookMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKmkButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKmkButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmkButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softGirthHookMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKmkStone(on root: SCNNode) {
        if root.childNode(withName: "htKmkStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmkStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softGirthHookMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKmkSoil(on root: SCNNode) {
        if root.childNode(withName: "htKmkSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmkSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGirthHookMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKmkCloth(on root: SCNNode) {
        if root.childNode(withName: "htKmkCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmkCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGirthHookMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKmkBase(on root: SCNNode) {
        if root.childNode(withName: "htKmkBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmkBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGirthHookMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKmkShadow(on root: SCNNode) {
        if root.childNode(withName: "htKmkShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmkShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGirthHookMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGirthHookMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
