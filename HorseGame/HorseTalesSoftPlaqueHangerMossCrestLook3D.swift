import SceneKit
import UIKit

/// Soft HT SoftPlaqueHangerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlaqueHangerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIYDBlooms(on: root)
        addIYDStems(on: root)
        addIYDLeaves(on: root)
        addIYDBees(on: root)
        addIYDDew(on: root)
        addIYDGrass(on: root)
        addIYDButterfly(on: root)
        addIYDStone(on: root)
        addIYDSoil(on: root)
        addIYDCloth(on: root)
        addIYDBase(on: root)
        addIYDShadow(on: root)
        polishSoftPlaqueHangerMossCrestMaterials(on: root)
    }

    private static func addIYDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIYDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYDBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlaqueHangerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYDStems(on root: SCNNode) {
        if root.childNode(withName: "htIYDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYDStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlaqueHangerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIYDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIYDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYDLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlaqueHangerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIYDBees(on root: SCNNode) {
        if root.childNode(withName: "htIYDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYDBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlaqueHangerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYDDew(on root: SCNNode) {
        if root.childNode(withName: "htIYDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYDDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlaqueHangerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIYDGrass(on root: SCNNode) {
        if root.childNode(withName: "htIYDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYDGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlaqueHangerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIYDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIYDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYDButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlaqueHangerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYDStone(on root: SCNNode) {
        if root.childNode(withName: "htIYDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYDStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlaqueHangerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIYDSoil(on root: SCNNode) {
        if root.childNode(withName: "htIYDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYDSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPlaqueHangerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYDCloth(on root: SCNNode) {
        if root.childNode(withName: "htIYDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYDCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPlaqueHangerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYDBase(on root: SCNNode) {
        if root.childNode(withName: "htIYDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYDBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPlaqueHangerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYDShadow(on root: SCNNode) {
        if root.childNode(withName: "htIYDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYDShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPlaqueHangerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlaqueHangerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
