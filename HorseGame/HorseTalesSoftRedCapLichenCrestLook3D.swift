import SceneKit
import UIKit

/// Soft HT SoftRedCapLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRedCapLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRddBlooms(on: root)
        addRddStems(on: root)
        addRddLeaves(on: root)
        addRddBees(on: root)
        addRddDew(on: root)
        addRddGrass(on: root)
        addRddButterfly(on: root)
        addRddStone(on: root)
        addRddSoil(on: root)
        addRddCloth(on: root)
        addRddBase(on: root)
        addRddShadow(on: root)
        polishSoftRedCapLichenCrestMaterials(on: root)
    }

    private static func addRddBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRddBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRddBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softRedCapLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRddStems(on root: SCNNode) {
        if root.childNode(withName: "htRddStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRddStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softRedCapLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRddLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRddLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRddLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softRedCapLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRddBees(on root: SCNNode) {
        if root.childNode(withName: "htRddBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRddBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softRedCapLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRddDew(on root: SCNNode) {
        if root.childNode(withName: "htRddDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRddDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softRedCapLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRddGrass(on root: SCNNode) {
        if root.childNode(withName: "htRddGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRddGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softRedCapLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRddButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRddButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRddButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softRedCapLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRddStone(on root: SCNNode) {
        if root.childNode(withName: "htRddStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRddStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softRedCapLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRddSoil(on root: SCNNode) {
        if root.childNode(withName: "htRddSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRddSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRedCapLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRddCloth(on root: SCNNode) {
        if root.childNode(withName: "htRddCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRddCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRedCapLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRddBase(on root: SCNNode) {
        if root.childNode(withName: "htRddBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRddBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRedCapLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRddShadow(on root: SCNNode) {
        if root.childNode(withName: "htRddShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRddShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRedCapLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRedCapLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
