import SceneKit
import UIKit

/// Soft HT SoftCrowRoostMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrowRoostMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMwqBlooms(on: root)
        addMwqStems(on: root)
        addMwqLeaves(on: root)
        addMwqBees(on: root)
        addMwqDew(on: root)
        addMwqGrass(on: root)
        addMwqButterfly(on: root)
        addMwqStone(on: root)
        addMwqSoil(on: root)
        addMwqCloth(on: root)
        addMwqBase(on: root)
        addMwqShadow(on: root)
        polishSoftCrowRoostMossCrestMaterials(on: root)
    }

    private static func addMwqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMwqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwqBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrowRoostMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMwqStems(on root: SCNNode) {
        if root.childNode(withName: "htMwqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwqStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrowRoostMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMwqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMwqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwqLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrowRoostMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMwqBees(on root: SCNNode) {
        if root.childNode(withName: "htMwqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwqBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrowRoostMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMwqDew(on root: SCNNode) {
        if root.childNode(withName: "htMwqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwqDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrowRoostMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMwqGrass(on root: SCNNode) {
        if root.childNode(withName: "htMwqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwqGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrowRoostMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMwqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMwqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwqButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrowRoostMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMwqStone(on root: SCNNode) {
        if root.childNode(withName: "htMwqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwqStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrowRoostMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMwqSoil(on root: SCNNode) {
        if root.childNode(withName: "htMwqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwqSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCrowRoostMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMwqCloth(on root: SCNNode) {
        if root.childNode(withName: "htMwqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwqCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCrowRoostMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMwqBase(on root: SCNNode) {
        if root.childNode(withName: "htMwqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwqBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCrowRoostMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMwqShadow(on root: SCNNode) {
        if root.childNode(withName: "htMwqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwqShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCrowRoostMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrowRoostMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
