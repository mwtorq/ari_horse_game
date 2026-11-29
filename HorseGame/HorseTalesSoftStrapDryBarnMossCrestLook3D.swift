import SceneKit
import UIKit

/// Soft HT SoftStrapDryBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStrapDryBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKOBBlooms(on: root)
        addKOBStems(on: root)
        addKOBLeaves(on: root)
        addKOBBees(on: root)
        addKOBDew(on: root)
        addKOBGrass(on: root)
        addKOBButterfly(on: root)
        addKOBStone(on: root)
        addKOBSoil(on: root)
        addKOBCloth(on: root)
        addKOBBase(on: root)
        addKOBShadow(on: root)
        polishSoftStrapDryBarnMossCrestMaterials(on: root)
    }

    private static func addKOBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKOBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOBBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStrapDryBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKOBStems(on root: SCNNode) {
        if root.childNode(withName: "htKOBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOBStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStrapDryBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKOBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKOBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOBLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStrapDryBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKOBBees(on root: SCNNode) {
        if root.childNode(withName: "htKOBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOBBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStrapDryBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKOBDew(on root: SCNNode) {
        if root.childNode(withName: "htKOBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOBDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStrapDryBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKOBGrass(on root: SCNNode) {
        if root.childNode(withName: "htKOBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOBGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStrapDryBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKOBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKOBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOBButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStrapDryBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKOBStone(on root: SCNNode) {
        if root.childNode(withName: "htKOBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOBStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStrapDryBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKOBSoil(on root: SCNNode) {
        if root.childNode(withName: "htKOBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOBSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStrapDryBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKOBCloth(on root: SCNNode) {
        if root.childNode(withName: "htKOBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOBCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStrapDryBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKOBBase(on root: SCNNode) {
        if root.childNode(withName: "htKOBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOBBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStrapDryBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKOBShadow(on root: SCNNode) {
        if root.childNode(withName: "htKOBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOBShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStrapDryBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStrapDryBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
