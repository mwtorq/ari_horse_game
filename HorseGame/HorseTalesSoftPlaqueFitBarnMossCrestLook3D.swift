import SceneKit
import UIKit

/// Soft HT SoftPlaqueFitBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlaqueFitBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIXYBlooms(on: root)
        addIXYStems(on: root)
        addIXYLeaves(on: root)
        addIXYBees(on: root)
        addIXYDew(on: root)
        addIXYGrass(on: root)
        addIXYButterfly(on: root)
        addIXYStone(on: root)
        addIXYSoil(on: root)
        addIXYCloth(on: root)
        addIXYBase(on: root)
        addIXYShadow(on: root)
        polishSoftPlaqueFitBarnMossCrestMaterials(on: root)
    }

    private static func addIXYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIXYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXYBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlaqueFitBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXYStems(on root: SCNNode) {
        if root.childNode(withName: "htIXYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXYStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlaqueFitBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIXYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIXYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXYLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlaqueFitBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIXYBees(on root: SCNNode) {
        if root.childNode(withName: "htIXYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXYBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlaqueFitBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXYDew(on root: SCNNode) {
        if root.childNode(withName: "htIXYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXYDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlaqueFitBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIXYGrass(on root: SCNNode) {
        if root.childNode(withName: "htIXYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXYGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlaqueFitBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIXYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIXYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXYButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlaqueFitBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXYStone(on root: SCNNode) {
        if root.childNode(withName: "htIXYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXYStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlaqueFitBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIXYSoil(on root: SCNNode) {
        if root.childNode(withName: "htIXYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXYSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPlaqueFitBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXYCloth(on root: SCNNode) {
        if root.childNode(withName: "htIXYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXYCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPlaqueFitBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXYBase(on root: SCNNode) {
        if root.childNode(withName: "htIXYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXYBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPlaqueFitBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXYShadow(on root: SCNNode) {
        if root.childNode(withName: "htIXYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXYShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPlaqueFitBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlaqueFitBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
