import SceneKit
import UIKit

/// Soft HT SoftBaeomycesCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBaeomycesCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAmiBlooms(on: root)
        addAmiStems(on: root)
        addAmiLeaves(on: root)
        addAmiBees(on: root)
        addAmiDew(on: root)
        addAmiGrass(on: root)
        addAmiButterfly(on: root)
        addAmiStone(on: root)
        addAmiSoil(on: root)
        addAmiCloth(on: root)
        addAmiBase(on: root)
        addAmiShadow(on: root)
        polishSoftBaeomycesCrestMaterials(on: root)
    }

    private static func addAmiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAmiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmiBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBaeomycesCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAmiStems(on root: SCNNode) {
        if root.childNode(withName: "htAmiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmiStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBaeomycesCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAmiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAmiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmiLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBaeomycesCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAmiBees(on root: SCNNode) {
        if root.childNode(withName: "htAmiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmiBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBaeomycesCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAmiDew(on root: SCNNode) {
        if root.childNode(withName: "htAmiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmiDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBaeomycesCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAmiGrass(on root: SCNNode) {
        if root.childNode(withName: "htAmiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmiGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBaeomycesCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAmiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAmiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmiButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBaeomycesCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAmiStone(on root: SCNNode) {
        if root.childNode(withName: "htAmiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmiStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBaeomycesCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAmiSoil(on root: SCNNode) {
        if root.childNode(withName: "htAmiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmiSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBaeomycesCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAmiCloth(on root: SCNNode) {
        if root.childNode(withName: "htAmiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmiCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBaeomycesCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAmiBase(on root: SCNNode) {
        if root.childNode(withName: "htAmiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmiBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBaeomycesCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAmiShadow(on root: SCNNode) {
        if root.childNode(withName: "htAmiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmiShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBaeomycesCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBaeomycesCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
