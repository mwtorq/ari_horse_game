import SceneKit
import UIKit

/// Soft HT SoftRodPegBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRodPegBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKIYBlooms(on: root)
        addKIYStems(on: root)
        addKIYLeaves(on: root)
        addKIYBees(on: root)
        addKIYDew(on: root)
        addKIYGrass(on: root)
        addKIYButterfly(on: root)
        addKIYStone(on: root)
        addKIYSoil(on: root)
        addKIYCloth(on: root)
        addKIYBase(on: root)
        addKIYShadow(on: root)
        polishSoftRodPegBarnMossCrestMaterials(on: root)
    }

    private static func addKIYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKIYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIYBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRodPegBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKIYStems(on root: SCNNode) {
        if root.childNode(withName: "htKIYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIYStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRodPegBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKIYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKIYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIYLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRodPegBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKIYBees(on root: SCNNode) {
        if root.childNode(withName: "htKIYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIYBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRodPegBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKIYDew(on root: SCNNode) {
        if root.childNode(withName: "htKIYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIYDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRodPegBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKIYGrass(on root: SCNNode) {
        if root.childNode(withName: "htKIYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIYGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRodPegBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKIYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKIYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIYButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRodPegBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKIYStone(on root: SCNNode) {
        if root.childNode(withName: "htKIYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIYStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRodPegBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKIYSoil(on root: SCNNode) {
        if root.childNode(withName: "htKIYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIYSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRodPegBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKIYCloth(on root: SCNNode) {
        if root.childNode(withName: "htKIYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIYCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRodPegBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKIYBase(on root: SCNNode) {
        if root.childNode(withName: "htKIYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIYBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRodPegBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKIYShadow(on root: SCNNode) {
        if root.childNode(withName: "htKIYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIYShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRodPegBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRodPegBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
