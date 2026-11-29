import SceneKit
import UIKit

/// Soft HT SoftMarjoramMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMarjoramMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addYekBlooms(on: root)
        addYekStems(on: root)
        addYekLeaves(on: root)
        addYekBees(on: root)
        addYekDew(on: root)
        addYekGrass(on: root)
        addYekButterfly(on: root)
        addYekStone(on: root)
        addYekSoil(on: root)
        addYekCloth(on: root)
        addYekBase(on: root)
        addYekShadow(on: root)
        polishSoftMarjoramMossCrestMaterials(on: root)
    }

    private static func addYekBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYekBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYekBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softMarjoramMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYekStems(on root: SCNNode) {
        if root.childNode(withName: "htYekStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYekStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softMarjoramMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYekLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYekLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYekLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softMarjoramMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYekBees(on root: SCNNode) {
        if root.childNode(withName: "htYekBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYekBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softMarjoramMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYekDew(on root: SCNNode) {
        if root.childNode(withName: "htYekDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYekDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softMarjoramMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYekGrass(on root: SCNNode) {
        if root.childNode(withName: "htYekGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYekGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softMarjoramMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYekButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYekButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYekButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softMarjoramMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYekStone(on root: SCNNode) {
        if root.childNode(withName: "htYekStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYekStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softMarjoramMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYekSoil(on root: SCNNode) {
        if root.childNode(withName: "htYekSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYekSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMarjoramMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYekCloth(on root: SCNNode) {
        if root.childNode(withName: "htYekCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYekCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMarjoramMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYekBase(on root: SCNNode) {
        if root.childNode(withName: "htYekBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYekBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMarjoramMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYekShadow(on root: SCNNode) {
        if root.childNode(withName: "htYekShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYekShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMarjoramMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMarjoramMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
