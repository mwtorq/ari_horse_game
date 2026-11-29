import SceneKit
import UIKit

/// Soft HT SoftLatigoStrapBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLatigoStrapBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFJLBlooms(on: root)
        addFJLStems(on: root)
        addFJLLeaves(on: root)
        addFJLBees(on: root)
        addFJLDew(on: root)
        addFJLGrass(on: root)
        addFJLButterfly(on: root)
        addFJLStone(on: root)
        addFJLSoil(on: root)
        addFJLCloth(on: root)
        addFJLBase(on: root)
        addFJLShadow(on: root)
        polishSoftLatigoStrapBarnMossCrestMaterials(on: root)
    }

    private static func addFJLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFJLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJLBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softLatigoStrapBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJLStems(on root: SCNNode) {
        if root.childNode(withName: "htFJLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJLStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softLatigoStrapBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFJLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFJLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJLLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softLatigoStrapBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFJLBees(on root: SCNNode) {
        if root.childNode(withName: "htFJLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJLBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softLatigoStrapBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJLDew(on root: SCNNode) {
        if root.childNode(withName: "htFJLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJLDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softLatigoStrapBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFJLGrass(on root: SCNNode) {
        if root.childNode(withName: "htFJLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJLGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softLatigoStrapBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFJLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFJLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJLButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softLatigoStrapBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJLStone(on root: SCNNode) {
        if root.childNode(withName: "htFJLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJLStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softLatigoStrapBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFJLSoil(on root: SCNNode) {
        if root.childNode(withName: "htFJLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJLSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLatigoStrapBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJLCloth(on root: SCNNode) {
        if root.childNode(withName: "htFJLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJLCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLatigoStrapBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJLBase(on root: SCNNode) {
        if root.childNode(withName: "htFJLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJLBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLatigoStrapBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJLShadow(on root: SCNNode) {
        if root.childNode(withName: "htFJLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJLShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLatigoStrapBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLatigoStrapBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
