import SceneKit
import UIKit

/// Soft HT SoftRosettePinMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRosettePinMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPbfBlooms(on: root)
        addPbfStems(on: root)
        addPbfLeaves(on: root)
        addPbfBees(on: root)
        addPbfDew(on: root)
        addPbfGrass(on: root)
        addPbfButterfly(on: root)
        addPbfStone(on: root)
        addPbfSoil(on: root)
        addPbfCloth(on: root)
        addPbfBase(on: root)
        addPbfShadow(on: root)
        polishSoftRosettePinMossCrestMaterials(on: root)
    }

    private static func addPbfBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPbfBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbfBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softRosettePinMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPbfStems(on root: SCNNode) {
        if root.childNode(withName: "htPbfStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbfStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softRosettePinMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPbfLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPbfLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbfLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softRosettePinMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPbfBees(on root: SCNNode) {
        if root.childNode(withName: "htPbfBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbfBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softRosettePinMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPbfDew(on root: SCNNode) {
        if root.childNode(withName: "htPbfDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbfDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softRosettePinMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPbfGrass(on root: SCNNode) {
        if root.childNode(withName: "htPbfGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbfGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softRosettePinMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPbfButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPbfButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbfButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softRosettePinMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPbfStone(on root: SCNNode) {
        if root.childNode(withName: "htPbfStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbfStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softRosettePinMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPbfSoil(on root: SCNNode) {
        if root.childNode(withName: "htPbfSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbfSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRosettePinMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPbfCloth(on root: SCNNode) {
        if root.childNode(withName: "htPbfCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbfCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRosettePinMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPbfBase(on root: SCNNode) {
        if root.childNode(withName: "htPbfBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbfBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRosettePinMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPbfShadow(on root: SCNNode) {
        if root.childNode(withName: "htPbfShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbfShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRosettePinMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRosettePinMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
