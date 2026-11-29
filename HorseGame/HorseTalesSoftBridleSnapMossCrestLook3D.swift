import SceneKit
import UIKit

/// Soft HT SoftBridleSnapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBridleSnapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHOCBlooms(on: root)
        addHOCStems(on: root)
        addHOCLeaves(on: root)
        addHOCBees(on: root)
        addHOCDew(on: root)
        addHOCGrass(on: root)
        addHOCButterfly(on: root)
        addHOCStone(on: root)
        addHOCSoil(on: root)
        addHOCCloth(on: root)
        addHOCBase(on: root)
        addHOCShadow(on: root)
        polishSoftBridleSnapMossCrestMaterials(on: root)
    }

    private static func addHOCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHOCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOCBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBridleSnapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHOCStems(on root: SCNNode) {
        if root.childNode(withName: "htHOCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOCStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBridleSnapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHOCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHOCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOCLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBridleSnapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHOCBees(on root: SCNNode) {
        if root.childNode(withName: "htHOCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOCBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBridleSnapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHOCDew(on root: SCNNode) {
        if root.childNode(withName: "htHOCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOCDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBridleSnapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHOCGrass(on root: SCNNode) {
        if root.childNode(withName: "htHOCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOCGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBridleSnapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHOCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHOCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOCButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBridleSnapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHOCStone(on root: SCNNode) {
        if root.childNode(withName: "htHOCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOCStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBridleSnapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHOCSoil(on root: SCNNode) {
        if root.childNode(withName: "htHOCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOCSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBridleSnapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHOCCloth(on root: SCNNode) {
        if root.childNode(withName: "htHOCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOCCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBridleSnapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHOCBase(on root: SCNNode) {
        if root.childNode(withName: "htHOCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOCBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBridleSnapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHOCShadow(on root: SCNNode) {
        if root.childNode(withName: "htHOCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOCShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBridleSnapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBridleSnapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
