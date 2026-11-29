import SceneKit
import UIKit

/// Soft HT SoftDressageGirthMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDressageGirthMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFJPBlooms(on: root)
        addFJPStems(on: root)
        addFJPLeaves(on: root)
        addFJPBees(on: root)
        addFJPDew(on: root)
        addFJPGrass(on: root)
        addFJPButterfly(on: root)
        addFJPStone(on: root)
        addFJPSoil(on: root)
        addFJPCloth(on: root)
        addFJPBase(on: root)
        addFJPShadow(on: root)
        polishSoftDressageGirthMossCrestMaterials(on: root)
    }

    private static func addFJPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFJPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJPBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softDressageGirthMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJPStems(on root: SCNNode) {
        if root.childNode(withName: "htFJPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJPStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softDressageGirthMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFJPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFJPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJPLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softDressageGirthMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFJPBees(on root: SCNNode) {
        if root.childNode(withName: "htFJPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJPBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softDressageGirthMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJPDew(on root: SCNNode) {
        if root.childNode(withName: "htFJPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJPDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softDressageGirthMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFJPGrass(on root: SCNNode) {
        if root.childNode(withName: "htFJPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJPGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softDressageGirthMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFJPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFJPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJPButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softDressageGirthMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJPStone(on root: SCNNode) {
        if root.childNode(withName: "htFJPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJPStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softDressageGirthMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFJPSoil(on root: SCNNode) {
        if root.childNode(withName: "htFJPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJPSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDressageGirthMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJPCloth(on root: SCNNode) {
        if root.childNode(withName: "htFJPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJPCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDressageGirthMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJPBase(on root: SCNNode) {
        if root.childNode(withName: "htFJPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJPBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDressageGirthMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJPShadow(on root: SCNNode) {
        if root.childNode(withName: "htFJPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJPShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDressageGirthMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDressageGirthMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
