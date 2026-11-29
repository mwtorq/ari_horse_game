import SceneKit
import UIKit

/// Soft HT SoftDressageWhipMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDressageWhipMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBWRBlooms(on: root)
        addBWRStems(on: root)
        addBWRLeaves(on: root)
        addBWRBees(on: root)
        addBWRDew(on: root)
        addBWRGrass(on: root)
        addBWRButterfly(on: root)
        addBWRStone(on: root)
        addBWRSoil(on: root)
        addBWRCloth(on: root)
        addBWRBase(on: root)
        addBWRShadow(on: root)
        polishSoftDressageWhipMossCrestMaterials(on: root)
    }

    private static func addBWRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBWRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWRBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softDressageWhipMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWRStems(on root: SCNNode) {
        if root.childNode(withName: "htBWRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWRStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softDressageWhipMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBWRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBWRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWRLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softDressageWhipMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBWRBees(on root: SCNNode) {
        if root.childNode(withName: "htBWRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWRBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softDressageWhipMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWRDew(on root: SCNNode) {
        if root.childNode(withName: "htBWRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWRDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softDressageWhipMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBWRGrass(on root: SCNNode) {
        if root.childNode(withName: "htBWRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWRGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softDressageWhipMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBWRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBWRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWRButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softDressageWhipMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWRStone(on root: SCNNode) {
        if root.childNode(withName: "htBWRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWRStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softDressageWhipMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBWRSoil(on root: SCNNode) {
        if root.childNode(withName: "htBWRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWRSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDressageWhipMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWRCloth(on root: SCNNode) {
        if root.childNode(withName: "htBWRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWRCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDressageWhipMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWRBase(on root: SCNNode) {
        if root.childNode(withName: "htBWRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWRBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDressageWhipMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWRShadow(on root: SCNNode) {
        if root.childNode(withName: "htBWRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWRShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDressageWhipMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDressageWhipMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
