import SceneKit
import UIKit

/// Soft HT SoftBobbinSilverBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBobbinSilverBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKDLBlooms(on: root)
        addKDLStems(on: root)
        addKDLLeaves(on: root)
        addKDLBees(on: root)
        addKDLDew(on: root)
        addKDLGrass(on: root)
        addKDLButterfly(on: root)
        addKDLStone(on: root)
        addKDLSoil(on: root)
        addKDLCloth(on: root)
        addKDLBase(on: root)
        addKDLShadow(on: root)
        polishSoftBobbinSilverBarnMossCrestMaterials(on: root)
    }

    private static func addKDLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKDLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDLBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBobbinSilverBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDLStems(on root: SCNNode) {
        if root.childNode(withName: "htKDLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDLStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBobbinSilverBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKDLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKDLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDLLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBobbinSilverBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKDLBees(on root: SCNNode) {
        if root.childNode(withName: "htKDLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDLBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBobbinSilverBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDLDew(on root: SCNNode) {
        if root.childNode(withName: "htKDLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDLDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBobbinSilverBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKDLGrass(on root: SCNNode) {
        if root.childNode(withName: "htKDLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDLGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBobbinSilverBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKDLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKDLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDLButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBobbinSilverBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDLStone(on root: SCNNode) {
        if root.childNode(withName: "htKDLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDLStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBobbinSilverBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKDLSoil(on root: SCNNode) {
        if root.childNode(withName: "htKDLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDLSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBobbinSilverBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDLCloth(on root: SCNNode) {
        if root.childNode(withName: "htKDLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDLCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBobbinSilverBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDLBase(on root: SCNNode) {
        if root.childNode(withName: "htKDLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDLBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBobbinSilverBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDLShadow(on root: SCNNode) {
        if root.childNode(withName: "htKDLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDLShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBobbinSilverBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBobbinSilverBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
