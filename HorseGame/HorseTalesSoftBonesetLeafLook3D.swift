import SceneKit
import UIKit

/// Soft HT SoftBonesetLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBonesetLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addBnlBlooms(on: root)
        addBnlStems(on: root)
        addBnlLeaves(on: root)
        addBnlBees(on: root)
        addBnlDew(on: root)
        addBnlGrass(on: root)
        addBnlButterfly(on: root)
        addBnlStone(on: root)
        addBnlSoil(on: root)
        addBnlCloth(on: root)
        addBnlBase(on: root)
        addBnlShadow(on: root)
        polishSoftBonesetLeafMaterials(on: root)
    }

    private static func addBnlBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBnlBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBnlBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBonesetLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.48 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBnlStems(on root: SCNNode) {
        if root.childNode(withName: "htBnlStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBnlStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBonesetLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.48 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBnlLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBnlLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBnlLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBonesetLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.43)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBnlBees(on root: SCNNode) {
        if root.childNode(withName: "htBnlBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBnlBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBonesetLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.58)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBnlDew(on root: SCNNode) {
        if root.childNode(withName: "htBnlDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBnlDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBonesetLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.53)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBnlGrass(on root: SCNNode) {
        if root.childNode(withName: "htBnlGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBnlGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBonesetLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.38)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBnlButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBnlButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBnlButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBonesetLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.63)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBnlStone(on root: SCNNode) {
        if root.childNode(withName: "htBnlStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBnlStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBonesetLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.63)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBnlSoil(on root: SCNNode) {
        if root.childNode(withName: "htBnlSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBnlSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBonesetLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.53)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBnlCloth(on root: SCNNode) {
        if root.childNode(withName: "htBnlCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBnlCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBonesetLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.53)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBnlBase(on root: SCNNode) {
        if root.childNode(withName: "htBnlBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBnlBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBonesetLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.53)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBnlShadow(on root: SCNNode) {
        if root.childNode(withName: "htBnlShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBnlShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBonesetLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.53)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBonesetLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
