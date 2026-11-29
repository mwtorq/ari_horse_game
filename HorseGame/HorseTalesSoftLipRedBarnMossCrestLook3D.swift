import SceneKit
import UIKit

/// Soft HT SoftLipRedBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLipRedBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKKYBlooms(on: root)
        addKKYStems(on: root)
        addKKYLeaves(on: root)
        addKKYBees(on: root)
        addKKYDew(on: root)
        addKKYGrass(on: root)
        addKKYButterfly(on: root)
        addKKYStone(on: root)
        addKKYSoil(on: root)
        addKKYCloth(on: root)
        addKKYBase(on: root)
        addKKYShadow(on: root)
        polishSoftLipRedBarnMossCrestMaterials(on: root)
    }

    private static func addKKYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKKYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKYBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softLipRedBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKYStems(on root: SCNNode) {
        if root.childNode(withName: "htKKYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKYStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softLipRedBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKKYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKKYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKYLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softLipRedBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKKYBees(on root: SCNNode) {
        if root.childNode(withName: "htKKYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKYBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softLipRedBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKYDew(on root: SCNNode) {
        if root.childNode(withName: "htKKYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKYDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softLipRedBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKKYGrass(on root: SCNNode) {
        if root.childNode(withName: "htKKYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKYGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softLipRedBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKKYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKKYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKYButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softLipRedBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKYStone(on root: SCNNode) {
        if root.childNode(withName: "htKKYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKYStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softLipRedBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKKYSoil(on root: SCNNode) {
        if root.childNode(withName: "htKKYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKYSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLipRedBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKYCloth(on root: SCNNode) {
        if root.childNode(withName: "htKKYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKYCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLipRedBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKYBase(on root: SCNNode) {
        if root.childNode(withName: "htKKYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKYBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLipRedBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKYShadow(on root: SCNNode) {
        if root.childNode(withName: "htKKYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKYShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLipRedBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLipRedBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
