import SceneKit
import UIKit

/// Soft HT SoftJacketDryBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJacketDryBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIJOBlooms(on: root)
        addIJOStems(on: root)
        addIJOLeaves(on: root)
        addIJOBees(on: root)
        addIJODew(on: root)
        addIJOGrass(on: root)
        addIJOButterfly(on: root)
        addIJOStone(on: root)
        addIJOSoil(on: root)
        addIJOCloth(on: root)
        addIJOBase(on: root)
        addIJOShadow(on: root)
        polishSoftJacketDryBarnMossCrestMaterials(on: root)
    }

    private static func addIJOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIJOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJOBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softJacketDryBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJOStems(on root: SCNNode) {
        if root.childNode(withName: "htIJOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJOStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softJacketDryBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIJOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIJOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJOLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softJacketDryBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIJOBees(on root: SCNNode) {
        if root.childNode(withName: "htIJOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJOBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softJacketDryBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJODew(on root: SCNNode) {
        if root.childNode(withName: "htIJODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJODew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softJacketDryBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIJOGrass(on root: SCNNode) {
        if root.childNode(withName: "htIJOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJOGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softJacketDryBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIJOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIJOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJOButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softJacketDryBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJOStone(on root: SCNNode) {
        if root.childNode(withName: "htIJOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJOStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softJacketDryBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIJOSoil(on root: SCNNode) {
        if root.childNode(withName: "htIJOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJOSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softJacketDryBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJOCloth(on root: SCNNode) {
        if root.childNode(withName: "htIJOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJOCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softJacketDryBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJOBase(on root: SCNNode) {
        if root.childNode(withName: "htIJOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJOBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softJacketDryBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJOShadow(on root: SCNNode) {
        if root.childNode(withName: "htIJOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJOShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softJacketDryBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJacketDryBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
