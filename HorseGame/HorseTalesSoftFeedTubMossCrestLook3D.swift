import SceneKit
import UIKit

/// Soft HT SoftFeedTubMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFeedTubMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAUSBlooms(on: root)
        addAUSStems(on: root)
        addAUSLeaves(on: root)
        addAUSBees(on: root)
        addAUSDew(on: root)
        addAUSGrass(on: root)
        addAUSButterfly(on: root)
        addAUSStone(on: root)
        addAUSSoil(on: root)
        addAUSCloth(on: root)
        addAUSBase(on: root)
        addAUSShadow(on: root)
        polishSoftFeedTubMossCrestMaterials(on: root)
    }

    private static func addAUSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAUSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUSBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softFeedTubMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUSStems(on root: SCNNode) {
        if root.childNode(withName: "htAUSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUSStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softFeedTubMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAUSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAUSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUSLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softFeedTubMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAUSBees(on root: SCNNode) {
        if root.childNode(withName: "htAUSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUSBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softFeedTubMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUSDew(on root: SCNNode) {
        if root.childNode(withName: "htAUSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUSDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softFeedTubMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAUSGrass(on root: SCNNode) {
        if root.childNode(withName: "htAUSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUSGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softFeedTubMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAUSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAUSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUSButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softFeedTubMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUSStone(on root: SCNNode) {
        if root.childNode(withName: "htAUSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUSStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softFeedTubMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAUSSoil(on root: SCNNode) {
        if root.childNode(withName: "htAUSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUSSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFeedTubMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUSCloth(on root: SCNNode) {
        if root.childNode(withName: "htAUSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUSCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFeedTubMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUSBase(on root: SCNNode) {
        if root.childNode(withName: "htAUSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUSBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFeedTubMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUSShadow(on root: SCNNode) {
        if root.childNode(withName: "htAUSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUSShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFeedTubMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFeedTubMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
