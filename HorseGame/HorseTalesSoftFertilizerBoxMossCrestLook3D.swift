import SceneKit
import UIKit

/// Soft HT SoftFertilizerBoxMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFertilizerBoxMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCASBlooms(on: root)
        addCASStems(on: root)
        addCASLeaves(on: root)
        addCASBees(on: root)
        addCASDew(on: root)
        addCASGrass(on: root)
        addCASButterfly(on: root)
        addCASStone(on: root)
        addCASSoil(on: root)
        addCASCloth(on: root)
        addCASBase(on: root)
        addCASShadow(on: root)
        polishSoftFertilizerBoxMossCrestMaterials(on: root)
    }

    private static func addCASBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCASBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCASBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softFertilizerBoxMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCASStems(on root: SCNNode) {
        if root.childNode(withName: "htCASStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCASStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softFertilizerBoxMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCASLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCASLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCASLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softFertilizerBoxMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCASBees(on root: SCNNode) {
        if root.childNode(withName: "htCASBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCASBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softFertilizerBoxMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCASDew(on root: SCNNode) {
        if root.childNode(withName: "htCASDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCASDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softFertilizerBoxMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCASGrass(on root: SCNNode) {
        if root.childNode(withName: "htCASGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCASGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softFertilizerBoxMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCASButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCASButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCASButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softFertilizerBoxMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCASStone(on root: SCNNode) {
        if root.childNode(withName: "htCASStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCASStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softFertilizerBoxMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCASSoil(on root: SCNNode) {
        if root.childNode(withName: "htCASSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCASSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFertilizerBoxMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCASCloth(on root: SCNNode) {
        if root.childNode(withName: "htCASCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCASCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFertilizerBoxMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCASBase(on root: SCNNode) {
        if root.childNode(withName: "htCASBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCASBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFertilizerBoxMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCASShadow(on root: SCNNode) {
        if root.childNode(withName: "htCASShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCASShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFertilizerBoxMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFertilizerBoxMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
