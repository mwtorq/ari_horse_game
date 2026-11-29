import SceneKit
import UIKit

/// Soft HT SoftDiplomaHangerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDiplomaHangerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJODBlooms(on: root)
        addJODStems(on: root)
        addJODLeaves(on: root)
        addJODBees(on: root)
        addJODDew(on: root)
        addJODGrass(on: root)
        addJODButterfly(on: root)
        addJODStone(on: root)
        addJODSoil(on: root)
        addJODCloth(on: root)
        addJODBase(on: root)
        addJODShadow(on: root)
        polishSoftDiplomaHangerMossCrestMaterials(on: root)
    }

    private static func addJODBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJODBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJODBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softDiplomaHangerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJODStems(on root: SCNNode) {
        if root.childNode(withName: "htJODStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJODStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softDiplomaHangerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJODLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJODLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJODLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softDiplomaHangerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJODBees(on root: SCNNode) {
        if root.childNode(withName: "htJODBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJODBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softDiplomaHangerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJODDew(on root: SCNNode) {
        if root.childNode(withName: "htJODDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJODDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softDiplomaHangerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJODGrass(on root: SCNNode) {
        if root.childNode(withName: "htJODGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJODGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softDiplomaHangerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJODButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJODButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJODButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softDiplomaHangerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJODStone(on root: SCNNode) {
        if root.childNode(withName: "htJODStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJODStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softDiplomaHangerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJODSoil(on root: SCNNode) {
        if root.childNode(withName: "htJODSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJODSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDiplomaHangerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJODCloth(on root: SCNNode) {
        if root.childNode(withName: "htJODCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJODCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDiplomaHangerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJODBase(on root: SCNNode) {
        if root.childNode(withName: "htJODBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJODBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDiplomaHangerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJODShadow(on root: SCNNode) {
        if root.childNode(withName: "htJODShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJODShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDiplomaHangerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDiplomaHangerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
