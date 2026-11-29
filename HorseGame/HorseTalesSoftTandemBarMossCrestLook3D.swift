import SceneKit
import UIKit

/// Soft HT SoftTandemBarMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTandemBarMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBXFBlooms(on: root)
        addBXFStems(on: root)
        addBXFLeaves(on: root)
        addBXFBees(on: root)
        addBXFDew(on: root)
        addBXFGrass(on: root)
        addBXFButterfly(on: root)
        addBXFStone(on: root)
        addBXFSoil(on: root)
        addBXFCloth(on: root)
        addBXFBase(on: root)
        addBXFShadow(on: root)
        polishSoftTandemBarMossCrestMaterials(on: root)
    }

    private static func addBXFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBXFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXFBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softTandemBarMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXFStems(on root: SCNNode) {
        if root.childNode(withName: "htBXFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXFStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softTandemBarMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBXFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBXFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXFLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softTandemBarMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBXFBees(on root: SCNNode) {
        if root.childNode(withName: "htBXFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXFBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softTandemBarMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXFDew(on root: SCNNode) {
        if root.childNode(withName: "htBXFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXFDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softTandemBarMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBXFGrass(on root: SCNNode) {
        if root.childNode(withName: "htBXFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXFGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softTandemBarMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBXFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBXFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXFButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softTandemBarMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXFStone(on root: SCNNode) {
        if root.childNode(withName: "htBXFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXFStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softTandemBarMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBXFSoil(on root: SCNNode) {
        if root.childNode(withName: "htBXFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXFSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTandemBarMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXFCloth(on root: SCNNode) {
        if root.childNode(withName: "htBXFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXFCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTandemBarMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXFBase(on root: SCNNode) {
        if root.childNode(withName: "htBXFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXFBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTandemBarMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXFShadow(on root: SCNNode) {
        if root.childNode(withName: "htBXFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXFShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTandemBarMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTandemBarMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
