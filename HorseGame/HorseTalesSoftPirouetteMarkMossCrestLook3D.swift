import SceneKit
import UIKit

/// Soft HT SoftPirouetteMarkMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPirouetteMarkMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFPBBlooms(on: root)
        addFPBStems(on: root)
        addFPBLeaves(on: root)
        addFPBBees(on: root)
        addFPBDew(on: root)
        addFPBGrass(on: root)
        addFPBButterfly(on: root)
        addFPBStone(on: root)
        addFPBSoil(on: root)
        addFPBCloth(on: root)
        addFPBBase(on: root)
        addFPBShadow(on: root)
        polishSoftPirouetteMarkMossCrestMaterials(on: root)
    }

    private static func addFPBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFPBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPBBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softPirouetteMarkMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPBStems(on root: SCNNode) {
        if root.childNode(withName: "htFPBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPBStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softPirouetteMarkMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFPBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFPBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPBLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softPirouetteMarkMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFPBBees(on root: SCNNode) {
        if root.childNode(withName: "htFPBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPBBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softPirouetteMarkMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPBDew(on root: SCNNode) {
        if root.childNode(withName: "htFPBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPBDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softPirouetteMarkMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFPBGrass(on root: SCNNode) {
        if root.childNode(withName: "htFPBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPBGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softPirouetteMarkMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFPBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFPBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPBButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softPirouetteMarkMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPBStone(on root: SCNNode) {
        if root.childNode(withName: "htFPBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPBStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softPirouetteMarkMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFPBSoil(on root: SCNNode) {
        if root.childNode(withName: "htFPBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPBSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPirouetteMarkMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPBCloth(on root: SCNNode) {
        if root.childNode(withName: "htFPBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPBCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPirouetteMarkMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPBBase(on root: SCNNode) {
        if root.childNode(withName: "htFPBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPBBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPirouetteMarkMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPBShadow(on root: SCNNode) {
        if root.childNode(withName: "htFPBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPBShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPirouetteMarkMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPirouetteMarkMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
