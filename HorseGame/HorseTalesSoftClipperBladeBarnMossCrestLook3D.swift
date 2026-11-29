import SceneKit
import UIKit

/// Soft HT SoftClipperBladeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftClipperBladeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFSBBlooms(on: root)
        addFSBStems(on: root)
        addFSBLeaves(on: root)
        addFSBBees(on: root)
        addFSBDew(on: root)
        addFSBGrass(on: root)
        addFSBButterfly(on: root)
        addFSBStone(on: root)
        addFSBSoil(on: root)
        addFSBCloth(on: root)
        addFSBBase(on: root)
        addFSBShadow(on: root)
        polishSoftClipperBladeBarnMossCrestMaterials(on: root)
    }

    private static func addFSBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFSBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSBBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softClipperBladeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSBStems(on root: SCNNode) {
        if root.childNode(withName: "htFSBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSBStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softClipperBladeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFSBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFSBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSBLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softClipperBladeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFSBBees(on root: SCNNode) {
        if root.childNode(withName: "htFSBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSBBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softClipperBladeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSBDew(on root: SCNNode) {
        if root.childNode(withName: "htFSBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSBDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softClipperBladeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFSBGrass(on root: SCNNode) {
        if root.childNode(withName: "htFSBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSBGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softClipperBladeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFSBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFSBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSBButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softClipperBladeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSBStone(on root: SCNNode) {
        if root.childNode(withName: "htFSBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSBStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softClipperBladeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFSBSoil(on root: SCNNode) {
        if root.childNode(withName: "htFSBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSBSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softClipperBladeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSBCloth(on root: SCNNode) {
        if root.childNode(withName: "htFSBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSBCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softClipperBladeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSBBase(on root: SCNNode) {
        if root.childNode(withName: "htFSBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSBBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softClipperBladeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSBShadow(on root: SCNNode) {
        if root.childNode(withName: "htFSBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSBShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softClipperBladeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftClipperBladeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
