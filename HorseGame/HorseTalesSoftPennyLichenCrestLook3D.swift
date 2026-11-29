import SceneKit
import UIKit

/// Soft HT SoftPennyLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPennyLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPetBlooms(on: root)
        addPetStems(on: root)
        addPetLeaves(on: root)
        addPetBees(on: root)
        addPetDew(on: root)
        addPetGrass(on: root)
        addPetButterfly(on: root)
        addPetStone(on: root)
        addPetSoil(on: root)
        addPetCloth(on: root)
        addPetBase(on: root)
        addPetShadow(on: root)
        polishSoftPennyLichenCrestMaterials(on: root)
    }

    private static func addPetBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPetBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPetBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPennyLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPetStems(on root: SCNNode) {
        if root.childNode(withName: "htPetStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPetStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPennyLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPetLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPetLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPetLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPennyLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPetBees(on root: SCNNode) {
        if root.childNode(withName: "htPetBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPetBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPennyLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPetDew(on root: SCNNode) {
        if root.childNode(withName: "htPetDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPetDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPennyLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPetGrass(on root: SCNNode) {
        if root.childNode(withName: "htPetGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPetGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPennyLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPetButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPetButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPetButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPennyLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPetStone(on root: SCNNode) {
        if root.childNode(withName: "htPetStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPetStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPennyLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPetSoil(on root: SCNNode) {
        if root.childNode(withName: "htPetSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPetSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPennyLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPetCloth(on root: SCNNode) {
        if root.childNode(withName: "htPetCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPetCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPennyLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPetBase(on root: SCNNode) {
        if root.childNode(withName: "htPetBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPetBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPennyLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPetShadow(on root: SCNNode) {
        if root.childNode(withName: "htPetShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPetShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPennyLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPennyLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
