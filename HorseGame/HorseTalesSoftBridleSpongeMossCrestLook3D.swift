import SceneKit
import UIKit

/// Soft HT SoftBridleSpongeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBridleSpongeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHOLBlooms(on: root)
        addHOLStems(on: root)
        addHOLLeaves(on: root)
        addHOLBees(on: root)
        addHOLDew(on: root)
        addHOLGrass(on: root)
        addHOLButterfly(on: root)
        addHOLStone(on: root)
        addHOLSoil(on: root)
        addHOLCloth(on: root)
        addHOLBase(on: root)
        addHOLShadow(on: root)
        polishSoftBridleSpongeMossCrestMaterials(on: root)
    }

    private static func addHOLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHOLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOLBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBridleSpongeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHOLStems(on root: SCNNode) {
        if root.childNode(withName: "htHOLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOLStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBridleSpongeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHOLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHOLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOLLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBridleSpongeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHOLBees(on root: SCNNode) {
        if root.childNode(withName: "htHOLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOLBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBridleSpongeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHOLDew(on root: SCNNode) {
        if root.childNode(withName: "htHOLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOLDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBridleSpongeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHOLGrass(on root: SCNNode) {
        if root.childNode(withName: "htHOLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOLGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBridleSpongeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHOLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHOLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOLButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBridleSpongeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHOLStone(on root: SCNNode) {
        if root.childNode(withName: "htHOLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOLStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBridleSpongeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHOLSoil(on root: SCNNode) {
        if root.childNode(withName: "htHOLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOLSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBridleSpongeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHOLCloth(on root: SCNNode) {
        if root.childNode(withName: "htHOLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOLCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBridleSpongeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHOLBase(on root: SCNNode) {
        if root.childNode(withName: "htHOLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOLBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBridleSpongeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHOLShadow(on root: SCNNode) {
        if root.childNode(withName: "htHOLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOLShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBridleSpongeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBridleSpongeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
