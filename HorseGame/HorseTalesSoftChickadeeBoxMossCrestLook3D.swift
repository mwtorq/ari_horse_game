import SceneKit
import UIKit

/// Soft HT SoftChickadeeBoxMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChickadeeBoxMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBHBBlooms(on: root)
        addBHBStems(on: root)
        addBHBLeaves(on: root)
        addBHBBees(on: root)
        addBHBDew(on: root)
        addBHBGrass(on: root)
        addBHBButterfly(on: root)
        addBHBStone(on: root)
        addBHBSoil(on: root)
        addBHBCloth(on: root)
        addBHBBase(on: root)
        addBHBShadow(on: root)
        polishSoftChickadeeBoxMossCrestMaterials(on: root)
    }

    private static func addBHBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBHBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHBBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softChickadeeBoxMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHBStems(on root: SCNNode) {
        if root.childNode(withName: "htBHBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHBStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softChickadeeBoxMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBHBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBHBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHBLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softChickadeeBoxMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBHBBees(on root: SCNNode) {
        if root.childNode(withName: "htBHBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHBBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softChickadeeBoxMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHBDew(on root: SCNNode) {
        if root.childNode(withName: "htBHBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHBDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softChickadeeBoxMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBHBGrass(on root: SCNNode) {
        if root.childNode(withName: "htBHBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHBGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softChickadeeBoxMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBHBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBHBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHBButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softChickadeeBoxMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHBStone(on root: SCNNode) {
        if root.childNode(withName: "htBHBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHBStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softChickadeeBoxMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBHBSoil(on root: SCNNode) {
        if root.childNode(withName: "htBHBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHBSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChickadeeBoxMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHBCloth(on root: SCNNode) {
        if root.childNode(withName: "htBHBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHBCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChickadeeBoxMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHBBase(on root: SCNNode) {
        if root.childNode(withName: "htBHBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHBBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChickadeeBoxMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHBShadow(on root: SCNNode) {
        if root.childNode(withName: "htBHBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHBShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChickadeeBoxMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChickadeeBoxMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
