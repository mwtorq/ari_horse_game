import SceneKit
import UIKit

/// Soft HT SoftChapsHangerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChapsHangerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIHGBlooms(on: root)
        addIHGStems(on: root)
        addIHGLeaves(on: root)
        addIHGBees(on: root)
        addIHGDew(on: root)
        addIHGGrass(on: root)
        addIHGButterfly(on: root)
        addIHGStone(on: root)
        addIHGSoil(on: root)
        addIHGCloth(on: root)
        addIHGBase(on: root)
        addIHGShadow(on: root)
        polishSoftChapsHangerMossCrestMaterials(on: root)
    }

    private static func addIHGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIHGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHGBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softChapsHangerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHGStems(on root: SCNNode) {
        if root.childNode(withName: "htIHGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHGStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softChapsHangerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIHGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIHGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHGLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softChapsHangerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIHGBees(on root: SCNNode) {
        if root.childNode(withName: "htIHGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHGBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softChapsHangerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHGDew(on root: SCNNode) {
        if root.childNode(withName: "htIHGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHGDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softChapsHangerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIHGGrass(on root: SCNNode) {
        if root.childNode(withName: "htIHGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHGGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softChapsHangerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIHGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIHGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHGButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softChapsHangerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHGStone(on root: SCNNode) {
        if root.childNode(withName: "htIHGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHGStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softChapsHangerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIHGSoil(on root: SCNNode) {
        if root.childNode(withName: "htIHGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHGSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softChapsHangerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHGCloth(on root: SCNNode) {
        if root.childNode(withName: "htIHGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHGCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softChapsHangerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHGBase(on root: SCNNode) {
        if root.childNode(withName: "htIHGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHGBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softChapsHangerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHGShadow(on root: SCNNode) {
        if root.childNode(withName: "htIHGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHGShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softChapsHangerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChapsHangerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
