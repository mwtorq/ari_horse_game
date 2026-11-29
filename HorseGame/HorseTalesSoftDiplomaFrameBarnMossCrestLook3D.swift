import SceneKit
import UIKit

/// Soft HT SoftDiplomaFrameBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDiplomaFrameBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJOLBlooms(on: root)
        addJOLStems(on: root)
        addJOLLeaves(on: root)
        addJOLBees(on: root)
        addJOLDew(on: root)
        addJOLGrass(on: root)
        addJOLButterfly(on: root)
        addJOLStone(on: root)
        addJOLSoil(on: root)
        addJOLCloth(on: root)
        addJOLBase(on: root)
        addJOLShadow(on: root)
        polishSoftDiplomaFrameBarnMossCrestMaterials(on: root)
    }

    private static func addJOLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJOLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOLBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softDiplomaFrameBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJOLStems(on root: SCNNode) {
        if root.childNode(withName: "htJOLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOLStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softDiplomaFrameBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJOLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJOLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOLLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softDiplomaFrameBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJOLBees(on root: SCNNode) {
        if root.childNode(withName: "htJOLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOLBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softDiplomaFrameBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJOLDew(on root: SCNNode) {
        if root.childNode(withName: "htJOLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOLDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softDiplomaFrameBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJOLGrass(on root: SCNNode) {
        if root.childNode(withName: "htJOLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOLGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softDiplomaFrameBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJOLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJOLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOLButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softDiplomaFrameBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJOLStone(on root: SCNNode) {
        if root.childNode(withName: "htJOLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOLStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softDiplomaFrameBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJOLSoil(on root: SCNNode) {
        if root.childNode(withName: "htJOLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOLSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softDiplomaFrameBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJOLCloth(on root: SCNNode) {
        if root.childNode(withName: "htJOLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOLCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softDiplomaFrameBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJOLBase(on root: SCNNode) {
        if root.childNode(withName: "htJOLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOLBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softDiplomaFrameBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJOLShadow(on root: SCNNode) {
        if root.childNode(withName: "htJOLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOLShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softDiplomaFrameBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDiplomaFrameBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
