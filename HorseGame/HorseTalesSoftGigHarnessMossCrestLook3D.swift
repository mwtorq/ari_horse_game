import SceneKit
import UIKit

/// Soft HT SoftGigHarnessMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGigHarnessMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBYZBlooms(on: root)
        addBYZStems(on: root)
        addBYZLeaves(on: root)
        addBYZBees(on: root)
        addBYZDew(on: root)
        addBYZGrass(on: root)
        addBYZButterfly(on: root)
        addBYZStone(on: root)
        addBYZSoil(on: root)
        addBYZCloth(on: root)
        addBYZBase(on: root)
        addBYZShadow(on: root)
        polishSoftGigHarnessMossCrestMaterials(on: root)
    }

    private static func addBYZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBYZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYZBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softGigHarnessMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYZStems(on root: SCNNode) {
        if root.childNode(withName: "htBYZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYZStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softGigHarnessMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBYZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBYZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYZLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softGigHarnessMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBYZBees(on root: SCNNode) {
        if root.childNode(withName: "htBYZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYZBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softGigHarnessMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYZDew(on root: SCNNode) {
        if root.childNode(withName: "htBYZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYZDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softGigHarnessMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBYZGrass(on root: SCNNode) {
        if root.childNode(withName: "htBYZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYZGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softGigHarnessMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBYZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBYZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYZButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softGigHarnessMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYZStone(on root: SCNNode) {
        if root.childNode(withName: "htBYZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYZStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softGigHarnessMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBYZSoil(on root: SCNNode) {
        if root.childNode(withName: "htBYZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYZSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGigHarnessMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYZCloth(on root: SCNNode) {
        if root.childNode(withName: "htBYZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYZCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGigHarnessMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYZBase(on root: SCNNode) {
        if root.childNode(withName: "htBYZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYZBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGigHarnessMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYZShadow(on root: SCNNode) {
        if root.childNode(withName: "htBYZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYZShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGigHarnessMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGigHarnessMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
