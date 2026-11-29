import SceneKit
import UIKit

/// Soft HT SoftBenchSlatMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBenchSlatMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addVekBlooms(on: root)
        addVekStems(on: root)
        addVekLeaves(on: root)
        addVekBees(on: root)
        addVekDew(on: root)
        addVekGrass(on: root)
        addVekButterfly(on: root)
        addVekStone(on: root)
        addVekSoil(on: root)
        addVekCloth(on: root)
        addVekBase(on: root)
        addVekShadow(on: root)
        polishSoftBenchSlatMossCrestMaterials(on: root)
    }

    private static func addVekBlooms(on root: SCNNode) {
        if root.childNode(withName: "htVekBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVekBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBenchSlatMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVekStems(on root: SCNNode) {
        if root.childNode(withName: "htVekStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVekStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBenchSlatMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVekLeaves(on root: SCNNode) {
        if root.childNode(withName: "htVekLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVekLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBenchSlatMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addVekBees(on root: SCNNode) {
        if root.childNode(withName: "htVekBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVekBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBenchSlatMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVekDew(on root: SCNNode) {
        if root.childNode(withName: "htVekDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVekDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBenchSlatMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addVekGrass(on root: SCNNode) {
        if root.childNode(withName: "htVekGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVekGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBenchSlatMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addVekButterfly(on root: SCNNode) {
        if root.childNode(withName: "htVekButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVekButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBenchSlatMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVekStone(on root: SCNNode) {
        if root.childNode(withName: "htVekStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVekStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBenchSlatMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVekSoil(on root: SCNNode) {
        if root.childNode(withName: "htVekSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVekSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBenchSlatMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVekCloth(on root: SCNNode) {
        if root.childNode(withName: "htVekCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVekCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBenchSlatMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVekBase(on root: SCNNode) {
        if root.childNode(withName: "htVekBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVekBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBenchSlatMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVekShadow(on root: SCNNode) {
        if root.childNode(withName: "htVekShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVekShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBenchSlatMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBenchSlatMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
