import SceneKit
import UIKit

/// Soft HT SoftBaptisiaBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBaptisiaBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addBpbBlooms(on: root)
        addBpbStems(on: root)
        addBpbLeaves(on: root)
        addBpbBees(on: root)
        addBpbDew(on: root)
        addBpbGrass(on: root)
        addBpbButterfly(on: root)
        addBpbStone(on: root)
        addBpbSoil(on: root)
        addBpbCloth(on: root)
        addBpbBase(on: root)
        addBpbShadow(on: root)
        polishSoftBaptisiaBloomMaterials(on: root)
    }

    private static func addBpbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBpbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBpbBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBaptisiaBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.52 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBpbStems(on root: SCNNode) {
        if root.childNode(withName: "htBpbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBpbStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBaptisiaBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.52 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBpbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBpbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBpbLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBaptisiaBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.47)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBpbBees(on root: SCNNode) {
        if root.childNode(withName: "htBpbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBpbBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBaptisiaBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.62)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBpbDew(on root: SCNNode) {
        if root.childNode(withName: "htBpbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBpbDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBaptisiaBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.57)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBpbGrass(on root: SCNNode) {
        if root.childNode(withName: "htBpbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBpbGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBaptisiaBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.42)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBpbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBpbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBpbButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBaptisiaBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.67)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBpbStone(on root: SCNNode) {
        if root.childNode(withName: "htBpbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBpbStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBaptisiaBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.67)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBpbSoil(on root: SCNNode) {
        if root.childNode(withName: "htBpbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBpbSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBaptisiaBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.57)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBpbCloth(on root: SCNNode) {
        if root.childNode(withName: "htBpbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBpbCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBaptisiaBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.57)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBpbBase(on root: SCNNode) {
        if root.childNode(withName: "htBpbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBpbBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBaptisiaBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.57)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBpbShadow(on root: SCNNode) {
        if root.childNode(withName: "htBpbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBpbShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBaptisiaBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.57)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBaptisiaBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
