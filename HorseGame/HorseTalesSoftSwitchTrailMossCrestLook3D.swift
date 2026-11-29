import SceneKit
import UIKit

/// Soft HT SoftSwitchTrailMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSwitchTrailMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEbmBlooms(on: root)
        addEbmStems(on: root)
        addEbmLeaves(on: root)
        addEbmBees(on: root)
        addEbmDew(on: root)
        addEbmGrass(on: root)
        addEbmButterfly(on: root)
        addEbmStone(on: root)
        addEbmSoil(on: root)
        addEbmCloth(on: root)
        addEbmBase(on: root)
        addEbmShadow(on: root)
        polishSoftSwitchTrailMossCrestMaterials(on: root)
    }

    private static func addEbmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEbmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbmBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSwitchTrailMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEbmStems(on root: SCNNode) {
        if root.childNode(withName: "htEbmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbmStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSwitchTrailMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEbmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEbmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbmLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSwitchTrailMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEbmBees(on root: SCNNode) {
        if root.childNode(withName: "htEbmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbmBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSwitchTrailMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEbmDew(on root: SCNNode) {
        if root.childNode(withName: "htEbmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbmDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSwitchTrailMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEbmGrass(on root: SCNNode) {
        if root.childNode(withName: "htEbmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbmGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSwitchTrailMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEbmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEbmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbmButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSwitchTrailMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEbmStone(on root: SCNNode) {
        if root.childNode(withName: "htEbmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbmStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSwitchTrailMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEbmSoil(on root: SCNNode) {
        if root.childNode(withName: "htEbmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbmSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSwitchTrailMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEbmCloth(on root: SCNNode) {
        if root.childNode(withName: "htEbmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbmCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSwitchTrailMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEbmBase(on root: SCNNode) {
        if root.childNode(withName: "htEbmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbmBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSwitchTrailMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEbmShadow(on root: SCNNode) {
        if root.childNode(withName: "htEbmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbmShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSwitchTrailMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSwitchTrailMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
