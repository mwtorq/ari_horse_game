import SceneKit
import UIKit

/// Soft HT SoftBridleHeadstallMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBridleHeadstallMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHNSBlooms(on: root)
        addHNSStems(on: root)
        addHNSLeaves(on: root)
        addHNSBees(on: root)
        addHNSDew(on: root)
        addHNSGrass(on: root)
        addHNSButterfly(on: root)
        addHNSStone(on: root)
        addHNSSoil(on: root)
        addHNSCloth(on: root)
        addHNSBase(on: root)
        addHNSShadow(on: root)
        polishSoftBridleHeadstallMossCrestMaterials(on: root)
    }

    private static func addHNSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHNSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNSBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBridleHeadstallMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNSStems(on root: SCNNode) {
        if root.childNode(withName: "htHNSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNSStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBridleHeadstallMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHNSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHNSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNSLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBridleHeadstallMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHNSBees(on root: SCNNode) {
        if root.childNode(withName: "htHNSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNSBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBridleHeadstallMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNSDew(on root: SCNNode) {
        if root.childNode(withName: "htHNSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNSDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBridleHeadstallMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHNSGrass(on root: SCNNode) {
        if root.childNode(withName: "htHNSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNSGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBridleHeadstallMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHNSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHNSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNSButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBridleHeadstallMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNSStone(on root: SCNNode) {
        if root.childNode(withName: "htHNSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNSStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBridleHeadstallMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHNSSoil(on root: SCNNode) {
        if root.childNode(withName: "htHNSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNSSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBridleHeadstallMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNSCloth(on root: SCNNode) {
        if root.childNode(withName: "htHNSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNSCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBridleHeadstallMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNSBase(on root: SCNNode) {
        if root.childNode(withName: "htHNSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNSBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBridleHeadstallMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNSShadow(on root: SCNNode) {
        if root.childNode(withName: "htHNSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNSShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBridleHeadstallMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBridleHeadstallMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
