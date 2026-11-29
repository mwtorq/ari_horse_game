import SceneKit
import UIKit

/// Soft HT SoftDrenchGunMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDrenchGunMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCMUBlooms(on: root)
        addCMUStems(on: root)
        addCMULeaves(on: root)
        addCMUBees(on: root)
        addCMUDew(on: root)
        addCMUGrass(on: root)
        addCMUButterfly(on: root)
        addCMUStone(on: root)
        addCMUSoil(on: root)
        addCMUCloth(on: root)
        addCMUBase(on: root)
        addCMUShadow(on: root)
        polishSoftDrenchGunMossCrestMaterials(on: root)
    }

    private static func addCMUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCMUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMUBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softDrenchGunMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMUStems(on root: SCNNode) {
        if root.childNode(withName: "htCMUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMUStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softDrenchGunMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCMULeaves(on root: SCNNode) {
        if root.childNode(withName: "htCMULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMULeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softDrenchGunMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCMUBees(on root: SCNNode) {
        if root.childNode(withName: "htCMUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMUBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softDrenchGunMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMUDew(on root: SCNNode) {
        if root.childNode(withName: "htCMUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMUDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softDrenchGunMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCMUGrass(on root: SCNNode) {
        if root.childNode(withName: "htCMUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMUGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softDrenchGunMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCMUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCMUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMUButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softDrenchGunMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMUStone(on root: SCNNode) {
        if root.childNode(withName: "htCMUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMUStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softDrenchGunMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCMUSoil(on root: SCNNode) {
        if root.childNode(withName: "htCMUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMUSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDrenchGunMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMUCloth(on root: SCNNode) {
        if root.childNode(withName: "htCMUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMUCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDrenchGunMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMUBase(on root: SCNNode) {
        if root.childNode(withName: "htCMUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMUBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDrenchGunMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMUShadow(on root: SCNNode) {
        if root.childNode(withName: "htCMUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMUShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDrenchGunMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDrenchGunMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
