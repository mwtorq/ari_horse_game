import SceneKit
import UIKit

/// Soft HT SoftSnowyOwlMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSnowyOwlMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBKOBlooms(on: root)
        addBKOStems(on: root)
        addBKOLeaves(on: root)
        addBKOBees(on: root)
        addBKODew(on: root)
        addBKOGrass(on: root)
        addBKOButterfly(on: root)
        addBKOStone(on: root)
        addBKOSoil(on: root)
        addBKOCloth(on: root)
        addBKOBase(on: root)
        addBKOShadow(on: root)
        polishSoftSnowyOwlMossCrestMaterials(on: root)
    }

    private static func addBKOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBKOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKOBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSnowyOwlMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKOStems(on root: SCNNode) {
        if root.childNode(withName: "htBKOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKOStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSnowyOwlMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBKOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBKOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKOLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSnowyOwlMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBKOBees(on root: SCNNode) {
        if root.childNode(withName: "htBKOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKOBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSnowyOwlMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKODew(on root: SCNNode) {
        if root.childNode(withName: "htBKODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKODew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSnowyOwlMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBKOGrass(on root: SCNNode) {
        if root.childNode(withName: "htBKOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKOGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSnowyOwlMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBKOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBKOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKOButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSnowyOwlMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKOStone(on root: SCNNode) {
        if root.childNode(withName: "htBKOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKOStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSnowyOwlMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBKOSoil(on root: SCNNode) {
        if root.childNode(withName: "htBKOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKOSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSnowyOwlMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKOCloth(on root: SCNNode) {
        if root.childNode(withName: "htBKOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKOCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSnowyOwlMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKOBase(on root: SCNNode) {
        if root.childNode(withName: "htBKOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKOBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSnowyOwlMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKOShadow(on root: SCNNode) {
        if root.childNode(withName: "htBKOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKOShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSnowyOwlMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSnowyOwlMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
