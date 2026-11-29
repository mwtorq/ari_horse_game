import SceneKit
import UIKit

/// Soft HT SoftJacketShelfBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJacketShelfBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIJIBlooms(on: root)
        addIJIStems(on: root)
        addIJILeaves(on: root)
        addIJIBees(on: root)
        addIJIDew(on: root)
        addIJIGrass(on: root)
        addIJIButterfly(on: root)
        addIJIStone(on: root)
        addIJISoil(on: root)
        addIJICloth(on: root)
        addIJIBase(on: root)
        addIJIShadow(on: root)
        polishSoftJacketShelfBarnMossCrestMaterials(on: root)
    }

    private static func addIJIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIJIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJIBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softJacketShelfBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJIStems(on root: SCNNode) {
        if root.childNode(withName: "htIJIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJIStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softJacketShelfBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIJILeaves(on root: SCNNode) {
        if root.childNode(withName: "htIJILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJILeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softJacketShelfBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIJIBees(on root: SCNNode) {
        if root.childNode(withName: "htIJIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJIBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softJacketShelfBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJIDew(on root: SCNNode) {
        if root.childNode(withName: "htIJIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJIDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softJacketShelfBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIJIGrass(on root: SCNNode) {
        if root.childNode(withName: "htIJIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJIGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softJacketShelfBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIJIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIJIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJIButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softJacketShelfBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJIStone(on root: SCNNode) {
        if root.childNode(withName: "htIJIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJIStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softJacketShelfBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIJISoil(on root: SCNNode) {
        if root.childNode(withName: "htIJISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJISoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softJacketShelfBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJICloth(on root: SCNNode) {
        if root.childNode(withName: "htIJICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJICloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softJacketShelfBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJIBase(on root: SCNNode) {
        if root.childNode(withName: "htIJIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJIBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softJacketShelfBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJIShadow(on root: SCNNode) {
        if root.childNode(withName: "htIJIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJIShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softJacketShelfBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJacketShelfBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
