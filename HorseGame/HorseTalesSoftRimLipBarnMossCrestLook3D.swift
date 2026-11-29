import SceneKit
import UIKit

/// Soft HT SoftRimLipBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRimLipBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKIABlooms(on: root)
        addKIAStems(on: root)
        addKIALeaves(on: root)
        addKIABees(on: root)
        addKIADew(on: root)
        addKIAGrass(on: root)
        addKIAButterfly(on: root)
        addKIAStone(on: root)
        addKIASoil(on: root)
        addKIACloth(on: root)
        addKIABase(on: root)
        addKIAShadow(on: root)
        polishSoftRimLipBarnMossCrestMaterials(on: root)
    }

    private static func addKIABlooms(on root: SCNNode) {
        if root.childNode(withName: "htKIABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIABlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softRimLipBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKIAStems(on root: SCNNode) {
        if root.childNode(withName: "htKIAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIAStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softRimLipBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKIALeaves(on root: SCNNode) {
        if root.childNode(withName: "htKIALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIALeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softRimLipBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKIABees(on root: SCNNode) {
        if root.childNode(withName: "htKIABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIABees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softRimLipBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKIADew(on root: SCNNode) {
        if root.childNode(withName: "htKIADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIADew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softRimLipBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKIAGrass(on root: SCNNode) {
        if root.childNode(withName: "htKIAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIAGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softRimLipBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKIAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKIAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIAButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softRimLipBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKIAStone(on root: SCNNode) {
        if root.childNode(withName: "htKIAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIAStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softRimLipBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKIASoil(on root: SCNNode) {
        if root.childNode(withName: "htKIASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIASoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRimLipBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKIACloth(on root: SCNNode) {
        if root.childNode(withName: "htKIACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIACloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRimLipBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKIABase(on root: SCNNode) {
        if root.childNode(withName: "htKIABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIABase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRimLipBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKIAShadow(on root: SCNNode) {
        if root.childNode(withName: "htKIAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIAShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRimLipBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRimLipBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
