import SceneKit
import UIKit

/// Soft HT SoftIceSheetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIceSheetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRsyBlooms(on: root)
        addRsyStems(on: root)
        addRsyLeaves(on: root)
        addRsyBees(on: root)
        addRsyDew(on: root)
        addRsyGrass(on: root)
        addRsyButterfly(on: root)
        addRsyStone(on: root)
        addRsySoil(on: root)
        addRsyCloth(on: root)
        addRsyBase(on: root)
        addRsyShadow(on: root)
        polishSoftIceSheetMossCrestMaterials(on: root)
    }

    private static func addRsyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRsyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRsyBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softIceSheetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRsyStems(on root: SCNNode) {
        if root.childNode(withName: "htRsyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRsyStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softIceSheetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRsyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRsyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRsyLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softIceSheetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRsyBees(on root: SCNNode) {
        if root.childNode(withName: "htRsyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRsyBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softIceSheetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRsyDew(on root: SCNNode) {
        if root.childNode(withName: "htRsyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRsyDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softIceSheetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRsyGrass(on root: SCNNode) {
        if root.childNode(withName: "htRsyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRsyGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softIceSheetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRsyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRsyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRsyButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softIceSheetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRsyStone(on root: SCNNode) {
        if root.childNode(withName: "htRsyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRsyStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softIceSheetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRsySoil(on root: SCNNode) {
        if root.childNode(withName: "htRsySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRsySoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softIceSheetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRsyCloth(on root: SCNNode) {
        if root.childNode(withName: "htRsyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRsyCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softIceSheetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRsyBase(on root: SCNNode) {
        if root.childNode(withName: "htRsyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRsyBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softIceSheetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRsyShadow(on root: SCNNode) {
        if root.childNode(withName: "htRsyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRsyShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softIceSheetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIceSheetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
