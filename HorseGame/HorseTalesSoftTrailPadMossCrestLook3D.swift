import SceneKit
import UIKit

/// Soft HT SoftTrailPadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrailPadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBUBBlooms(on: root)
        addBUBStems(on: root)
        addBUBLeaves(on: root)
        addBUBBees(on: root)
        addBUBDew(on: root)
        addBUBGrass(on: root)
        addBUBButterfly(on: root)
        addBUBStone(on: root)
        addBUBSoil(on: root)
        addBUBCloth(on: root)
        addBUBBase(on: root)
        addBUBShadow(on: root)
        polishSoftTrailPadMossCrestMaterials(on: root)
    }

    private static func addBUBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBUBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUBBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrailPadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBUBStems(on root: SCNNode) {
        if root.childNode(withName: "htBUBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUBStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrailPadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBUBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBUBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUBLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrailPadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBUBBees(on root: SCNNode) {
        if root.childNode(withName: "htBUBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUBBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrailPadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBUBDew(on root: SCNNode) {
        if root.childNode(withName: "htBUBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUBDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrailPadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBUBGrass(on root: SCNNode) {
        if root.childNode(withName: "htBUBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUBGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrailPadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBUBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBUBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUBButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrailPadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBUBStone(on root: SCNNode) {
        if root.childNode(withName: "htBUBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUBStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrailPadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBUBSoil(on root: SCNNode) {
        if root.childNode(withName: "htBUBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUBSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTrailPadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBUBCloth(on root: SCNNode) {
        if root.childNode(withName: "htBUBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUBCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTrailPadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBUBBase(on root: SCNNode) {
        if root.childNode(withName: "htBUBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUBBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTrailPadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBUBShadow(on root: SCNNode) {
        if root.childNode(withName: "htBUBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUBShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTrailPadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrailPadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
