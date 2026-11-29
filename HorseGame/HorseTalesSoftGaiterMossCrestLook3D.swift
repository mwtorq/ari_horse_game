import SceneKit
import UIKit

/// Soft HT SoftGaiterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGaiterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKieBlooms(on: root)
        addKieStems(on: root)
        addKieLeaves(on: root)
        addKieBees(on: root)
        addKieDew(on: root)
        addKieGrass(on: root)
        addKieButterfly(on: root)
        addKieStone(on: root)
        addKieSoil(on: root)
        addKieCloth(on: root)
        addKieBase(on: root)
        addKieShadow(on: root)
        polishSoftGaiterMossCrestMaterials(on: root)
    }

    private static func addKieBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKieBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKieBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softGaiterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKieStems(on root: SCNNode) {
        if root.childNode(withName: "htKieStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKieStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softGaiterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKieLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKieLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKieLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softGaiterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKieBees(on root: SCNNode) {
        if root.childNode(withName: "htKieBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKieBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softGaiterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKieDew(on root: SCNNode) {
        if root.childNode(withName: "htKieDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKieDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softGaiterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKieGrass(on root: SCNNode) {
        if root.childNode(withName: "htKieGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKieGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softGaiterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKieButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKieButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKieButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softGaiterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKieStone(on root: SCNNode) {
        if root.childNode(withName: "htKieStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKieStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softGaiterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKieSoil(on root: SCNNode) {
        if root.childNode(withName: "htKieSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKieSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGaiterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKieCloth(on root: SCNNode) {
        if root.childNode(withName: "htKieCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKieCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGaiterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKieBase(on root: SCNNode) {
        if root.childNode(withName: "htKieBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKieBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGaiterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKieShadow(on root: SCNNode) {
        if root.childNode(withName: "htKieShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKieShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGaiterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGaiterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
