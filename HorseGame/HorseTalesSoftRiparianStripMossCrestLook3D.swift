import SceneKit
import UIKit

/// Soft HT SoftRiparianStripMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRiparianStripMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addARABlooms(on: root)
        addARAStems(on: root)
        addARALeaves(on: root)
        addARABees(on: root)
        addARADew(on: root)
        addARAGrass(on: root)
        addARAButterfly(on: root)
        addARAStone(on: root)
        addARASoil(on: root)
        addARACloth(on: root)
        addARABase(on: root)
        addARAShadow(on: root)
        polishSoftRiparianStripMossCrestMaterials(on: root)
    }

    private static func addARABlooms(on root: SCNNode) {
        if root.childNode(withName: "htARABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARABlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softRiparianStripMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addARAStems(on root: SCNNode) {
        if root.childNode(withName: "htARAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARAStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softRiparianStripMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addARALeaves(on root: SCNNode) {
        if root.childNode(withName: "htARALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARALeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softRiparianStripMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addARABees(on root: SCNNode) {
        if root.childNode(withName: "htARABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARABees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softRiparianStripMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addARADew(on root: SCNNode) {
        if root.childNode(withName: "htARADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARADew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softRiparianStripMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addARAGrass(on root: SCNNode) {
        if root.childNode(withName: "htARAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARAGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softRiparianStripMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addARAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htARAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARAButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softRiparianStripMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addARAStone(on root: SCNNode) {
        if root.childNode(withName: "htARAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARAStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softRiparianStripMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addARASoil(on root: SCNNode) {
        if root.childNode(withName: "htARASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARASoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRiparianStripMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addARACloth(on root: SCNNode) {
        if root.childNode(withName: "htARACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARACloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRiparianStripMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addARABase(on root: SCNNode) {
        if root.childNode(withName: "htARABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARABase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRiparianStripMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addARAShadow(on root: SCNNode) {
        if root.childNode(withName: "htARAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARAShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRiparianStripMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRiparianStripMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
