import SceneKit
import UIKit

/// Soft HT SoftRodTrayBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRodTrayBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKJNBlooms(on: root)
        addKJNStems(on: root)
        addKJNLeaves(on: root)
        addKJNBees(on: root)
        addKJNDew(on: root)
        addKJNGrass(on: root)
        addKJNButterfly(on: root)
        addKJNStone(on: root)
        addKJNSoil(on: root)
        addKJNCloth(on: root)
        addKJNBase(on: root)
        addKJNShadow(on: root)
        polishSoftRodTrayBarnMossCrestMaterials(on: root)
    }

    private static func addKJNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKJNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJNBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRodTrayBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJNStems(on root: SCNNode) {
        if root.childNode(withName: "htKJNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJNStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRodTrayBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKJNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKJNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJNLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRodTrayBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKJNBees(on root: SCNNode) {
        if root.childNode(withName: "htKJNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJNBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRodTrayBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJNDew(on root: SCNNode) {
        if root.childNode(withName: "htKJNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJNDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRodTrayBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKJNGrass(on root: SCNNode) {
        if root.childNode(withName: "htKJNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJNGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRodTrayBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKJNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKJNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJNButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRodTrayBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJNStone(on root: SCNNode) {
        if root.childNode(withName: "htKJNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJNStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRodTrayBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKJNSoil(on root: SCNNode) {
        if root.childNode(withName: "htKJNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJNSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRodTrayBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJNCloth(on root: SCNNode) {
        if root.childNode(withName: "htKJNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJNCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRodTrayBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJNBase(on root: SCNNode) {
        if root.childNode(withName: "htKJNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJNBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRodTrayBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJNShadow(on root: SCNNode) {
        if root.childNode(withName: "htKJNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJNShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRodTrayBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRodTrayBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
