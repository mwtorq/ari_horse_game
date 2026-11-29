import SceneKit
import UIKit

/// Soft HT SoftInkHangerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftInkHangerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJLRBlooms(on: root)
        addJLRStems(on: root)
        addJLRLeaves(on: root)
        addJLRBees(on: root)
        addJLRDew(on: root)
        addJLRGrass(on: root)
        addJLRButterfly(on: root)
        addJLRStone(on: root)
        addJLRSoil(on: root)
        addJLRCloth(on: root)
        addJLRBase(on: root)
        addJLRShadow(on: root)
        polishSoftInkHangerMossCrestMaterials(on: root)
    }

    private static func addJLRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJLRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLRBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softInkHangerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLRStems(on root: SCNNode) {
        if root.childNode(withName: "htJLRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLRStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softInkHangerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJLRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJLRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLRLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softInkHangerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJLRBees(on root: SCNNode) {
        if root.childNode(withName: "htJLRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLRBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softInkHangerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLRDew(on root: SCNNode) {
        if root.childNode(withName: "htJLRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLRDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softInkHangerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJLRGrass(on root: SCNNode) {
        if root.childNode(withName: "htJLRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLRGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softInkHangerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJLRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJLRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLRButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softInkHangerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLRStone(on root: SCNNode) {
        if root.childNode(withName: "htJLRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLRStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softInkHangerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJLRSoil(on root: SCNNode) {
        if root.childNode(withName: "htJLRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLRSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softInkHangerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLRCloth(on root: SCNNode) {
        if root.childNode(withName: "htJLRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLRCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softInkHangerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLRBase(on root: SCNNode) {
        if root.childNode(withName: "htJLRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLRBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softInkHangerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLRShadow(on root: SCNNode) {
        if root.childNode(withName: "htJLRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLRShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softInkHangerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftInkHangerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
