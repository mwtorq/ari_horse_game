import SceneKit
import UIKit

/// Soft HT SoftHearthBroomMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHearthBroomMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAyjBlooms(on: root)
        addAyjStems(on: root)
        addAyjLeaves(on: root)
        addAyjBees(on: root)
        addAyjDew(on: root)
        addAyjGrass(on: root)
        addAyjButterfly(on: root)
        addAyjStone(on: root)
        addAyjSoil(on: root)
        addAyjCloth(on: root)
        addAyjBase(on: root)
        addAyjShadow(on: root)
        polishSoftHearthBroomMossCrestMaterials(on: root)
    }

    private static func addAyjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAyjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAyjBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softHearthBroomMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAyjStems(on root: SCNNode) {
        if root.childNode(withName: "htAyjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAyjStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softHearthBroomMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAyjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAyjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAyjLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softHearthBroomMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAyjBees(on root: SCNNode) {
        if root.childNode(withName: "htAyjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAyjBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softHearthBroomMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAyjDew(on root: SCNNode) {
        if root.childNode(withName: "htAyjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAyjDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softHearthBroomMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAyjGrass(on root: SCNNode) {
        if root.childNode(withName: "htAyjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAyjGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softHearthBroomMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAyjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAyjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAyjButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softHearthBroomMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAyjStone(on root: SCNNode) {
        if root.childNode(withName: "htAyjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAyjStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softHearthBroomMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAyjSoil(on root: SCNNode) {
        if root.childNode(withName: "htAyjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAyjSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHearthBroomMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAyjCloth(on root: SCNNode) {
        if root.childNode(withName: "htAyjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAyjCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHearthBroomMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAyjBase(on root: SCNNode) {
        if root.childNode(withName: "htAyjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAyjBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHearthBroomMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAyjShadow(on root: SCNNode) {
        if root.childNode(withName: "htAyjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAyjShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHearthBroomMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHearthBroomMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
