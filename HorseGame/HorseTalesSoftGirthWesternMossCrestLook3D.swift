import SceneKit
import UIKit

/// Soft HT SoftGirthWesternMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGirthWesternMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHVLBlooms(on: root)
        addHVLStems(on: root)
        addHVLLeaves(on: root)
        addHVLBees(on: root)
        addHVLDew(on: root)
        addHVLGrass(on: root)
        addHVLButterfly(on: root)
        addHVLStone(on: root)
        addHVLSoil(on: root)
        addHVLCloth(on: root)
        addHVLBase(on: root)
        addHVLShadow(on: root)
        polishSoftGirthWesternMossCrestMaterials(on: root)
    }

    private static func addHVLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHVLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVLBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softGirthWesternMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVLStems(on root: SCNNode) {
        if root.childNode(withName: "htHVLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVLStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softGirthWesternMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHVLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHVLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVLLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softGirthWesternMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHVLBees(on root: SCNNode) {
        if root.childNode(withName: "htHVLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVLBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softGirthWesternMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVLDew(on root: SCNNode) {
        if root.childNode(withName: "htHVLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVLDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softGirthWesternMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHVLGrass(on root: SCNNode) {
        if root.childNode(withName: "htHVLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVLGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softGirthWesternMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHVLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHVLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVLButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softGirthWesternMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVLStone(on root: SCNNode) {
        if root.childNode(withName: "htHVLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVLStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softGirthWesternMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHVLSoil(on root: SCNNode) {
        if root.childNode(withName: "htHVLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVLSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGirthWesternMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVLCloth(on root: SCNNode) {
        if root.childNode(withName: "htHVLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVLCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGirthWesternMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVLBase(on root: SCNNode) {
        if root.childNode(withName: "htHVLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVLBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGirthWesternMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVLShadow(on root: SCNNode) {
        if root.childNode(withName: "htHVLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVLShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGirthWesternMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGirthWesternMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
