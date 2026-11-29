import SceneKit
import UIKit

/// Soft HT SoftPushFitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPushFitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCSFBlooms(on: root)
        addCSFStems(on: root)
        addCSFLeaves(on: root)
        addCSFBees(on: root)
        addCSFDew(on: root)
        addCSFGrass(on: root)
        addCSFButterfly(on: root)
        addCSFStone(on: root)
        addCSFSoil(on: root)
        addCSFCloth(on: root)
        addCSFBase(on: root)
        addCSFShadow(on: root)
        polishSoftPushFitMossCrestMaterials(on: root)
    }

    private static func addCSFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCSFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSFBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softPushFitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCSFStems(on root: SCNNode) {
        if root.childNode(withName: "htCSFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSFStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softPushFitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCSFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCSFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSFLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softPushFitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCSFBees(on root: SCNNode) {
        if root.childNode(withName: "htCSFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSFBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softPushFitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCSFDew(on root: SCNNode) {
        if root.childNode(withName: "htCSFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSFDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softPushFitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCSFGrass(on root: SCNNode) {
        if root.childNode(withName: "htCSFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSFGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softPushFitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCSFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCSFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSFButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softPushFitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCSFStone(on root: SCNNode) {
        if root.childNode(withName: "htCSFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSFStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softPushFitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCSFSoil(on root: SCNNode) {
        if root.childNode(withName: "htCSFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSFSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPushFitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCSFCloth(on root: SCNNode) {
        if root.childNode(withName: "htCSFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSFCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPushFitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCSFBase(on root: SCNNode) {
        if root.childNode(withName: "htCSFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSFBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPushFitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCSFShadow(on root: SCNNode) {
        if root.childNode(withName: "htCSFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSFShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPushFitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPushFitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
