import SceneKit
import UIKit

/// Soft HT SoftVelvetBeanMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVelvetBeanMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addACQBlooms(on: root)
        addACQStems(on: root)
        addACQLeaves(on: root)
        addACQBees(on: root)
        addACQDew(on: root)
        addACQGrass(on: root)
        addACQButterfly(on: root)
        addACQStone(on: root)
        addACQSoil(on: root)
        addACQCloth(on: root)
        addACQBase(on: root)
        addACQShadow(on: root)
        polishSoftVelvetBeanMossCrestMaterials(on: root)
    }

    private static func addACQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htACQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACQBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softVelvetBeanMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACQStems(on root: SCNNode) {
        if root.childNode(withName: "htACQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACQStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softVelvetBeanMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addACQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htACQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACQLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softVelvetBeanMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addACQBees(on root: SCNNode) {
        if root.childNode(withName: "htACQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACQBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softVelvetBeanMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACQDew(on root: SCNNode) {
        if root.childNode(withName: "htACQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACQDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softVelvetBeanMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addACQGrass(on root: SCNNode) {
        if root.childNode(withName: "htACQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACQGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softVelvetBeanMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addACQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htACQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACQButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softVelvetBeanMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACQStone(on root: SCNNode) {
        if root.childNode(withName: "htACQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACQStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softVelvetBeanMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addACQSoil(on root: SCNNode) {
        if root.childNode(withName: "htACQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACQSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softVelvetBeanMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACQCloth(on root: SCNNode) {
        if root.childNode(withName: "htACQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACQCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softVelvetBeanMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACQBase(on root: SCNNode) {
        if root.childNode(withName: "htACQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACQBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softVelvetBeanMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACQShadow(on root: SCNNode) {
        if root.childNode(withName: "htACQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACQShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softVelvetBeanMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVelvetBeanMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
