import SceneKit
import UIKit

/// Soft HT SoftStarlingNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStarlingNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBJBBlooms(on: root)
        addBJBStems(on: root)
        addBJBLeaves(on: root)
        addBJBBees(on: root)
        addBJBDew(on: root)
        addBJBGrass(on: root)
        addBJBButterfly(on: root)
        addBJBStone(on: root)
        addBJBSoil(on: root)
        addBJBCloth(on: root)
        addBJBBase(on: root)
        addBJBShadow(on: root)
        polishSoftStarlingNestMossCrestMaterials(on: root)
    }

    private static func addBJBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBJBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJBBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softStarlingNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJBStems(on root: SCNNode) {
        if root.childNode(withName: "htBJBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJBStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softStarlingNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBJBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBJBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJBLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softStarlingNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBJBBees(on root: SCNNode) {
        if root.childNode(withName: "htBJBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJBBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softStarlingNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJBDew(on root: SCNNode) {
        if root.childNode(withName: "htBJBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJBDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softStarlingNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBJBGrass(on root: SCNNode) {
        if root.childNode(withName: "htBJBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJBGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softStarlingNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBJBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBJBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJBButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softStarlingNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJBStone(on root: SCNNode) {
        if root.childNode(withName: "htBJBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJBStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softStarlingNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBJBSoil(on root: SCNNode) {
        if root.childNode(withName: "htBJBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJBSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStarlingNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJBCloth(on root: SCNNode) {
        if root.childNode(withName: "htBJBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJBCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStarlingNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJBBase(on root: SCNNode) {
        if root.childNode(withName: "htBJBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJBBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStarlingNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJBShadow(on root: SCNNode) {
        if root.childNode(withName: "htBJBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJBShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStarlingNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStarlingNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
