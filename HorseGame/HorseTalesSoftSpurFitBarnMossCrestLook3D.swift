import SceneKit
import UIKit

/// Soft HT SoftSpurFitBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpurFitBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIBYBlooms(on: root)
        addIBYStems(on: root)
        addIBYLeaves(on: root)
        addIBYBees(on: root)
        addIBYDew(on: root)
        addIBYGrass(on: root)
        addIBYButterfly(on: root)
        addIBYStone(on: root)
        addIBYSoil(on: root)
        addIBYCloth(on: root)
        addIBYBase(on: root)
        addIBYShadow(on: root)
        polishSoftSpurFitBarnMossCrestMaterials(on: root)
    }

    private static func addIBYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIBYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBYBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpurFitBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIBYStems(on root: SCNNode) {
        if root.childNode(withName: "htIBYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBYStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpurFitBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIBYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIBYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBYLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpurFitBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIBYBees(on root: SCNNode) {
        if root.childNode(withName: "htIBYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBYBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpurFitBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIBYDew(on root: SCNNode) {
        if root.childNode(withName: "htIBYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBYDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpurFitBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIBYGrass(on root: SCNNode) {
        if root.childNode(withName: "htIBYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBYGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpurFitBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIBYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIBYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBYButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpurFitBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIBYStone(on root: SCNNode) {
        if root.childNode(withName: "htIBYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBYStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpurFitBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIBYSoil(on root: SCNNode) {
        if root.childNode(withName: "htIBYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBYSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSpurFitBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIBYCloth(on root: SCNNode) {
        if root.childNode(withName: "htIBYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBYCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSpurFitBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIBYBase(on root: SCNNode) {
        if root.childNode(withName: "htIBYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBYBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSpurFitBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIBYShadow(on root: SCNNode) {
        if root.childNode(withName: "htIBYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBYShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSpurFitBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpurFitBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
