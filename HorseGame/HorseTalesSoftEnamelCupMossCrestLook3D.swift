import SceneKit
import UIKit

/// Soft HT SoftEnamelCupMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEnamelCupMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCeqBlooms(on: root)
        addCeqStems(on: root)
        addCeqLeaves(on: root)
        addCeqBees(on: root)
        addCeqDew(on: root)
        addCeqGrass(on: root)
        addCeqButterfly(on: root)
        addCeqStone(on: root)
        addCeqSoil(on: root)
        addCeqCloth(on: root)
        addCeqBase(on: root)
        addCeqShadow(on: root)
        polishSoftEnamelCupMossCrestMaterials(on: root)
    }

    private static func addCeqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCeqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCeqBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softEnamelCupMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCeqStems(on root: SCNNode) {
        if root.childNode(withName: "htCeqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCeqStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softEnamelCupMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCeqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCeqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCeqLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softEnamelCupMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCeqBees(on root: SCNNode) {
        if root.childNode(withName: "htCeqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCeqBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softEnamelCupMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCeqDew(on root: SCNNode) {
        if root.childNode(withName: "htCeqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCeqDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softEnamelCupMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCeqGrass(on root: SCNNode) {
        if root.childNode(withName: "htCeqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCeqGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softEnamelCupMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCeqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCeqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCeqButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softEnamelCupMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCeqStone(on root: SCNNode) {
        if root.childNode(withName: "htCeqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCeqStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softEnamelCupMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCeqSoil(on root: SCNNode) {
        if root.childNode(withName: "htCeqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCeqSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEnamelCupMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCeqCloth(on root: SCNNode) {
        if root.childNode(withName: "htCeqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCeqCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEnamelCupMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCeqBase(on root: SCNNode) {
        if root.childNode(withName: "htCeqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCeqBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEnamelCupMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCeqShadow(on root: SCNNode) {
        if root.childNode(withName: "htCeqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCeqShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEnamelCupMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEnamelCupMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
