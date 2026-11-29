import SceneKit
import UIKit

/// Soft HT SoftOpenTugMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOpenTugMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBYFBlooms(on: root)
        addBYFStems(on: root)
        addBYFLeaves(on: root)
        addBYFBees(on: root)
        addBYFDew(on: root)
        addBYFGrass(on: root)
        addBYFButterfly(on: root)
        addBYFStone(on: root)
        addBYFSoil(on: root)
        addBYFCloth(on: root)
        addBYFBase(on: root)
        addBYFShadow(on: root)
        polishSoftOpenTugMossCrestMaterials(on: root)
    }

    private static func addBYFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBYFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYFBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softOpenTugMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYFStems(on root: SCNNode) {
        if root.childNode(withName: "htBYFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYFStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softOpenTugMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBYFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBYFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYFLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softOpenTugMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBYFBees(on root: SCNNode) {
        if root.childNode(withName: "htBYFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYFBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softOpenTugMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYFDew(on root: SCNNode) {
        if root.childNode(withName: "htBYFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYFDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softOpenTugMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBYFGrass(on root: SCNNode) {
        if root.childNode(withName: "htBYFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYFGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softOpenTugMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBYFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBYFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYFButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softOpenTugMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYFStone(on root: SCNNode) {
        if root.childNode(withName: "htBYFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYFStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softOpenTugMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBYFSoil(on root: SCNNode) {
        if root.childNode(withName: "htBYFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYFSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOpenTugMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYFCloth(on root: SCNNode) {
        if root.childNode(withName: "htBYFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYFCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOpenTugMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYFBase(on root: SCNNode) {
        if root.childNode(withName: "htBYFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYFBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOpenTugMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYFShadow(on root: SCNNode) {
        if root.childNode(withName: "htBYFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYFShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOpenTugMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOpenTugMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
