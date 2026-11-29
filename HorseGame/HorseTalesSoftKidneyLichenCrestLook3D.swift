import SceneKit
import UIKit

/// Soft HT SoftKidneyLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKidneyLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAskBlooms(on: root)
        addAskStems(on: root)
        addAskLeaves(on: root)
        addAskBees(on: root)
        addAskDew(on: root)
        addAskGrass(on: root)
        addAskButterfly(on: root)
        addAskStone(on: root)
        addAskSoil(on: root)
        addAskCloth(on: root)
        addAskBase(on: root)
        addAskShadow(on: root)
        polishSoftKidneyLichenCrestMaterials(on: root)
    }

    private static func addAskBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAskBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAskBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softKidneyLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAskStems(on root: SCNNode) {
        if root.childNode(withName: "htAskStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAskStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softKidneyLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAskLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAskLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAskLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softKidneyLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAskBees(on root: SCNNode) {
        if root.childNode(withName: "htAskBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAskBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softKidneyLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAskDew(on root: SCNNode) {
        if root.childNode(withName: "htAskDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAskDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softKidneyLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAskGrass(on root: SCNNode) {
        if root.childNode(withName: "htAskGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAskGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softKidneyLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAskButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAskButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAskButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softKidneyLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAskStone(on root: SCNNode) {
        if root.childNode(withName: "htAskStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAskStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softKidneyLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAskSoil(on root: SCNNode) {
        if root.childNode(withName: "htAskSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAskSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softKidneyLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAskCloth(on root: SCNNode) {
        if root.childNode(withName: "htAskCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAskCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softKidneyLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAskBase(on root: SCNNode) {
        if root.childNode(withName: "htAskBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAskBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softKidneyLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAskShadow(on root: SCNNode) {
        if root.childNode(withName: "htAskShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAskShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softKidneyLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKidneyLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
