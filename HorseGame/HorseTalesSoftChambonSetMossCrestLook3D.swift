import SceneKit
import UIKit

/// Soft HT SoftChambonSetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChambonSetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBVLBlooms(on: root)
        addBVLStems(on: root)
        addBVLLeaves(on: root)
        addBVLBees(on: root)
        addBVLDew(on: root)
        addBVLGrass(on: root)
        addBVLButterfly(on: root)
        addBVLStone(on: root)
        addBVLSoil(on: root)
        addBVLCloth(on: root)
        addBVLBase(on: root)
        addBVLShadow(on: root)
        polishSoftChambonSetMossCrestMaterials(on: root)
    }

    private static func addBVLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBVLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVLBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softChambonSetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVLStems(on root: SCNNode) {
        if root.childNode(withName: "htBVLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVLStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softChambonSetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBVLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBVLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVLLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softChambonSetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBVLBees(on root: SCNNode) {
        if root.childNode(withName: "htBVLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVLBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softChambonSetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVLDew(on root: SCNNode) {
        if root.childNode(withName: "htBVLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVLDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softChambonSetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBVLGrass(on root: SCNNode) {
        if root.childNode(withName: "htBVLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVLGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softChambonSetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBVLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBVLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVLButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softChambonSetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVLStone(on root: SCNNode) {
        if root.childNode(withName: "htBVLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVLStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softChambonSetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBVLSoil(on root: SCNNode) {
        if root.childNode(withName: "htBVLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVLSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChambonSetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVLCloth(on root: SCNNode) {
        if root.childNode(withName: "htBVLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVLCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChambonSetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVLBase(on root: SCNNode) {
        if root.childNode(withName: "htBVLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVLBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChambonSetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVLShadow(on root: SCNNode) {
        if root.childNode(withName: "htBVLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVLShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChambonSetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChambonSetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
