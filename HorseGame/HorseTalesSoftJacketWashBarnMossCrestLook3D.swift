import SceneKit
import UIKit

/// Soft HT SoftJacketWashBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJacketWashBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIJNBlooms(on: root)
        addIJNStems(on: root)
        addIJNLeaves(on: root)
        addIJNBees(on: root)
        addIJNDew(on: root)
        addIJNGrass(on: root)
        addIJNButterfly(on: root)
        addIJNStone(on: root)
        addIJNSoil(on: root)
        addIJNCloth(on: root)
        addIJNBase(on: root)
        addIJNShadow(on: root)
        polishSoftJacketWashBarnMossCrestMaterials(on: root)
    }

    private static func addIJNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIJNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJNBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softJacketWashBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJNStems(on root: SCNNode) {
        if root.childNode(withName: "htIJNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJNStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softJacketWashBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIJNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIJNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJNLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softJacketWashBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIJNBees(on root: SCNNode) {
        if root.childNode(withName: "htIJNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJNBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softJacketWashBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJNDew(on root: SCNNode) {
        if root.childNode(withName: "htIJNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJNDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softJacketWashBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIJNGrass(on root: SCNNode) {
        if root.childNode(withName: "htIJNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJNGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softJacketWashBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIJNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIJNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJNButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softJacketWashBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJNStone(on root: SCNNode) {
        if root.childNode(withName: "htIJNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJNStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softJacketWashBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIJNSoil(on root: SCNNode) {
        if root.childNode(withName: "htIJNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJNSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softJacketWashBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJNCloth(on root: SCNNode) {
        if root.childNode(withName: "htIJNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJNCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softJacketWashBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJNBase(on root: SCNNode) {
        if root.childNode(withName: "htIJNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJNBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softJacketWashBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJNShadow(on root: SCNNode) {
        if root.childNode(withName: "htIJNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJNShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softJacketWashBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJacketWashBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
