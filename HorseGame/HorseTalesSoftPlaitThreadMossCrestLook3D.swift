import SceneKit
import UIKit

/// Soft HT SoftPlaitThreadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlaitThreadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBCOBlooms(on: root)
        addBCOStems(on: root)
        addBCOLeaves(on: root)
        addBCOBees(on: root)
        addBCODew(on: root)
        addBCOGrass(on: root)
        addBCOButterfly(on: root)
        addBCOStone(on: root)
        addBCOSoil(on: root)
        addBCOCloth(on: root)
        addBCOBase(on: root)
        addBCOShadow(on: root)
        polishSoftPlaitThreadMossCrestMaterials(on: root)
    }

    private static func addBCOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBCOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCOBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlaitThreadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCOStems(on root: SCNNode) {
        if root.childNode(withName: "htBCOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCOStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlaitThreadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBCOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBCOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCOLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlaitThreadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBCOBees(on root: SCNNode) {
        if root.childNode(withName: "htBCOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCOBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlaitThreadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCODew(on root: SCNNode) {
        if root.childNode(withName: "htBCODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCODew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlaitThreadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBCOGrass(on root: SCNNode) {
        if root.childNode(withName: "htBCOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCOGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlaitThreadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBCOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBCOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCOButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlaitThreadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCOStone(on root: SCNNode) {
        if root.childNode(withName: "htBCOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCOStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlaitThreadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBCOSoil(on root: SCNNode) {
        if root.childNode(withName: "htBCOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCOSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPlaitThreadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCOCloth(on root: SCNNode) {
        if root.childNode(withName: "htBCOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCOCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPlaitThreadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCOBase(on root: SCNNode) {
        if root.childNode(withName: "htBCOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCOBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPlaitThreadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCOShadow(on root: SCNNode) {
        if root.childNode(withName: "htBCOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCOShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPlaitThreadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlaitThreadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
