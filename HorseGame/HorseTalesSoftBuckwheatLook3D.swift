import SceneKit
import UIKit

/// Soft HT SoftBuckwheat accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBuckwheatLook3D {

    static func applyAll(on root: SCNNode) {
        addSbwBlooms(on: root)
        addSbwStems(on: root)
        addSbwLeaves(on: root)
        addSbwBees(on: root)
        addSbwDew(on: root)
        addSbwGrass(on: root)
        addSbwButterfly(on: root)
        addSbwStone(on: root)
        addSbwSoil(on: root)
        addSbwCloth(on: root)
        addSbwBase(on: root)
        addSbwShadow(on: root)
        polishSoftBuckwheatMaterials(on: root)
    }

    private static func addSbwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSbwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbwBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBuckwheatBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSbwStems(on root: SCNNode) {
        if root.childNode(withName: "htSbwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbwStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBuckwheatStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSbwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSbwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbwLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBuckwheatLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSbwBees(on root: SCNNode) {
        if root.childNode(withName: "htSbwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbwBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBuckwheatBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSbwDew(on root: SCNNode) {
        if root.childNode(withName: "htSbwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbwDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBuckwheatDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSbwGrass(on root: SCNNode) {
        if root.childNode(withName: "htSbwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbwGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBuckwheatGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSbwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSbwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbwButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBuckwheatButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSbwStone(on root: SCNNode) {
        if root.childNode(withName: "htSbwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbwStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBuckwheatStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSbwSoil(on root: SCNNode) {
        if root.childNode(withName: "htSbwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbwSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBuckwheatSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSbwCloth(on root: SCNNode) {
        if root.childNode(withName: "htSbwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbwCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBuckwheatCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSbwBase(on root: SCNNode) {
        if root.childNode(withName: "htSbwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbwBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBuckwheatBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSbwShadow(on root: SCNNode) {
        if root.childNode(withName: "htSbwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbwShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBuckwheatShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBuckwheatMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
