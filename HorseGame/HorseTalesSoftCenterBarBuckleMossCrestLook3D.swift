import SceneKit
import UIKit

/// Soft HT SoftCenterBarBuckleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCenterBarBuckleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCOZBlooms(on: root)
        addCOZStems(on: root)
        addCOZLeaves(on: root)
        addCOZBees(on: root)
        addCOZDew(on: root)
        addCOZGrass(on: root)
        addCOZButterfly(on: root)
        addCOZStone(on: root)
        addCOZSoil(on: root)
        addCOZCloth(on: root)
        addCOZBase(on: root)
        addCOZShadow(on: root)
        polishSoftCenterBarBuckleMossCrestMaterials(on: root)
    }

    private static func addCOZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCOZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOZBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCenterBarBuckleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCOZStems(on root: SCNNode) {
        if root.childNode(withName: "htCOZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOZStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCenterBarBuckleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCOZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCOZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOZLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCenterBarBuckleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCOZBees(on root: SCNNode) {
        if root.childNode(withName: "htCOZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOZBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCenterBarBuckleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCOZDew(on root: SCNNode) {
        if root.childNode(withName: "htCOZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOZDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCenterBarBuckleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCOZGrass(on root: SCNNode) {
        if root.childNode(withName: "htCOZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOZGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCenterBarBuckleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCOZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCOZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOZButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCenterBarBuckleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCOZStone(on root: SCNNode) {
        if root.childNode(withName: "htCOZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOZStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCenterBarBuckleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCOZSoil(on root: SCNNode) {
        if root.childNode(withName: "htCOZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOZSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCenterBarBuckleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCOZCloth(on root: SCNNode) {
        if root.childNode(withName: "htCOZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOZCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCenterBarBuckleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCOZBase(on root: SCNNode) {
        if root.childNode(withName: "htCOZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOZBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCenterBarBuckleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCOZShadow(on root: SCNNode) {
        if root.childNode(withName: "htCOZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOZShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCenterBarBuckleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCenterBarBuckleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
