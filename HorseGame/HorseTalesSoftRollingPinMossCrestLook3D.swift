import SceneKit
import UIKit

/// Soft HT SoftRollingPinMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRollingPinMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFeqBlooms(on: root)
        addFeqStems(on: root)
        addFeqLeaves(on: root)
        addFeqBees(on: root)
        addFeqDew(on: root)
        addFeqGrass(on: root)
        addFeqButterfly(on: root)
        addFeqStone(on: root)
        addFeqSoil(on: root)
        addFeqCloth(on: root)
        addFeqBase(on: root)
        addFeqShadow(on: root)
        polishSoftRollingPinMossCrestMaterials(on: root)
    }

    private static func addFeqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFeqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFeqBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softRollingPinMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFeqStems(on root: SCNNode) {
        if root.childNode(withName: "htFeqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFeqStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softRollingPinMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFeqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFeqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFeqLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softRollingPinMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFeqBees(on root: SCNNode) {
        if root.childNode(withName: "htFeqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFeqBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softRollingPinMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFeqDew(on root: SCNNode) {
        if root.childNode(withName: "htFeqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFeqDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softRollingPinMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFeqGrass(on root: SCNNode) {
        if root.childNode(withName: "htFeqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFeqGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softRollingPinMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFeqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFeqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFeqButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softRollingPinMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFeqStone(on root: SCNNode) {
        if root.childNode(withName: "htFeqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFeqStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softRollingPinMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFeqSoil(on root: SCNNode) {
        if root.childNode(withName: "htFeqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFeqSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRollingPinMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFeqCloth(on root: SCNNode) {
        if root.childNode(withName: "htFeqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFeqCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRollingPinMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFeqBase(on root: SCNNode) {
        if root.childNode(withName: "htFeqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFeqBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRollingPinMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFeqShadow(on root: SCNNode) {
        if root.childNode(withName: "htFeqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFeqShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRollingPinMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRollingPinMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
