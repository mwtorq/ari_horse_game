import SceneKit
import UIKit

/// Soft HT SoftLinchPinMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLinchPinMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCQMBlooms(on: root)
        addCQMStems(on: root)
        addCQMLeaves(on: root)
        addCQMBees(on: root)
        addCQMDew(on: root)
        addCQMGrass(on: root)
        addCQMButterfly(on: root)
        addCQMStone(on: root)
        addCQMSoil(on: root)
        addCQMCloth(on: root)
        addCQMBase(on: root)
        addCQMShadow(on: root)
        polishSoftLinchPinMossCrestMaterials(on: root)
    }

    private static func addCQMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCQMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQMBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softLinchPinMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQMStems(on root: SCNNode) {
        if root.childNode(withName: "htCQMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQMStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softLinchPinMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCQMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCQMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQMLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softLinchPinMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCQMBees(on root: SCNNode) {
        if root.childNode(withName: "htCQMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQMBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softLinchPinMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQMDew(on root: SCNNode) {
        if root.childNode(withName: "htCQMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQMDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softLinchPinMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCQMGrass(on root: SCNNode) {
        if root.childNode(withName: "htCQMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQMGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softLinchPinMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCQMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCQMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQMButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softLinchPinMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQMStone(on root: SCNNode) {
        if root.childNode(withName: "htCQMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQMStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softLinchPinMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCQMSoil(on root: SCNNode) {
        if root.childNode(withName: "htCQMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQMSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLinchPinMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQMCloth(on root: SCNNode) {
        if root.childNode(withName: "htCQMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQMCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLinchPinMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQMBase(on root: SCNNode) {
        if root.childNode(withName: "htCQMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQMBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLinchPinMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQMShadow(on root: SCNNode) {
        if root.childNode(withName: "htCQMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQMShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLinchPinMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLinchPinMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
