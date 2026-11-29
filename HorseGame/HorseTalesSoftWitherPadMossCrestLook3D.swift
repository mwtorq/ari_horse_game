import SceneKit
import UIKit

/// Soft HT SoftWitherPadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWitherPadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBBFBlooms(on: root)
        addBBFStems(on: root)
        addBBFLeaves(on: root)
        addBBFBees(on: root)
        addBBFDew(on: root)
        addBBFGrass(on: root)
        addBBFButterfly(on: root)
        addBBFStone(on: root)
        addBBFSoil(on: root)
        addBBFCloth(on: root)
        addBBFBase(on: root)
        addBBFShadow(on: root)
        polishSoftWitherPadMossCrestMaterials(on: root)
    }

    private static func addBBFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBBFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBFBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softWitherPadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBFStems(on root: SCNNode) {
        if root.childNode(withName: "htBBFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBFStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softWitherPadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBBFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBBFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBFLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softWitherPadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBBFBees(on root: SCNNode) {
        if root.childNode(withName: "htBBFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBFBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softWitherPadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBFDew(on root: SCNNode) {
        if root.childNode(withName: "htBBFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBFDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softWitherPadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBBFGrass(on root: SCNNode) {
        if root.childNode(withName: "htBBFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBFGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softWitherPadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBBFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBBFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBFButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softWitherPadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBFStone(on root: SCNNode) {
        if root.childNode(withName: "htBBFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBFStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softWitherPadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBBFSoil(on root: SCNNode) {
        if root.childNode(withName: "htBBFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBFSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWitherPadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBFCloth(on root: SCNNode) {
        if root.childNode(withName: "htBBFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBFCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWitherPadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBFBase(on root: SCNNode) {
        if root.childNode(withName: "htBBFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBFBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWitherPadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBFShadow(on root: SCNNode) {
        if root.childNode(withName: "htBBFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBFShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWitherPadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWitherPadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
