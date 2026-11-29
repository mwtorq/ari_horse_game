import SceneKit
import UIKit

/// Soft HT SoftBobbinClockBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBobbinClockBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKECBlooms(on: root)
        addKECStems(on: root)
        addKECLeaves(on: root)
        addKECBees(on: root)
        addKECDew(on: root)
        addKECGrass(on: root)
        addKECButterfly(on: root)
        addKECStone(on: root)
        addKECSoil(on: root)
        addKECCloth(on: root)
        addKECBase(on: root)
        addKECShadow(on: root)
        polishSoftBobbinClockBarnMossCrestMaterials(on: root)
    }

    private static func addKECBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKECBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKECBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBobbinClockBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKECStems(on root: SCNNode) {
        if root.childNode(withName: "htKECStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKECStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBobbinClockBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKECLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKECLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKECLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBobbinClockBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKECBees(on root: SCNNode) {
        if root.childNode(withName: "htKECBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKECBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBobbinClockBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKECDew(on root: SCNNode) {
        if root.childNode(withName: "htKECDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKECDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBobbinClockBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKECGrass(on root: SCNNode) {
        if root.childNode(withName: "htKECGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKECGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBobbinClockBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKECButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKECButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKECButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBobbinClockBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKECStone(on root: SCNNode) {
        if root.childNode(withName: "htKECStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKECStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBobbinClockBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKECSoil(on root: SCNNode) {
        if root.childNode(withName: "htKECSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKECSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBobbinClockBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKECCloth(on root: SCNNode) {
        if root.childNode(withName: "htKECCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKECCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBobbinClockBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKECBase(on root: SCNNode) {
        if root.childNode(withName: "htKECBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKECBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBobbinClockBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKECShadow(on root: SCNNode) {
        if root.childNode(withName: "htKECShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKECShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBobbinClockBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBobbinClockBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
