import SceneKit
import UIKit

/// Soft HT SoftSpanishBarbMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpanishBarbMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBQCBlooms(on: root)
        addBQCStems(on: root)
        addBQCLeaves(on: root)
        addBQCBees(on: root)
        addBQCDew(on: root)
        addBQCGrass(on: root)
        addBQCButterfly(on: root)
        addBQCStone(on: root)
        addBQCSoil(on: root)
        addBQCCloth(on: root)
        addBQCBase(on: root)
        addBQCShadow(on: root)
        polishSoftSpanishBarbMossCrestMaterials(on: root)
    }

    private static func addBQCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBQCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQCBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpanishBarbMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQCStems(on root: SCNNode) {
        if root.childNode(withName: "htBQCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQCStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpanishBarbMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBQCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBQCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQCLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpanishBarbMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBQCBees(on root: SCNNode) {
        if root.childNode(withName: "htBQCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQCBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpanishBarbMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQCDew(on root: SCNNode) {
        if root.childNode(withName: "htBQCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQCDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpanishBarbMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBQCGrass(on root: SCNNode) {
        if root.childNode(withName: "htBQCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQCGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpanishBarbMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBQCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBQCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQCButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpanishBarbMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQCStone(on root: SCNNode) {
        if root.childNode(withName: "htBQCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQCStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpanishBarbMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBQCSoil(on root: SCNNode) {
        if root.childNode(withName: "htBQCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQCSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpanishBarbMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQCCloth(on root: SCNNode) {
        if root.childNode(withName: "htBQCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQCCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpanishBarbMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQCBase(on root: SCNNode) {
        if root.childNode(withName: "htBQCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQCBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpanishBarbMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQCShadow(on root: SCNNode) {
        if root.childNode(withName: "htBQCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQCShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpanishBarbMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpanishBarbMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
