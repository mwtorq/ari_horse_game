import SceneKit
import UIKit

/// Soft HT SoftCordLockMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCordLockMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCPGBlooms(on: root)
        addCPGStems(on: root)
        addCPGLeaves(on: root)
        addCPGBees(on: root)
        addCPGDew(on: root)
        addCPGGrass(on: root)
        addCPGButterfly(on: root)
        addCPGStone(on: root)
        addCPGSoil(on: root)
        addCPGCloth(on: root)
        addCPGBase(on: root)
        addCPGShadow(on: root)
        polishSoftCordLockMossCrestMaterials(on: root)
    }

    private static func addCPGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCPGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPGBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCordLockMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPGStems(on root: SCNNode) {
        if root.childNode(withName: "htCPGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPGStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCordLockMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCPGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCPGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPGLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCordLockMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCPGBees(on root: SCNNode) {
        if root.childNode(withName: "htCPGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPGBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCordLockMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPGDew(on root: SCNNode) {
        if root.childNode(withName: "htCPGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPGDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCordLockMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCPGGrass(on root: SCNNode) {
        if root.childNode(withName: "htCPGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPGGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCordLockMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCPGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCPGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPGButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCordLockMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPGStone(on root: SCNNode) {
        if root.childNode(withName: "htCPGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPGStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCordLockMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCPGSoil(on root: SCNNode) {
        if root.childNode(withName: "htCPGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPGSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCordLockMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPGCloth(on root: SCNNode) {
        if root.childNode(withName: "htCPGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPGCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCordLockMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPGBase(on root: SCNNode) {
        if root.childNode(withName: "htCPGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPGBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCordLockMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPGShadow(on root: SCNNode) {
        if root.childNode(withName: "htCPGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPGShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCordLockMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCordLockMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
