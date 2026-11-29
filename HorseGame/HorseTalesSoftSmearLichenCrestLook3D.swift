import SceneKit
import UIKit

/// Soft HT SoftSmearLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSmearLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSmeBlooms(on: root)
        addSmeStems(on: root)
        addSmeLeaves(on: root)
        addSmeBees(on: root)
        addSmeDew(on: root)
        addSmeGrass(on: root)
        addSmeButterfly(on: root)
        addSmeStone(on: root)
        addSmeSoil(on: root)
        addSmeCloth(on: root)
        addSmeBase(on: root)
        addSmeShadow(on: root)
        polishSoftSmearLichenCrestMaterials(on: root)
    }

    private static func addSmeBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSmeBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmeBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSmearLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSmeStems(on root: SCNNode) {
        if root.childNode(withName: "htSmeStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmeStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSmearLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSmeLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSmeLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmeLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSmearLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSmeBees(on root: SCNNode) {
        if root.childNode(withName: "htSmeBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmeBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSmearLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSmeDew(on root: SCNNode) {
        if root.childNode(withName: "htSmeDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmeDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSmearLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSmeGrass(on root: SCNNode) {
        if root.childNode(withName: "htSmeGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmeGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSmearLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSmeButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSmeButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmeButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSmearLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSmeStone(on root: SCNNode) {
        if root.childNode(withName: "htSmeStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmeStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSmearLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSmeSoil(on root: SCNNode) {
        if root.childNode(withName: "htSmeSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmeSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSmearLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSmeCloth(on root: SCNNode) {
        if root.childNode(withName: "htSmeCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmeCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSmearLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSmeBase(on root: SCNNode) {
        if root.childNode(withName: "htSmeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmeBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSmearLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSmeShadow(on root: SCNNode) {
        if root.childNode(withName: "htSmeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmeShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSmearLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSmearLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
