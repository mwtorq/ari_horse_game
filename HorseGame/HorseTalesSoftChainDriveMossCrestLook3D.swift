import SceneKit
import UIKit

/// Soft HT SoftChainDriveMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChainDriveMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCBZBlooms(on: root)
        addCBZStems(on: root)
        addCBZLeaves(on: root)
        addCBZBees(on: root)
        addCBZDew(on: root)
        addCBZGrass(on: root)
        addCBZButterfly(on: root)
        addCBZStone(on: root)
        addCBZSoil(on: root)
        addCBZCloth(on: root)
        addCBZBase(on: root)
        addCBZShadow(on: root)
        polishSoftChainDriveMossCrestMaterials(on: root)
    }

    private static func addCBZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCBZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBZBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softChainDriveMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBZStems(on root: SCNNode) {
        if root.childNode(withName: "htCBZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBZStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softChainDriveMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCBZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCBZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBZLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softChainDriveMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCBZBees(on root: SCNNode) {
        if root.childNode(withName: "htCBZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBZBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softChainDriveMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBZDew(on root: SCNNode) {
        if root.childNode(withName: "htCBZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBZDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softChainDriveMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCBZGrass(on root: SCNNode) {
        if root.childNode(withName: "htCBZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBZGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softChainDriveMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCBZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCBZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBZButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softChainDriveMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBZStone(on root: SCNNode) {
        if root.childNode(withName: "htCBZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBZStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softChainDriveMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCBZSoil(on root: SCNNode) {
        if root.childNode(withName: "htCBZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBZSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChainDriveMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBZCloth(on root: SCNNode) {
        if root.childNode(withName: "htCBZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBZCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChainDriveMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBZBase(on root: SCNNode) {
        if root.childNode(withName: "htCBZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBZBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChainDriveMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBZShadow(on root: SCNNode) {
        if root.childNode(withName: "htCBZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBZShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChainDriveMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChainDriveMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
