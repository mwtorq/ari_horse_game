import SceneKit
import UIKit

/// Soft HT SoftShaftHangerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShaftHangerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKGPBlooms(on: root)
        addKGPStems(on: root)
        addKGPLeaves(on: root)
        addKGPBees(on: root)
        addKGPDew(on: root)
        addKGPGrass(on: root)
        addKGPButterfly(on: root)
        addKGPStone(on: root)
        addKGPSoil(on: root)
        addKGPCloth(on: root)
        addKGPBase(on: root)
        addKGPShadow(on: root)
        polishSoftShaftHangerMossCrestMaterials(on: root)
    }

    private static func addKGPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKGPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGPBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softShaftHangerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGPStems(on root: SCNNode) {
        if root.childNode(withName: "htKGPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGPStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softShaftHangerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKGPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKGPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGPLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softShaftHangerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKGPBees(on root: SCNNode) {
        if root.childNode(withName: "htKGPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGPBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softShaftHangerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGPDew(on root: SCNNode) {
        if root.childNode(withName: "htKGPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGPDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softShaftHangerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKGPGrass(on root: SCNNode) {
        if root.childNode(withName: "htKGPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGPGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softShaftHangerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKGPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKGPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGPButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softShaftHangerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGPStone(on root: SCNNode) {
        if root.childNode(withName: "htKGPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGPStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softShaftHangerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKGPSoil(on root: SCNNode) {
        if root.childNode(withName: "htKGPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGPSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softShaftHangerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGPCloth(on root: SCNNode) {
        if root.childNode(withName: "htKGPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGPCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softShaftHangerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGPBase(on root: SCNNode) {
        if root.childNode(withName: "htKGPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGPBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softShaftHangerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGPShadow(on root: SCNNode) {
        if root.childNode(withName: "htKGPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGPShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softShaftHangerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShaftHangerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
