import SceneKit
import UIKit

/// Soft HT SoftPastureBridgeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPastureBridgeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHAABlooms(on: root)
        addHAAStems(on: root)
        addHAALeaves(on: root)
        addHAABees(on: root)
        addHAADew(on: root)
        addHAAGrass(on: root)
        addHAAButterfly(on: root)
        addHAAStone(on: root)
        addHAASoil(on: root)
        addHAACloth(on: root)
        addHAABase(on: root)
        addHAAShadow(on: root)
        polishSoftPastureBridgeBarnMossCrestMaterials(on: root)
    }

    private static func addHAABlooms(on root: SCNNode) {
        if root.childNode(withName: "htHAABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAABlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softPastureBridgeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHAAStems(on root: SCNNode) {
        if root.childNode(withName: "htHAAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAAStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softPastureBridgeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHAALeaves(on root: SCNNode) {
        if root.childNode(withName: "htHAALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAALeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softPastureBridgeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHAABees(on root: SCNNode) {
        if root.childNode(withName: "htHAABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAABees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softPastureBridgeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHAADew(on root: SCNNode) {
        if root.childNode(withName: "htHAADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAADew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softPastureBridgeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHAAGrass(on root: SCNNode) {
        if root.childNode(withName: "htHAAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAAGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softPastureBridgeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHAAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHAAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAAButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softPastureBridgeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHAAStone(on root: SCNNode) {
        if root.childNode(withName: "htHAAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAAStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softPastureBridgeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHAASoil(on root: SCNNode) {
        if root.childNode(withName: "htHAASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAASoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPastureBridgeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHAACloth(on root: SCNNode) {
        if root.childNode(withName: "htHAACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAACloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPastureBridgeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHAABase(on root: SCNNode) {
        if root.childNode(withName: "htHAABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAABase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPastureBridgeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHAAShadow(on root: SCNNode) {
        if root.childNode(withName: "htHAAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAAShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPastureBridgeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPastureBridgeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
