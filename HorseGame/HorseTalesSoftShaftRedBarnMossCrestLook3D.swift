import SceneKit
import UIKit

/// Soft HT SoftShaftRedBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShaftRedBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKGABlooms(on: root)
        addKGAStems(on: root)
        addKGALeaves(on: root)
        addKGABees(on: root)
        addKGADew(on: root)
        addKGAGrass(on: root)
        addKGAButterfly(on: root)
        addKGAStone(on: root)
        addKGASoil(on: root)
        addKGACloth(on: root)
        addKGABase(on: root)
        addKGAShadow(on: root)
        polishSoftShaftRedBarnMossCrestMaterials(on: root)
    }

    private static func addKGABlooms(on root: SCNNode) {
        if root.childNode(withName: "htKGABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGABlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softShaftRedBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGAStems(on root: SCNNode) {
        if root.childNode(withName: "htKGAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGAStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softShaftRedBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKGALeaves(on root: SCNNode) {
        if root.childNode(withName: "htKGALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGALeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softShaftRedBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKGABees(on root: SCNNode) {
        if root.childNode(withName: "htKGABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGABees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softShaftRedBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGADew(on root: SCNNode) {
        if root.childNode(withName: "htKGADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGADew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softShaftRedBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKGAGrass(on root: SCNNode) {
        if root.childNode(withName: "htKGAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGAGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softShaftRedBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKGAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKGAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGAButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softShaftRedBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGAStone(on root: SCNNode) {
        if root.childNode(withName: "htKGAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGAStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softShaftRedBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKGASoil(on root: SCNNode) {
        if root.childNode(withName: "htKGASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGASoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShaftRedBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGACloth(on root: SCNNode) {
        if root.childNode(withName: "htKGACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGACloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShaftRedBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGABase(on root: SCNNode) {
        if root.childNode(withName: "htKGABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGABase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShaftRedBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGAShadow(on root: SCNNode) {
        if root.childNode(withName: "htKGAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGAShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShaftRedBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShaftRedBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
