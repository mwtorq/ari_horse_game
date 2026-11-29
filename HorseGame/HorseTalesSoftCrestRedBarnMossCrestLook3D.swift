import SceneKit
import UIKit

/// Soft HT SoftCrestRedBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrestRedBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJUYBlooms(on: root)
        addJUYStems(on: root)
        addJUYLeaves(on: root)
        addJUYBees(on: root)
        addJUYDew(on: root)
        addJUYGrass(on: root)
        addJUYButterfly(on: root)
        addJUYStone(on: root)
        addJUYSoil(on: root)
        addJUYCloth(on: root)
        addJUYBase(on: root)
        addJUYShadow(on: root)
        polishSoftCrestRedBarnMossCrestMaterials(on: root)
    }

    private static func addJUYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJUYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUYBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrestRedBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJUYStems(on root: SCNNode) {
        if root.childNode(withName: "htJUYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUYStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrestRedBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJUYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJUYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUYLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrestRedBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJUYBees(on root: SCNNode) {
        if root.childNode(withName: "htJUYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUYBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrestRedBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJUYDew(on root: SCNNode) {
        if root.childNode(withName: "htJUYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUYDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrestRedBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJUYGrass(on root: SCNNode) {
        if root.childNode(withName: "htJUYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUYGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrestRedBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJUYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJUYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUYButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrestRedBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJUYStone(on root: SCNNode) {
        if root.childNode(withName: "htJUYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUYStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrestRedBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJUYSoil(on root: SCNNode) {
        if root.childNode(withName: "htJUYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUYSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCrestRedBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJUYCloth(on root: SCNNode) {
        if root.childNode(withName: "htJUYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUYCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCrestRedBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJUYBase(on root: SCNNode) {
        if root.childNode(withName: "htJUYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUYBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCrestRedBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJUYShadow(on root: SCNNode) {
        if root.childNode(withName: "htJUYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUYShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCrestRedBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrestRedBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
