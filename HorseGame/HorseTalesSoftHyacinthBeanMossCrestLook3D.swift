import SceneKit
import UIKit

/// Soft HT SoftHyacinthBeanMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHyacinthBeanMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addACOBlooms(on: root)
        addACOStems(on: root)
        addACOLeaves(on: root)
        addACOBees(on: root)
        addACODew(on: root)
        addACOGrass(on: root)
        addACOButterfly(on: root)
        addACOStone(on: root)
        addACOSoil(on: root)
        addACOCloth(on: root)
        addACOBase(on: root)
        addACOShadow(on: root)
        polishSoftHyacinthBeanMossCrestMaterials(on: root)
    }

    private static func addACOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htACOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACOBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHyacinthBeanMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACOStems(on root: SCNNode) {
        if root.childNode(withName: "htACOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACOStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHyacinthBeanMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addACOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htACOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACOLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHyacinthBeanMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addACOBees(on root: SCNNode) {
        if root.childNode(withName: "htACOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACOBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHyacinthBeanMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACODew(on root: SCNNode) {
        if root.childNode(withName: "htACODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACODew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHyacinthBeanMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addACOGrass(on root: SCNNode) {
        if root.childNode(withName: "htACOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACOGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHyacinthBeanMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addACOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htACOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACOButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHyacinthBeanMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACOStone(on root: SCNNode) {
        if root.childNode(withName: "htACOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACOStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHyacinthBeanMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addACOSoil(on root: SCNNode) {
        if root.childNode(withName: "htACOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACOSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHyacinthBeanMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACOCloth(on root: SCNNode) {
        if root.childNode(withName: "htACOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACOCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHyacinthBeanMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACOBase(on root: SCNNode) {
        if root.childNode(withName: "htACOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACOBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHyacinthBeanMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACOShadow(on root: SCNNode) {
        if root.childNode(withName: "htACOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACOShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHyacinthBeanMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHyacinthBeanMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
