import SceneKit
import UIKit

/// Soft HT SoftWaterHydrantBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWaterHydrantBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFYOBlooms(on: root)
        addFYOStems(on: root)
        addFYOLeaves(on: root)
        addFYOBees(on: root)
        addFYODew(on: root)
        addFYOGrass(on: root)
        addFYOButterfly(on: root)
        addFYOStone(on: root)
        addFYOSoil(on: root)
        addFYOCloth(on: root)
        addFYOBase(on: root)
        addFYOShadow(on: root)
        polishSoftWaterHydrantBarnMossCrestMaterials(on: root)
    }

    private static func addFYOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFYOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYOBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softWaterHydrantBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYOStems(on root: SCNNode) {
        if root.childNode(withName: "htFYOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYOStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softWaterHydrantBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFYOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFYOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYOLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softWaterHydrantBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFYOBees(on root: SCNNode) {
        if root.childNode(withName: "htFYOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYOBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softWaterHydrantBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYODew(on root: SCNNode) {
        if root.childNode(withName: "htFYODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYODew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softWaterHydrantBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFYOGrass(on root: SCNNode) {
        if root.childNode(withName: "htFYOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYOGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softWaterHydrantBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFYOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFYOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYOButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softWaterHydrantBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYOStone(on root: SCNNode) {
        if root.childNode(withName: "htFYOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYOStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softWaterHydrantBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFYOSoil(on root: SCNNode) {
        if root.childNode(withName: "htFYOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYOSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWaterHydrantBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYOCloth(on root: SCNNode) {
        if root.childNode(withName: "htFYOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYOCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWaterHydrantBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYOBase(on root: SCNNode) {
        if root.childNode(withName: "htFYOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYOBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWaterHydrantBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYOShadow(on root: SCNNode) {
        if root.childNode(withName: "htFYOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYOShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWaterHydrantBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWaterHydrantBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
