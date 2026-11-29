import SceneKit
import UIKit

/// Soft HT SoftRosettePegBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRosettePegBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIRYBlooms(on: root)
        addIRYStems(on: root)
        addIRYLeaves(on: root)
        addIRYBees(on: root)
        addIRYDew(on: root)
        addIRYGrass(on: root)
        addIRYButterfly(on: root)
        addIRYStone(on: root)
        addIRYSoil(on: root)
        addIRYCloth(on: root)
        addIRYBase(on: root)
        addIRYShadow(on: root)
        polishSoftRosettePegBarnMossCrestMaterials(on: root)
    }

    private static func addIRYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIRYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRYBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softRosettePegBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIRYStems(on root: SCNNode) {
        if root.childNode(withName: "htIRYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRYStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softRosettePegBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIRYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIRYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRYLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softRosettePegBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIRYBees(on root: SCNNode) {
        if root.childNode(withName: "htIRYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRYBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softRosettePegBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIRYDew(on root: SCNNode) {
        if root.childNode(withName: "htIRYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRYDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softRosettePegBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIRYGrass(on root: SCNNode) {
        if root.childNode(withName: "htIRYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRYGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softRosettePegBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIRYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIRYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRYButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softRosettePegBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIRYStone(on root: SCNNode) {
        if root.childNode(withName: "htIRYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRYStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softRosettePegBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIRYSoil(on root: SCNNode) {
        if root.childNode(withName: "htIRYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRYSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRosettePegBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIRYCloth(on root: SCNNode) {
        if root.childNode(withName: "htIRYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRYCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRosettePegBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIRYBase(on root: SCNNode) {
        if root.childNode(withName: "htIRYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRYBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRosettePegBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIRYShadow(on root: SCNNode) {
        if root.childNode(withName: "htIRYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRYShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRosettePegBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRosettePegBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
