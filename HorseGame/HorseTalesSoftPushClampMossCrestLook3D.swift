import SceneKit
import UIKit

/// Soft HT SoftPushClampMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPushClampMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEGYBlooms(on: root)
        addEGYStems(on: root)
        addEGYLeaves(on: root)
        addEGYBees(on: root)
        addEGYDew(on: root)
        addEGYGrass(on: root)
        addEGYButterfly(on: root)
        addEGYStone(on: root)
        addEGYSoil(on: root)
        addEGYCloth(on: root)
        addEGYBase(on: root)
        addEGYShadow(on: root)
        polishSoftPushClampMossCrestMaterials(on: root)
    }

    private static func addEGYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEGYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGYBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softPushClampMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGYStems(on root: SCNNode) {
        if root.childNode(withName: "htEGYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGYStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softPushClampMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEGYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEGYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGYLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softPushClampMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEGYBees(on root: SCNNode) {
        if root.childNode(withName: "htEGYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGYBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softPushClampMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGYDew(on root: SCNNode) {
        if root.childNode(withName: "htEGYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGYDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softPushClampMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEGYGrass(on root: SCNNode) {
        if root.childNode(withName: "htEGYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGYGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softPushClampMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEGYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEGYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGYButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softPushClampMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGYStone(on root: SCNNode) {
        if root.childNode(withName: "htEGYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGYStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softPushClampMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEGYSoil(on root: SCNNode) {
        if root.childNode(withName: "htEGYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGYSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPushClampMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGYCloth(on root: SCNNode) {
        if root.childNode(withName: "htEGYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGYCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPushClampMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGYBase(on root: SCNNode) {
        if root.childNode(withName: "htEGYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGYBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPushClampMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGYShadow(on root: SCNNode) {
        if root.childNode(withName: "htEGYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGYShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPushClampMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPushClampMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
