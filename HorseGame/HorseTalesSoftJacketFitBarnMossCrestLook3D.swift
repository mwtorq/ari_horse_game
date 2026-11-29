import SceneKit
import UIKit

/// Soft HT SoftJacketFitBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJacketFitBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIJHBlooms(on: root)
        addIJHStems(on: root)
        addIJHLeaves(on: root)
        addIJHBees(on: root)
        addIJHDew(on: root)
        addIJHGrass(on: root)
        addIJHButterfly(on: root)
        addIJHStone(on: root)
        addIJHSoil(on: root)
        addIJHCloth(on: root)
        addIJHBase(on: root)
        addIJHShadow(on: root)
        polishSoftJacketFitBarnMossCrestMaterials(on: root)
    }

    private static func addIJHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIJHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJHBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softJacketFitBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJHStems(on root: SCNNode) {
        if root.childNode(withName: "htIJHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJHStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softJacketFitBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIJHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIJHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJHLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softJacketFitBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIJHBees(on root: SCNNode) {
        if root.childNode(withName: "htIJHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJHBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softJacketFitBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJHDew(on root: SCNNode) {
        if root.childNode(withName: "htIJHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJHDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softJacketFitBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIJHGrass(on root: SCNNode) {
        if root.childNode(withName: "htIJHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJHGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softJacketFitBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIJHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIJHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJHButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softJacketFitBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJHStone(on root: SCNNode) {
        if root.childNode(withName: "htIJHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJHStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softJacketFitBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIJHSoil(on root: SCNNode) {
        if root.childNode(withName: "htIJHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJHSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softJacketFitBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJHCloth(on root: SCNNode) {
        if root.childNode(withName: "htIJHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJHCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softJacketFitBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJHBase(on root: SCNNode) {
        if root.childNode(withName: "htIJHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJHBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softJacketFitBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJHShadow(on root: SCNNode) {
        if root.childNode(withName: "htIJHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJHShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softJacketFitBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJacketFitBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
