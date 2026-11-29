import SceneKit
import UIKit

/// Soft HT SoftStiffClubCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStiffClubCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addVapBlooms(on: root)
        addVapStems(on: root)
        addVapLeaves(on: root)
        addVapBees(on: root)
        addVapDew(on: root)
        addVapGrass(on: root)
        addVapButterfly(on: root)
        addVapStone(on: root)
        addVapSoil(on: root)
        addVapCloth(on: root)
        addVapBase(on: root)
        addVapShadow(on: root)
        polishSoftStiffClubCrestMaterials(on: root)
    }

    private static func addVapBlooms(on root: SCNNode) {
        if root.childNode(withName: "htVapBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVapBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStiffClubCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVapStems(on root: SCNNode) {
        if root.childNode(withName: "htVapStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVapStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStiffClubCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVapLeaves(on root: SCNNode) {
        if root.childNode(withName: "htVapLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVapLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStiffClubCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addVapBees(on root: SCNNode) {
        if root.childNode(withName: "htVapBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVapBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStiffClubCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVapDew(on root: SCNNode) {
        if root.childNode(withName: "htVapDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVapDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStiffClubCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addVapGrass(on root: SCNNode) {
        if root.childNode(withName: "htVapGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVapGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStiffClubCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addVapButterfly(on root: SCNNode) {
        if root.childNode(withName: "htVapButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVapButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStiffClubCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVapStone(on root: SCNNode) {
        if root.childNode(withName: "htVapStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVapStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStiffClubCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVapSoil(on root: SCNNode) {
        if root.childNode(withName: "htVapSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVapSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStiffClubCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVapCloth(on root: SCNNode) {
        if root.childNode(withName: "htVapCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVapCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStiffClubCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVapBase(on root: SCNNode) {
        if root.childNode(withName: "htVapBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVapBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStiffClubCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVapShadow(on root: SCNNode) {
        if root.childNode(withName: "htVapShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVapShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStiffClubCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStiffClubCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
