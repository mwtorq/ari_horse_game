import SceneKit
import UIKit

/// Soft HT SoftSchoolingConeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSchoolingConeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addYbfBlooms(on: root)
        addYbfStems(on: root)
        addYbfLeaves(on: root)
        addYbfBees(on: root)
        addYbfDew(on: root)
        addYbfGrass(on: root)
        addYbfButterfly(on: root)
        addYbfStone(on: root)
        addYbfSoil(on: root)
        addYbfCloth(on: root)
        addYbfBase(on: root)
        addYbfShadow(on: root)
        polishSoftSchoolingConeMossCrestMaterials(on: root)
    }

    private static func addYbfBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYbfBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbfBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSchoolingConeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYbfStems(on root: SCNNode) {
        if root.childNode(withName: "htYbfStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbfStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSchoolingConeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYbfLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYbfLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbfLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSchoolingConeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYbfBees(on root: SCNNode) {
        if root.childNode(withName: "htYbfBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbfBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSchoolingConeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYbfDew(on root: SCNNode) {
        if root.childNode(withName: "htYbfDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbfDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSchoolingConeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYbfGrass(on root: SCNNode) {
        if root.childNode(withName: "htYbfGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbfGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSchoolingConeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYbfButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYbfButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbfButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSchoolingConeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYbfStone(on root: SCNNode) {
        if root.childNode(withName: "htYbfStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbfStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSchoolingConeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYbfSoil(on root: SCNNode) {
        if root.childNode(withName: "htYbfSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbfSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSchoolingConeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYbfCloth(on root: SCNNode) {
        if root.childNode(withName: "htYbfCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbfCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSchoolingConeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYbfBase(on root: SCNNode) {
        if root.childNode(withName: "htYbfBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbfBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSchoolingConeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYbfShadow(on root: SCNNode) {
        if root.childNode(withName: "htYbfShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbfShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSchoolingConeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSchoolingConeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
