import SceneKit
import UIKit

/// Soft HT SoftShieldLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShieldLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addShdBlooms(on: root)
        addShdStems(on: root)
        addShdLeaves(on: root)
        addShdBees(on: root)
        addShdDew(on: root)
        addShdGrass(on: root)
        addShdButterfly(on: root)
        addShdStone(on: root)
        addShdSoil(on: root)
        addShdCloth(on: root)
        addShdBase(on: root)
        addShdShadow(on: root)
        polishSoftShieldLichenCrestMaterials(on: root)
    }

    private static func addShdBlooms(on root: SCNNode) {
        if root.childNode(withName: "htShdBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShdBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softShieldLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addShdStems(on root: SCNNode) {
        if root.childNode(withName: "htShdStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShdStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softShieldLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addShdLeaves(on root: SCNNode) {
        if root.childNode(withName: "htShdLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShdLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softShieldLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addShdBees(on root: SCNNode) {
        if root.childNode(withName: "htShdBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShdBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softShieldLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addShdDew(on root: SCNNode) {
        if root.childNode(withName: "htShdDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShdDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softShieldLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addShdGrass(on root: SCNNode) {
        if root.childNode(withName: "htShdGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShdGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softShieldLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addShdButterfly(on root: SCNNode) {
        if root.childNode(withName: "htShdButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShdButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softShieldLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addShdStone(on root: SCNNode) {
        if root.childNode(withName: "htShdStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShdStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softShieldLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addShdSoil(on root: SCNNode) {
        if root.childNode(withName: "htShdSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShdSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShieldLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addShdCloth(on root: SCNNode) {
        if root.childNode(withName: "htShdCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShdCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShieldLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addShdBase(on root: SCNNode) {
        if root.childNode(withName: "htShdBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShdBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShieldLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addShdShadow(on root: SCNNode) {
        if root.childNode(withName: "htShdShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShdShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShieldLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShieldLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
