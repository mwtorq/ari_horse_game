import SceneKit
import UIKit

/// Soft HT SoftAdmiralMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAdmiralMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRneBlooms(on: root)
        addRneStems(on: root)
        addRneLeaves(on: root)
        addRneBees(on: root)
        addRneDew(on: root)
        addRneGrass(on: root)
        addRneButterfly(on: root)
        addRneStone(on: root)
        addRneSoil(on: root)
        addRneCloth(on: root)
        addRneBase(on: root)
        addRneShadow(on: root)
        polishSoftAdmiralMossCrestMaterials(on: root)
    }

    private static func addRneBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRneBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRneBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softAdmiralMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRneStems(on root: SCNNode) {
        if root.childNode(withName: "htRneStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRneStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softAdmiralMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRneLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRneLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRneLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softAdmiralMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRneBees(on root: SCNNode) {
        if root.childNode(withName: "htRneBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRneBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softAdmiralMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRneDew(on root: SCNNode) {
        if root.childNode(withName: "htRneDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRneDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softAdmiralMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRneGrass(on root: SCNNode) {
        if root.childNode(withName: "htRneGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRneGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softAdmiralMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRneButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRneButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRneButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softAdmiralMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRneStone(on root: SCNNode) {
        if root.childNode(withName: "htRneStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRneStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softAdmiralMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRneSoil(on root: SCNNode) {
        if root.childNode(withName: "htRneSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRneSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAdmiralMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRneCloth(on root: SCNNode) {
        if root.childNode(withName: "htRneCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRneCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAdmiralMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRneBase(on root: SCNNode) {
        if root.childNode(withName: "htRneBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRneBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAdmiralMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRneShadow(on root: SCNNode) {
        if root.childNode(withName: "htRneShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRneShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAdmiralMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAdmiralMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
