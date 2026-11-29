import SceneKit
import UIKit

/// Soft HT SoftBobbinCaseBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBobbinCaseBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKEGBlooms(on: root)
        addKEGStems(on: root)
        addKEGLeaves(on: root)
        addKEGBees(on: root)
        addKEGDew(on: root)
        addKEGGrass(on: root)
        addKEGButterfly(on: root)
        addKEGStone(on: root)
        addKEGSoil(on: root)
        addKEGCloth(on: root)
        addKEGBase(on: root)
        addKEGShadow(on: root)
        polishSoftBobbinCaseBarnMossCrestMaterials(on: root)
    }

    private static func addKEGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKEGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEGBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBobbinCaseBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKEGStems(on root: SCNNode) {
        if root.childNode(withName: "htKEGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEGStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBobbinCaseBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKEGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKEGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEGLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBobbinCaseBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKEGBees(on root: SCNNode) {
        if root.childNode(withName: "htKEGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEGBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBobbinCaseBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKEGDew(on root: SCNNode) {
        if root.childNode(withName: "htKEGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEGDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBobbinCaseBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKEGGrass(on root: SCNNode) {
        if root.childNode(withName: "htKEGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEGGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBobbinCaseBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKEGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKEGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEGButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBobbinCaseBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKEGStone(on root: SCNNode) {
        if root.childNode(withName: "htKEGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEGStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBobbinCaseBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKEGSoil(on root: SCNNode) {
        if root.childNode(withName: "htKEGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEGSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBobbinCaseBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKEGCloth(on root: SCNNode) {
        if root.childNode(withName: "htKEGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEGCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBobbinCaseBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKEGBase(on root: SCNNode) {
        if root.childNode(withName: "htKEGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEGBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBobbinCaseBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKEGShadow(on root: SCNNode) {
        if root.childNode(withName: "htKEGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEGShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBobbinCaseBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBobbinCaseBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
