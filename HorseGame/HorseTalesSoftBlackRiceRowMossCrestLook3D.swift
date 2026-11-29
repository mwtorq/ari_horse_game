import SceneKit
import UIKit

/// Soft HT SoftBlackRiceRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlackRiceRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAFBBlooms(on: root)
        addAFBStems(on: root)
        addAFBLeaves(on: root)
        addAFBBees(on: root)
        addAFBDew(on: root)
        addAFBGrass(on: root)
        addAFBButterfly(on: root)
        addAFBStone(on: root)
        addAFBSoil(on: root)
        addAFBCloth(on: root)
        addAFBBase(on: root)
        addAFBShadow(on: root)
        polishSoftBlackRiceRowMossCrestMaterials(on: root)
    }

    private static func addAFBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAFBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFBBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlackRiceRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFBStems(on root: SCNNode) {
        if root.childNode(withName: "htAFBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFBStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlackRiceRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAFBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAFBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFBLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlackRiceRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAFBBees(on root: SCNNode) {
        if root.childNode(withName: "htAFBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFBBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlackRiceRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFBDew(on root: SCNNode) {
        if root.childNode(withName: "htAFBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFBDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlackRiceRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAFBGrass(on root: SCNNode) {
        if root.childNode(withName: "htAFBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFBGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlackRiceRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAFBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAFBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFBButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlackRiceRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFBStone(on root: SCNNode) {
        if root.childNode(withName: "htAFBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFBStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlackRiceRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAFBSoil(on root: SCNNode) {
        if root.childNode(withName: "htAFBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFBSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBlackRiceRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFBCloth(on root: SCNNode) {
        if root.childNode(withName: "htAFBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFBCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBlackRiceRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFBBase(on root: SCNNode) {
        if root.childNode(withName: "htAFBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFBBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBlackRiceRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFBShadow(on root: SCNNode) {
        if root.childNode(withName: "htAFBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFBShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBlackRiceRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlackRiceRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
