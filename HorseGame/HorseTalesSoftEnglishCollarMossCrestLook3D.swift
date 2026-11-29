import SceneKit
import UIKit

/// Soft HT SoftEnglishCollarMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEnglishCollarMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBYIBlooms(on: root)
        addBYIStems(on: root)
        addBYILeaves(on: root)
        addBYIBees(on: root)
        addBYIDew(on: root)
        addBYIGrass(on: root)
        addBYIButterfly(on: root)
        addBYIStone(on: root)
        addBYISoil(on: root)
        addBYICloth(on: root)
        addBYIBase(on: root)
        addBYIShadow(on: root)
        polishSoftEnglishCollarMossCrestMaterials(on: root)
    }

    private static func addBYIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBYIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYIBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softEnglishCollarMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYIStems(on root: SCNNode) {
        if root.childNode(withName: "htBYIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYIStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softEnglishCollarMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBYILeaves(on root: SCNNode) {
        if root.childNode(withName: "htBYILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYILeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softEnglishCollarMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBYIBees(on root: SCNNode) {
        if root.childNode(withName: "htBYIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYIBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softEnglishCollarMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYIDew(on root: SCNNode) {
        if root.childNode(withName: "htBYIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYIDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softEnglishCollarMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBYIGrass(on root: SCNNode) {
        if root.childNode(withName: "htBYIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYIGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softEnglishCollarMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBYIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBYIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYIButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softEnglishCollarMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYIStone(on root: SCNNode) {
        if root.childNode(withName: "htBYIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYIStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softEnglishCollarMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBYISoil(on root: SCNNode) {
        if root.childNode(withName: "htBYISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYISoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEnglishCollarMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYICloth(on root: SCNNode) {
        if root.childNode(withName: "htBYICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYICloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEnglishCollarMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYIBase(on root: SCNNode) {
        if root.childNode(withName: "htBYIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYIBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEnglishCollarMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYIShadow(on root: SCNNode) {
        if root.childNode(withName: "htBYIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYIShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEnglishCollarMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEnglishCollarMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
