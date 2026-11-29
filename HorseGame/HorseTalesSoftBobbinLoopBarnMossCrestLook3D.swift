import SceneKit
import UIKit

/// Soft HT SoftBobbinLoopBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBobbinLoopBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKENBlooms(on: root)
        addKENStems(on: root)
        addKENLeaves(on: root)
        addKENBees(on: root)
        addKENDew(on: root)
        addKENGrass(on: root)
        addKENButterfly(on: root)
        addKENStone(on: root)
        addKENSoil(on: root)
        addKENCloth(on: root)
        addKENBase(on: root)
        addKENShadow(on: root)
        polishSoftBobbinLoopBarnMossCrestMaterials(on: root)
    }

    private static func addKENBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKENBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKENBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBobbinLoopBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKENStems(on root: SCNNode) {
        if root.childNode(withName: "htKENStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKENStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBobbinLoopBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKENLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKENLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKENLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBobbinLoopBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKENBees(on root: SCNNode) {
        if root.childNode(withName: "htKENBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKENBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBobbinLoopBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKENDew(on root: SCNNode) {
        if root.childNode(withName: "htKENDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKENDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBobbinLoopBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKENGrass(on root: SCNNode) {
        if root.childNode(withName: "htKENGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKENGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBobbinLoopBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKENButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKENButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKENButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBobbinLoopBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKENStone(on root: SCNNode) {
        if root.childNode(withName: "htKENStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKENStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBobbinLoopBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKENSoil(on root: SCNNode) {
        if root.childNode(withName: "htKENSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKENSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBobbinLoopBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKENCloth(on root: SCNNode) {
        if root.childNode(withName: "htKENCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKENCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBobbinLoopBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKENBase(on root: SCNNode) {
        if root.childNode(withName: "htKENBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKENBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBobbinLoopBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKENShadow(on root: SCNNode) {
        if root.childNode(withName: "htKENShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKENShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBobbinLoopBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBobbinLoopBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
