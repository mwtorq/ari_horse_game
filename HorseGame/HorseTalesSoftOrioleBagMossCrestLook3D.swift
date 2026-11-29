import SceneKit
import UIKit

/// Soft HT SoftOrioleBagMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOrioleBagMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBJFBlooms(on: root)
        addBJFStems(on: root)
        addBJFLeaves(on: root)
        addBJFBees(on: root)
        addBJFDew(on: root)
        addBJFGrass(on: root)
        addBJFButterfly(on: root)
        addBJFStone(on: root)
        addBJFSoil(on: root)
        addBJFCloth(on: root)
        addBJFBase(on: root)
        addBJFShadow(on: root)
        polishSoftOrioleBagMossCrestMaterials(on: root)
    }

    private static func addBJFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBJFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJFBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softOrioleBagMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJFStems(on root: SCNNode) {
        if root.childNode(withName: "htBJFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJFStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softOrioleBagMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBJFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBJFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJFLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softOrioleBagMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBJFBees(on root: SCNNode) {
        if root.childNode(withName: "htBJFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJFBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softOrioleBagMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJFDew(on root: SCNNode) {
        if root.childNode(withName: "htBJFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJFDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softOrioleBagMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBJFGrass(on root: SCNNode) {
        if root.childNode(withName: "htBJFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJFGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softOrioleBagMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBJFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBJFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJFButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softOrioleBagMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJFStone(on root: SCNNode) {
        if root.childNode(withName: "htBJFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJFStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softOrioleBagMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBJFSoil(on root: SCNNode) {
        if root.childNode(withName: "htBJFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJFSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOrioleBagMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJFCloth(on root: SCNNode) {
        if root.childNode(withName: "htBJFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJFCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOrioleBagMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJFBase(on root: SCNNode) {
        if root.childNode(withName: "htBJFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJFBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOrioleBagMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJFShadow(on root: SCNNode) {
        if root.childNode(withName: "htBJFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJFShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOrioleBagMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOrioleBagMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
