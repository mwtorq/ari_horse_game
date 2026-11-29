import SceneKit
import UIKit

/// Soft HT SoftNewtPoolMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNewtPoolMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGfpBlooms(on: root)
        addGfpStems(on: root)
        addGfpLeaves(on: root)
        addGfpBees(on: root)
        addGfpDew(on: root)
        addGfpGrass(on: root)
        addGfpButterfly(on: root)
        addGfpStone(on: root)
        addGfpSoil(on: root)
        addGfpCloth(on: root)
        addGfpBase(on: root)
        addGfpShadow(on: root)
        polishSoftNewtPoolMossCrestMaterials(on: root)
    }

    private static func addGfpBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGfpBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGfpBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softNewtPoolMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGfpStems(on root: SCNNode) {
        if root.childNode(withName: "htGfpStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGfpStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softNewtPoolMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGfpLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGfpLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGfpLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softNewtPoolMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGfpBees(on root: SCNNode) {
        if root.childNode(withName: "htGfpBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGfpBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softNewtPoolMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGfpDew(on root: SCNNode) {
        if root.childNode(withName: "htGfpDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGfpDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softNewtPoolMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGfpGrass(on root: SCNNode) {
        if root.childNode(withName: "htGfpGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGfpGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softNewtPoolMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGfpButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGfpButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGfpButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softNewtPoolMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGfpStone(on root: SCNNode) {
        if root.childNode(withName: "htGfpStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGfpStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softNewtPoolMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGfpSoil(on root: SCNNode) {
        if root.childNode(withName: "htGfpSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGfpSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNewtPoolMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGfpCloth(on root: SCNNode) {
        if root.childNode(withName: "htGfpCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGfpCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNewtPoolMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGfpBase(on root: SCNNode) {
        if root.childNode(withName: "htGfpBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGfpBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNewtPoolMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGfpShadow(on root: SCNNode) {
        if root.childNode(withName: "htGfpShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGfpShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNewtPoolMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNewtPoolMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
