import SceneKit
import UIKit

/// Soft HT SoftLidRimBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLidRimBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKARBlooms(on: root)
        addKARStems(on: root)
        addKARLeaves(on: root)
        addKARBees(on: root)
        addKARDew(on: root)
        addKARGrass(on: root)
        addKARButterfly(on: root)
        addKARStone(on: root)
        addKARSoil(on: root)
        addKARCloth(on: root)
        addKARBase(on: root)
        addKARShadow(on: root)
        polishSoftLidRimBarnMossCrestMaterials(on: root)
    }

    private static func addKARBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKARBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKARBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softLidRimBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKARStems(on root: SCNNode) {
        if root.childNode(withName: "htKARStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKARStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softLidRimBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKARLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKARLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKARLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softLidRimBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKARBees(on root: SCNNode) {
        if root.childNode(withName: "htKARBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKARBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softLidRimBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKARDew(on root: SCNNode) {
        if root.childNode(withName: "htKARDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKARDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softLidRimBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKARGrass(on root: SCNNode) {
        if root.childNode(withName: "htKARGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKARGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softLidRimBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKARButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKARButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKARButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softLidRimBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKARStone(on root: SCNNode) {
        if root.childNode(withName: "htKARStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKARStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softLidRimBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKARSoil(on root: SCNNode) {
        if root.childNode(withName: "htKARSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKARSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLidRimBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKARCloth(on root: SCNNode) {
        if root.childNode(withName: "htKARCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKARCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLidRimBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKARBase(on root: SCNNode) {
        if root.childNode(withName: "htKARBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKARBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLidRimBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKARShadow(on root: SCNNode) {
        if root.childNode(withName: "htKARShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKARShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLidRimBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLidRimBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
