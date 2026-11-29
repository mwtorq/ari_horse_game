import SceneKit
import UIKit

/// Soft HT SoftFirstAidShowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFirstAidShowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFUBBlooms(on: root)
        addFUBStems(on: root)
        addFUBLeaves(on: root)
        addFUBBees(on: root)
        addFUBDew(on: root)
        addFUBGrass(on: root)
        addFUBButterfly(on: root)
        addFUBStone(on: root)
        addFUBSoil(on: root)
        addFUBCloth(on: root)
        addFUBBase(on: root)
        addFUBShadow(on: root)
        polishSoftFirstAidShowMossCrestMaterials(on: root)
    }

    private static func addFUBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFUBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUBBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softFirstAidShowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUBStems(on root: SCNNode) {
        if root.childNode(withName: "htFUBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUBStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softFirstAidShowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFUBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFUBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUBLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softFirstAidShowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFUBBees(on root: SCNNode) {
        if root.childNode(withName: "htFUBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUBBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softFirstAidShowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUBDew(on root: SCNNode) {
        if root.childNode(withName: "htFUBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUBDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softFirstAidShowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFUBGrass(on root: SCNNode) {
        if root.childNode(withName: "htFUBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUBGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softFirstAidShowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFUBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFUBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUBButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softFirstAidShowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUBStone(on root: SCNNode) {
        if root.childNode(withName: "htFUBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUBStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softFirstAidShowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFUBSoil(on root: SCNNode) {
        if root.childNode(withName: "htFUBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUBSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFirstAidShowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUBCloth(on root: SCNNode) {
        if root.childNode(withName: "htFUBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUBCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFirstAidShowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUBBase(on root: SCNNode) {
        if root.childNode(withName: "htFUBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUBBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFirstAidShowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUBShadow(on root: SCNNode) {
        if root.childNode(withName: "htFUBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUBShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFirstAidShowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFirstAidShowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
