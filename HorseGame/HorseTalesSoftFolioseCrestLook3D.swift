import SceneKit
import UIKit

/// Soft HT SoftFolioseCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFolioseCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFomBlooms(on: root)
        addFomStems(on: root)
        addFomLeaves(on: root)
        addFomBees(on: root)
        addFomDew(on: root)
        addFomGrass(on: root)
        addFomButterfly(on: root)
        addFomStone(on: root)
        addFomSoil(on: root)
        addFomCloth(on: root)
        addFomBase(on: root)
        addFomShadow(on: root)
        polishSoftFolioseCrestMaterials(on: root)
    }

    private static func addFomBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFomBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFomBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softFolioseCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFomStems(on root: SCNNode) {
        if root.childNode(withName: "htFomStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFomStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softFolioseCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFomLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFomLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFomLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softFolioseCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFomBees(on root: SCNNode) {
        if root.childNode(withName: "htFomBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFomBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softFolioseCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFomDew(on root: SCNNode) {
        if root.childNode(withName: "htFomDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFomDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softFolioseCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFomGrass(on root: SCNNode) {
        if root.childNode(withName: "htFomGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFomGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softFolioseCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFomButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFomButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFomButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softFolioseCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFomStone(on root: SCNNode) {
        if root.childNode(withName: "htFomStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFomStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softFolioseCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFomSoil(on root: SCNNode) {
        if root.childNode(withName: "htFomSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFomSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFolioseCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFomCloth(on root: SCNNode) {
        if root.childNode(withName: "htFomCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFomCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFolioseCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFomBase(on root: SCNNode) {
        if root.childNode(withName: "htFomBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFomBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFolioseCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFomShadow(on root: SCNNode) {
        if root.childNode(withName: "htFomShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFomShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFolioseCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFolioseCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
