import SceneKit
import UIKit

/// Soft HT SoftMedalLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMedalLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMedBlooms(on: root)
        addMedStems(on: root)
        addMedLeaves(on: root)
        addMedBees(on: root)
        addMedDew(on: root)
        addMedGrass(on: root)
        addMedButterfly(on: root)
        addMedStone(on: root)
        addMedSoil(on: root)
        addMedCloth(on: root)
        addMedBase(on: root)
        addMedShadow(on: root)
        polishSoftMedalLichenCrestMaterials(on: root)
    }

    private static func addMedBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMedBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMedBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMedalLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMedStems(on root: SCNNode) {
        if root.childNode(withName: "htMedStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMedStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMedalLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMedLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMedLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMedLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMedalLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMedBees(on root: SCNNode) {
        if root.childNode(withName: "htMedBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMedBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMedalLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMedDew(on root: SCNNode) {
        if root.childNode(withName: "htMedDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMedDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMedalLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMedGrass(on root: SCNNode) {
        if root.childNode(withName: "htMedGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMedGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMedalLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMedButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMedButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMedButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMedalLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMedStone(on root: SCNNode) {
        if root.childNode(withName: "htMedStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMedStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMedalLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMedSoil(on root: SCNNode) {
        if root.childNode(withName: "htMedSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMedSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMedalLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMedCloth(on root: SCNNode) {
        if root.childNode(withName: "htMedCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMedCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMedalLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMedBase(on root: SCNNode) {
        if root.childNode(withName: "htMedBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMedBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMedalLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMedShadow(on root: SCNNode) {
        if root.childNode(withName: "htMedShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMedShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMedalLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMedalLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
