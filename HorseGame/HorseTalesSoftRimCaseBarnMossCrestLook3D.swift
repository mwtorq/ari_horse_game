import SceneKit
import UIKit

/// Soft HT SoftRimCaseBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRimCaseBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKHYBlooms(on: root)
        addKHYStems(on: root)
        addKHYLeaves(on: root)
        addKHYBees(on: root)
        addKHYDew(on: root)
        addKHYGrass(on: root)
        addKHYButterfly(on: root)
        addKHYStone(on: root)
        addKHYSoil(on: root)
        addKHYCloth(on: root)
        addKHYBase(on: root)
        addKHYShadow(on: root)
        polishSoftRimCaseBarnMossCrestMaterials(on: root)
    }

    private static func addKHYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKHYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHYBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softRimCaseBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHYStems(on root: SCNNode) {
        if root.childNode(withName: "htKHYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHYStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softRimCaseBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKHYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKHYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHYLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softRimCaseBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKHYBees(on root: SCNNode) {
        if root.childNode(withName: "htKHYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHYBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softRimCaseBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHYDew(on root: SCNNode) {
        if root.childNode(withName: "htKHYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHYDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softRimCaseBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKHYGrass(on root: SCNNode) {
        if root.childNode(withName: "htKHYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHYGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softRimCaseBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKHYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKHYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHYButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softRimCaseBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHYStone(on root: SCNNode) {
        if root.childNode(withName: "htKHYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHYStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softRimCaseBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKHYSoil(on root: SCNNode) {
        if root.childNode(withName: "htKHYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHYSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRimCaseBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHYCloth(on root: SCNNode) {
        if root.childNode(withName: "htKHYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHYCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRimCaseBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHYBase(on root: SCNNode) {
        if root.childNode(withName: "htKHYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHYBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRimCaseBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHYShadow(on root: SCNNode) {
        if root.childNode(withName: "htKHYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHYShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRimCaseBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRimCaseBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
