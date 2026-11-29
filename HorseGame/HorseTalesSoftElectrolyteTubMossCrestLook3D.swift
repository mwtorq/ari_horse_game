import SceneKit
import UIKit

/// Soft HT SoftElectrolyteTubMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftElectrolyteTubMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFPZBlooms(on: root)
        addFPZStems(on: root)
        addFPZLeaves(on: root)
        addFPZBees(on: root)
        addFPZDew(on: root)
        addFPZGrass(on: root)
        addFPZButterfly(on: root)
        addFPZStone(on: root)
        addFPZSoil(on: root)
        addFPZCloth(on: root)
        addFPZBase(on: root)
        addFPZShadow(on: root)
        polishSoftElectrolyteTubMossCrestMaterials(on: root)
    }

    private static func addFPZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFPZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPZBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softElectrolyteTubMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPZStems(on root: SCNNode) {
        if root.childNode(withName: "htFPZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPZStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softElectrolyteTubMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFPZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFPZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPZLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softElectrolyteTubMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFPZBees(on root: SCNNode) {
        if root.childNode(withName: "htFPZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPZBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softElectrolyteTubMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPZDew(on root: SCNNode) {
        if root.childNode(withName: "htFPZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPZDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softElectrolyteTubMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFPZGrass(on root: SCNNode) {
        if root.childNode(withName: "htFPZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPZGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softElectrolyteTubMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFPZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFPZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPZButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softElectrolyteTubMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPZStone(on root: SCNNode) {
        if root.childNode(withName: "htFPZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPZStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softElectrolyteTubMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFPZSoil(on root: SCNNode) {
        if root.childNode(withName: "htFPZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPZSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softElectrolyteTubMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPZCloth(on root: SCNNode) {
        if root.childNode(withName: "htFPZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPZCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softElectrolyteTubMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPZBase(on root: SCNNode) {
        if root.childNode(withName: "htFPZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPZBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softElectrolyteTubMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPZShadow(on root: SCNNode) {
        if root.childNode(withName: "htFPZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPZShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softElectrolyteTubMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftElectrolyteTubMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
