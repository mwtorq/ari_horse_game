import SceneKit
import UIKit

/// Soft HT SoftPlasticCurryMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlasticCurryMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBBYBlooms(on: root)
        addBBYStems(on: root)
        addBBYLeaves(on: root)
        addBBYBees(on: root)
        addBBYDew(on: root)
        addBBYGrass(on: root)
        addBBYButterfly(on: root)
        addBBYStone(on: root)
        addBBYSoil(on: root)
        addBBYCloth(on: root)
        addBBYBase(on: root)
        addBBYShadow(on: root)
        polishSoftPlasticCurryMossCrestMaterials(on: root)
    }

    private static func addBBYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBBYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBYBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlasticCurryMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBYStems(on root: SCNNode) {
        if root.childNode(withName: "htBBYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBYStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlasticCurryMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBBYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBBYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBYLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlasticCurryMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBBYBees(on root: SCNNode) {
        if root.childNode(withName: "htBBYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBYBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlasticCurryMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBYDew(on root: SCNNode) {
        if root.childNode(withName: "htBBYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBYDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlasticCurryMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBBYGrass(on root: SCNNode) {
        if root.childNode(withName: "htBBYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBYGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlasticCurryMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBBYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBBYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBYButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlasticCurryMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBYStone(on root: SCNNode) {
        if root.childNode(withName: "htBBYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBYStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlasticCurryMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBBYSoil(on root: SCNNode) {
        if root.childNode(withName: "htBBYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBYSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPlasticCurryMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBYCloth(on root: SCNNode) {
        if root.childNode(withName: "htBBYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBYCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPlasticCurryMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBYBase(on root: SCNNode) {
        if root.childNode(withName: "htBBYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBYBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPlasticCurryMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBYShadow(on root: SCNNode) {
        if root.childNode(withName: "htBBYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBYShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPlasticCurryMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlasticCurryMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
