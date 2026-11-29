import SceneKit
import UIKit

/// Soft HT SoftBarnThresholdMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnThresholdMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGOOBlooms(on: root)
        addGOOStems(on: root)
        addGOOLeaves(on: root)
        addGOOBees(on: root)
        addGOODew(on: root)
        addGOOGrass(on: root)
        addGOOButterfly(on: root)
        addGOOStone(on: root)
        addGOOSoil(on: root)
        addGOOCloth(on: root)
        addGOOBase(on: root)
        addGOOShadow(on: root)
        polishSoftBarnThresholdMossCrestMaterials(on: root)
    }

    private static func addGOOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGOOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOOBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnThresholdMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGOOStems(on root: SCNNode) {
        if root.childNode(withName: "htGOOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOOStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnThresholdMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGOOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGOOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOOLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnThresholdMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGOOBees(on root: SCNNode) {
        if root.childNode(withName: "htGOOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOOBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnThresholdMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGOODew(on root: SCNNode) {
        if root.childNode(withName: "htGOODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOODew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnThresholdMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGOOGrass(on root: SCNNode) {
        if root.childNode(withName: "htGOOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOOGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnThresholdMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGOOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGOOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOOButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnThresholdMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGOOStone(on root: SCNNode) {
        if root.childNode(withName: "htGOOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOOStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnThresholdMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGOOSoil(on root: SCNNode) {
        if root.childNode(withName: "htGOOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOOSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBarnThresholdMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGOOCloth(on root: SCNNode) {
        if root.childNode(withName: "htGOOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOOCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBarnThresholdMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGOOBase(on root: SCNNode) {
        if root.childNode(withName: "htGOOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOOBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBarnThresholdMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGOOShadow(on root: SCNNode) {
        if root.childNode(withName: "htGOOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOOShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBarnThresholdMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnThresholdMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
