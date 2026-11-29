import SceneKit
import UIKit

/// Soft HT SoftElectricFenceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftElectricFenceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCNZBlooms(on: root)
        addCNZStems(on: root)
        addCNZLeaves(on: root)
        addCNZBees(on: root)
        addCNZDew(on: root)
        addCNZGrass(on: root)
        addCNZButterfly(on: root)
        addCNZStone(on: root)
        addCNZSoil(on: root)
        addCNZCloth(on: root)
        addCNZBase(on: root)
        addCNZShadow(on: root)
        polishSoftElectricFenceMossCrestMaterials(on: root)
    }

    private static func addCNZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCNZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNZBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softElectricFenceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNZStems(on root: SCNNode) {
        if root.childNode(withName: "htCNZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNZStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softElectricFenceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCNZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCNZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNZLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softElectricFenceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCNZBees(on root: SCNNode) {
        if root.childNode(withName: "htCNZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNZBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softElectricFenceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNZDew(on root: SCNNode) {
        if root.childNode(withName: "htCNZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNZDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softElectricFenceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCNZGrass(on root: SCNNode) {
        if root.childNode(withName: "htCNZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNZGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softElectricFenceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCNZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCNZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNZButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softElectricFenceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNZStone(on root: SCNNode) {
        if root.childNode(withName: "htCNZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNZStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softElectricFenceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCNZSoil(on root: SCNNode) {
        if root.childNode(withName: "htCNZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNZSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softElectricFenceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNZCloth(on root: SCNNode) {
        if root.childNode(withName: "htCNZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNZCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softElectricFenceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNZBase(on root: SCNNode) {
        if root.childNode(withName: "htCNZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNZBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softElectricFenceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNZShadow(on root: SCNNode) {
        if root.childNode(withName: "htCNZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNZShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softElectricFenceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftElectricFenceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
