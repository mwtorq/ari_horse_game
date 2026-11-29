import SceneKit
import UIKit

/// Soft HT SoftEgretColonyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEgretColonyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBLFBlooms(on: root)
        addBLFStems(on: root)
        addBLFLeaves(on: root)
        addBLFBees(on: root)
        addBLFDew(on: root)
        addBLFGrass(on: root)
        addBLFButterfly(on: root)
        addBLFStone(on: root)
        addBLFSoil(on: root)
        addBLFCloth(on: root)
        addBLFBase(on: root)
        addBLFShadow(on: root)
        polishSoftEgretColonyMossCrestMaterials(on: root)
    }

    private static func addBLFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBLFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLFBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softEgretColonyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLFStems(on root: SCNNode) {
        if root.childNode(withName: "htBLFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLFStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softEgretColonyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBLFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBLFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLFLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softEgretColonyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBLFBees(on root: SCNNode) {
        if root.childNode(withName: "htBLFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLFBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softEgretColonyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLFDew(on root: SCNNode) {
        if root.childNode(withName: "htBLFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLFDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softEgretColonyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBLFGrass(on root: SCNNode) {
        if root.childNode(withName: "htBLFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLFGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softEgretColonyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBLFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBLFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLFButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softEgretColonyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLFStone(on root: SCNNode) {
        if root.childNode(withName: "htBLFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLFStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softEgretColonyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBLFSoil(on root: SCNNode) {
        if root.childNode(withName: "htBLFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLFSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEgretColonyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLFCloth(on root: SCNNode) {
        if root.childNode(withName: "htBLFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLFCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEgretColonyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLFBase(on root: SCNNode) {
        if root.childNode(withName: "htBLFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLFBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEgretColonyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLFShadow(on root: SCNNode) {
        if root.childNode(withName: "htBLFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLFShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEgretColonyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEgretColonyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
