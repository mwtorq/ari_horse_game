import SceneKit
import UIKit

/// Soft HT SoftNeckRugBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNeckRugBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFHBBlooms(on: root)
        addFHBStems(on: root)
        addFHBLeaves(on: root)
        addFHBBees(on: root)
        addFHBDew(on: root)
        addFHBGrass(on: root)
        addFHBButterfly(on: root)
        addFHBStone(on: root)
        addFHBSoil(on: root)
        addFHBCloth(on: root)
        addFHBBase(on: root)
        addFHBShadow(on: root)
        polishSoftNeckRugBarnMossCrestMaterials(on: root)
    }

    private static func addFHBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFHBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHBBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softNeckRugBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHBStems(on root: SCNNode) {
        if root.childNode(withName: "htFHBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHBStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softNeckRugBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFHBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFHBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHBLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softNeckRugBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFHBBees(on root: SCNNode) {
        if root.childNode(withName: "htFHBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHBBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softNeckRugBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHBDew(on root: SCNNode) {
        if root.childNode(withName: "htFHBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHBDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softNeckRugBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFHBGrass(on root: SCNNode) {
        if root.childNode(withName: "htFHBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHBGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softNeckRugBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFHBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFHBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHBButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softNeckRugBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHBStone(on root: SCNNode) {
        if root.childNode(withName: "htFHBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHBStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softNeckRugBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFHBSoil(on root: SCNNode) {
        if root.childNode(withName: "htFHBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHBSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNeckRugBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHBCloth(on root: SCNNode) {
        if root.childNode(withName: "htFHBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHBCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNeckRugBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHBBase(on root: SCNNode) {
        if root.childNode(withName: "htFHBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHBBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNeckRugBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHBShadow(on root: SCNNode) {
        if root.childNode(withName: "htFHBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHBShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNeckRugBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNeckRugBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
