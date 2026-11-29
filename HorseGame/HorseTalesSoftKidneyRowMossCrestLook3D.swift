import SceneKit
import UIKit

/// Soft HT SoftKidneyRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKidneyRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addADNBlooms(on: root)
        addADNStems(on: root)
        addADNLeaves(on: root)
        addADNBees(on: root)
        addADNDew(on: root)
        addADNGrass(on: root)
        addADNButterfly(on: root)
        addADNStone(on: root)
        addADNSoil(on: root)
        addADNCloth(on: root)
        addADNBase(on: root)
        addADNShadow(on: root)
        polishSoftKidneyRowMossCrestMaterials(on: root)
    }

    private static func addADNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htADNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADNBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softKidneyRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADNStems(on root: SCNNode) {
        if root.childNode(withName: "htADNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADNStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softKidneyRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addADNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htADNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADNLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softKidneyRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addADNBees(on root: SCNNode) {
        if root.childNode(withName: "htADNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADNBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softKidneyRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADNDew(on root: SCNNode) {
        if root.childNode(withName: "htADNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADNDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softKidneyRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addADNGrass(on root: SCNNode) {
        if root.childNode(withName: "htADNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADNGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softKidneyRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addADNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htADNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADNButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softKidneyRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADNStone(on root: SCNNode) {
        if root.childNode(withName: "htADNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADNStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softKidneyRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addADNSoil(on root: SCNNode) {
        if root.childNode(withName: "htADNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADNSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softKidneyRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADNCloth(on root: SCNNode) {
        if root.childNode(withName: "htADNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADNCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softKidneyRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADNBase(on root: SCNNode) {
        if root.childNode(withName: "htADNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADNBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softKidneyRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADNShadow(on root: SCNNode) {
        if root.childNode(withName: "htADNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADNShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softKidneyRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKidneyRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
