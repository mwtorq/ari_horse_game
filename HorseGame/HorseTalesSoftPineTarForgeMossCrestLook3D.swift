import SceneKit
import UIKit

/// Soft HT SoftPineTarForgeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPineTarForgeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFAMBlooms(on: root)
        addFAMStems(on: root)
        addFAMLeaves(on: root)
        addFAMBees(on: root)
        addFAMDew(on: root)
        addFAMGrass(on: root)
        addFAMButterfly(on: root)
        addFAMStone(on: root)
        addFAMSoil(on: root)
        addFAMCloth(on: root)
        addFAMBase(on: root)
        addFAMShadow(on: root)
        polishSoftPineTarForgeMossCrestMaterials(on: root)
    }

    private static func addFAMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFAMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAMBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPineTarForgeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFAMStems(on root: SCNNode) {
        if root.childNode(withName: "htFAMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAMStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPineTarForgeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFAMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFAMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAMLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPineTarForgeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFAMBees(on root: SCNNode) {
        if root.childNode(withName: "htFAMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAMBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPineTarForgeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFAMDew(on root: SCNNode) {
        if root.childNode(withName: "htFAMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAMDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPineTarForgeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFAMGrass(on root: SCNNode) {
        if root.childNode(withName: "htFAMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAMGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPineTarForgeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFAMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFAMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAMButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPineTarForgeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFAMStone(on root: SCNNode) {
        if root.childNode(withName: "htFAMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAMStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPineTarForgeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFAMSoil(on root: SCNNode) {
        if root.childNode(withName: "htFAMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAMSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPineTarForgeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFAMCloth(on root: SCNNode) {
        if root.childNode(withName: "htFAMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAMCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPineTarForgeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFAMBase(on root: SCNNode) {
        if root.childNode(withName: "htFAMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAMBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPineTarForgeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFAMShadow(on root: SCNNode) {
        if root.childNode(withName: "htFAMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAMShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPineTarForgeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPineTarForgeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
