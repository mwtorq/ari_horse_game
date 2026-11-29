import SceneKit
import UIKit

/// Soft HT SoftGirthFitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGirthFitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHVXBlooms(on: root)
        addHVXStems(on: root)
        addHVXLeaves(on: root)
        addHVXBees(on: root)
        addHVXDew(on: root)
        addHVXGrass(on: root)
        addHVXButterfly(on: root)
        addHVXStone(on: root)
        addHVXSoil(on: root)
        addHVXCloth(on: root)
        addHVXBase(on: root)
        addHVXShadow(on: root)
        polishSoftGirthFitMossCrestMaterials(on: root)
    }

    private static func addHVXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHVXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVXBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGirthFitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVXStems(on root: SCNNode) {
        if root.childNode(withName: "htHVXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVXStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGirthFitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHVXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHVXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVXLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGirthFitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHVXBees(on root: SCNNode) {
        if root.childNode(withName: "htHVXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVXBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGirthFitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVXDew(on root: SCNNode) {
        if root.childNode(withName: "htHVXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVXDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGirthFitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHVXGrass(on root: SCNNode) {
        if root.childNode(withName: "htHVXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVXGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGirthFitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHVXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHVXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVXButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGirthFitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVXStone(on root: SCNNode) {
        if root.childNode(withName: "htHVXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVXStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGirthFitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHVXSoil(on root: SCNNode) {
        if root.childNode(withName: "htHVXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVXSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGirthFitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVXCloth(on root: SCNNode) {
        if root.childNode(withName: "htHVXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVXCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGirthFitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVXBase(on root: SCNNode) {
        if root.childNode(withName: "htHVXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVXBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGirthFitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVXShadow(on root: SCNNode) {
        if root.childNode(withName: "htHVXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVXShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGirthFitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGirthFitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
