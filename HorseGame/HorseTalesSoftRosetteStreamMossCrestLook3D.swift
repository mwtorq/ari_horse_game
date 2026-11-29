import SceneKit
import UIKit

/// Soft HT SoftRosetteStreamMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRosetteStreamMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addISGBlooms(on: root)
        addISGStems(on: root)
        addISGLeaves(on: root)
        addISGBees(on: root)
        addISGDew(on: root)
        addISGGrass(on: root)
        addISGButterfly(on: root)
        addISGStone(on: root)
        addISGSoil(on: root)
        addISGCloth(on: root)
        addISGBase(on: root)
        addISGShadow(on: root)
        polishSoftRosetteStreamMossCrestMaterials(on: root)
    }

    private static func addISGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htISGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISGBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRosetteStreamMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISGStems(on root: SCNNode) {
        if root.childNode(withName: "htISGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISGStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRosetteStreamMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addISGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htISGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISGLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRosetteStreamMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addISGBees(on root: SCNNode) {
        if root.childNode(withName: "htISGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISGBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRosetteStreamMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISGDew(on root: SCNNode) {
        if root.childNode(withName: "htISGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISGDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRosetteStreamMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addISGGrass(on root: SCNNode) {
        if root.childNode(withName: "htISGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISGGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRosetteStreamMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addISGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htISGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISGButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRosetteStreamMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISGStone(on root: SCNNode) {
        if root.childNode(withName: "htISGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISGStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRosetteStreamMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addISGSoil(on root: SCNNode) {
        if root.childNode(withName: "htISGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISGSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRosetteStreamMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISGCloth(on root: SCNNode) {
        if root.childNode(withName: "htISGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISGCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRosetteStreamMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISGBase(on root: SCNNode) {
        if root.childNode(withName: "htISGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISGBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRosetteStreamMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISGShadow(on root: SCNNode) {
        if root.childNode(withName: "htISGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISGShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRosetteStreamMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRosetteStreamMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
