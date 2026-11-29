import SceneKit
import UIKit

/// Soft HT SoftCupHangerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCupHangerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJDBBlooms(on: root)
        addJDBStems(on: root)
        addJDBLeaves(on: root)
        addJDBBees(on: root)
        addJDBDew(on: root)
        addJDBGrass(on: root)
        addJDBButterfly(on: root)
        addJDBStone(on: root)
        addJDBSoil(on: root)
        addJDBCloth(on: root)
        addJDBBase(on: root)
        addJDBShadow(on: root)
        polishSoftCupHangerMossCrestMaterials(on: root)
    }

    private static func addJDBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJDBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDBBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softCupHangerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDBStems(on root: SCNNode) {
        if root.childNode(withName: "htJDBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDBStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softCupHangerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJDBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJDBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDBLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softCupHangerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJDBBees(on root: SCNNode) {
        if root.childNode(withName: "htJDBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDBBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softCupHangerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDBDew(on root: SCNNode) {
        if root.childNode(withName: "htJDBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDBDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softCupHangerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJDBGrass(on root: SCNNode) {
        if root.childNode(withName: "htJDBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDBGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softCupHangerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJDBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJDBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDBButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softCupHangerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDBStone(on root: SCNNode) {
        if root.childNode(withName: "htJDBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDBStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softCupHangerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJDBSoil(on root: SCNNode) {
        if root.childNode(withName: "htJDBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDBSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCupHangerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDBCloth(on root: SCNNode) {
        if root.childNode(withName: "htJDBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDBCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCupHangerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDBBase(on root: SCNNode) {
        if root.childNode(withName: "htJDBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDBBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCupHangerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDBShadow(on root: SCNNode) {
        if root.childNode(withName: "htJDBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDBShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCupHangerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCupHangerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
