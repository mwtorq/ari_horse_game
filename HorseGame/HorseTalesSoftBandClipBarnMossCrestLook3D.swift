import SceneKit
import UIKit

/// Soft HT SoftBandClipBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBandClipBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKNBBlooms(on: root)
        addKNBStems(on: root)
        addKNBLeaves(on: root)
        addKNBBees(on: root)
        addKNBDew(on: root)
        addKNBGrass(on: root)
        addKNBButterfly(on: root)
        addKNBStone(on: root)
        addKNBSoil(on: root)
        addKNBCloth(on: root)
        addKNBBase(on: root)
        addKNBShadow(on: root)
        polishSoftBandClipBarnMossCrestMaterials(on: root)
    }

    private static func addKNBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKNBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNBBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softBandClipBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNBStems(on root: SCNNode) {
        if root.childNode(withName: "htKNBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNBStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softBandClipBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKNBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKNBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNBLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softBandClipBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKNBBees(on root: SCNNode) {
        if root.childNode(withName: "htKNBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNBBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softBandClipBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNBDew(on root: SCNNode) {
        if root.childNode(withName: "htKNBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNBDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softBandClipBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKNBGrass(on root: SCNNode) {
        if root.childNode(withName: "htKNBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNBGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softBandClipBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKNBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKNBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNBButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softBandClipBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNBStone(on root: SCNNode) {
        if root.childNode(withName: "htKNBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNBStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softBandClipBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKNBSoil(on root: SCNNode) {
        if root.childNode(withName: "htKNBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNBSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBandClipBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNBCloth(on root: SCNNode) {
        if root.childNode(withName: "htKNBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNBCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBandClipBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNBBase(on root: SCNNode) {
        if root.childNode(withName: "htKNBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNBBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBandClipBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNBShadow(on root: SCNNode) {
        if root.childNode(withName: "htKNBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNBShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBandClipBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBandClipBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
