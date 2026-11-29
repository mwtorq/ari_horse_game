import SceneKit
import UIKit

/// Soft HT SoftAzaleaBedMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAzaleaBedMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addANZBlooms(on: root)
        addANZStems(on: root)
        addANZLeaves(on: root)
        addANZBees(on: root)
        addANZDew(on: root)
        addANZGrass(on: root)
        addANZButterfly(on: root)
        addANZStone(on: root)
        addANZSoil(on: root)
        addANZCloth(on: root)
        addANZBase(on: root)
        addANZShadow(on: root)
        polishSoftAzaleaBedMossCrestMaterials(on: root)
    }

    private static func addANZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htANZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANZBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softAzaleaBedMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANZStems(on root: SCNNode) {
        if root.childNode(withName: "htANZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANZStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softAzaleaBedMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addANZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htANZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANZLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softAzaleaBedMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addANZBees(on root: SCNNode) {
        if root.childNode(withName: "htANZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANZBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softAzaleaBedMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANZDew(on root: SCNNode) {
        if root.childNode(withName: "htANZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANZDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softAzaleaBedMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addANZGrass(on root: SCNNode) {
        if root.childNode(withName: "htANZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANZGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softAzaleaBedMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addANZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htANZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANZButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softAzaleaBedMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANZStone(on root: SCNNode) {
        if root.childNode(withName: "htANZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANZStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softAzaleaBedMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addANZSoil(on root: SCNNode) {
        if root.childNode(withName: "htANZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANZSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAzaleaBedMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANZCloth(on root: SCNNode) {
        if root.childNode(withName: "htANZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANZCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAzaleaBedMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANZBase(on root: SCNNode) {
        if root.childNode(withName: "htANZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANZBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAzaleaBedMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANZShadow(on root: SCNNode) {
        if root.childNode(withName: "htANZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANZShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAzaleaBedMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAzaleaBedMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
