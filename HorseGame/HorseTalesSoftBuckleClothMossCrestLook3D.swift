import SceneKit
import UIKit

/// Soft HT SoftBuckleClothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBuckleClothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKOVBlooms(on: root)
        addKOVStems(on: root)
        addKOVLeaves(on: root)
        addKOVBees(on: root)
        addKOVDew(on: root)
        addKOVGrass(on: root)
        addKOVButterfly(on: root)
        addKOVStone(on: root)
        addKOVSoil(on: root)
        addKOVCloth(on: root)
        addKOVBase(on: root)
        addKOVShadow(on: root)
        polishSoftBuckleClothMossCrestMaterials(on: root)
    }

    private static func addKOVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKOVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOVBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBuckleClothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKOVStems(on root: SCNNode) {
        if root.childNode(withName: "htKOVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOVStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBuckleClothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKOVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKOVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOVLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBuckleClothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKOVBees(on root: SCNNode) {
        if root.childNode(withName: "htKOVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOVBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBuckleClothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKOVDew(on root: SCNNode) {
        if root.childNode(withName: "htKOVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOVDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBuckleClothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKOVGrass(on root: SCNNode) {
        if root.childNode(withName: "htKOVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOVGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBuckleClothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKOVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKOVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOVButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBuckleClothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKOVStone(on root: SCNNode) {
        if root.childNode(withName: "htKOVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOVStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBuckleClothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKOVSoil(on root: SCNNode) {
        if root.childNode(withName: "htKOVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOVSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBuckleClothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKOVCloth(on root: SCNNode) {
        if root.childNode(withName: "htKOVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOVCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBuckleClothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKOVBase(on root: SCNNode) {
        if root.childNode(withName: "htKOVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOVBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBuckleClothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKOVShadow(on root: SCNNode) {
        if root.childNode(withName: "htKOVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOVShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBuckleClothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBuckleClothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
