import SceneKit
import UIKit

/// Soft HT SoftPDRRodMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPDRRodMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addETLBlooms(on: root)
        addETLStems(on: root)
        addETLLeaves(on: root)
        addETLBees(on: root)
        addETLDew(on: root)
        addETLGrass(on: root)
        addETLButterfly(on: root)
        addETLStone(on: root)
        addETLSoil(on: root)
        addETLCloth(on: root)
        addETLBase(on: root)
        addETLShadow(on: root)
        polishSoftPDRRodMossCrestMaterials(on: root)
    }

    private static func addETLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htETLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETLBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softPDRRodMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETLStems(on root: SCNNode) {
        if root.childNode(withName: "htETLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETLStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softPDRRodMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addETLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htETLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETLLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softPDRRodMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addETLBees(on root: SCNNode) {
        if root.childNode(withName: "htETLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETLBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softPDRRodMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETLDew(on root: SCNNode) {
        if root.childNode(withName: "htETLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETLDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softPDRRodMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addETLGrass(on root: SCNNode) {
        if root.childNode(withName: "htETLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETLGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softPDRRodMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addETLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htETLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETLButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softPDRRodMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETLStone(on root: SCNNode) {
        if root.childNode(withName: "htETLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETLStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softPDRRodMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addETLSoil(on root: SCNNode) {
        if root.childNode(withName: "htETLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETLSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPDRRodMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETLCloth(on root: SCNNode) {
        if root.childNode(withName: "htETLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETLCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPDRRodMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETLBase(on root: SCNNode) {
        if root.childNode(withName: "htETLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETLBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPDRRodMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETLShadow(on root: SCNNode) {
        if root.childNode(withName: "htETLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETLShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPDRRodMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPDRRodMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
