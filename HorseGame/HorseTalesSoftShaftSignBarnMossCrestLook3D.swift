import SceneKit
import UIKit

/// Soft HT SoftShaftSignBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShaftSignBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKGNBlooms(on: root)
        addKGNStems(on: root)
        addKGNLeaves(on: root)
        addKGNBees(on: root)
        addKGNDew(on: root)
        addKGNGrass(on: root)
        addKGNButterfly(on: root)
        addKGNStone(on: root)
        addKGNSoil(on: root)
        addKGNCloth(on: root)
        addKGNBase(on: root)
        addKGNShadow(on: root)
        polishSoftShaftSignBarnMossCrestMaterials(on: root)
    }

    private static func addKGNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKGNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGNBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softShaftSignBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGNStems(on root: SCNNode) {
        if root.childNode(withName: "htKGNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGNStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softShaftSignBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKGNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKGNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGNLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softShaftSignBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKGNBees(on root: SCNNode) {
        if root.childNode(withName: "htKGNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGNBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softShaftSignBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGNDew(on root: SCNNode) {
        if root.childNode(withName: "htKGNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGNDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softShaftSignBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKGNGrass(on root: SCNNode) {
        if root.childNode(withName: "htKGNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGNGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softShaftSignBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKGNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKGNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGNButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softShaftSignBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGNStone(on root: SCNNode) {
        if root.childNode(withName: "htKGNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGNStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softShaftSignBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKGNSoil(on root: SCNNode) {
        if root.childNode(withName: "htKGNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGNSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softShaftSignBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGNCloth(on root: SCNNode) {
        if root.childNode(withName: "htKGNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGNCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softShaftSignBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGNBase(on root: SCNNode) {
        if root.childNode(withName: "htKGNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGNBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softShaftSignBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGNShadow(on root: SCNNode) {
        if root.childNode(withName: "htKGNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGNShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softShaftSignBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShaftSignBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
