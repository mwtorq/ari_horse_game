import SceneKit
import UIKit

/// Soft HT SoftSealHangerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSealHangerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJKLBlooms(on: root)
        addJKLStems(on: root)
        addJKLLeaves(on: root)
        addJKLBees(on: root)
        addJKLDew(on: root)
        addJKLGrass(on: root)
        addJKLButterfly(on: root)
        addJKLStone(on: root)
        addJKLSoil(on: root)
        addJKLCloth(on: root)
        addJKLBase(on: root)
        addJKLShadow(on: root)
        polishSoftSealHangerMossCrestMaterials(on: root)
    }

    private static func addJKLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJKLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKLBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softSealHangerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKLStems(on root: SCNNode) {
        if root.childNode(withName: "htJKLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKLStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softSealHangerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJKLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJKLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKLLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softSealHangerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJKLBees(on root: SCNNode) {
        if root.childNode(withName: "htJKLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKLBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softSealHangerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKLDew(on root: SCNNode) {
        if root.childNode(withName: "htJKLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKLDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softSealHangerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJKLGrass(on root: SCNNode) {
        if root.childNode(withName: "htJKLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKLGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softSealHangerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJKLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJKLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKLButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softSealHangerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKLStone(on root: SCNNode) {
        if root.childNode(withName: "htJKLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKLStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softSealHangerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJKLSoil(on root: SCNNode) {
        if root.childNode(withName: "htJKLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKLSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSealHangerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKLCloth(on root: SCNNode) {
        if root.childNode(withName: "htJKLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKLCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSealHangerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKLBase(on root: SCNNode) {
        if root.childNode(withName: "htJKLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKLBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSealHangerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKLShadow(on root: SCNNode) {
        if root.childNode(withName: "htJKLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKLShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSealHangerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSealHangerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
