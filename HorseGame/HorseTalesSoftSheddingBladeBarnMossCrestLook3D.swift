import SceneKit
import UIKit

/// Soft HT SoftSheddingBladeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSheddingBladeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFFVBlooms(on: root)
        addFFVStems(on: root)
        addFFVLeaves(on: root)
        addFFVBees(on: root)
        addFFVDew(on: root)
        addFFVGrass(on: root)
        addFFVButterfly(on: root)
        addFFVStone(on: root)
        addFFVSoil(on: root)
        addFFVCloth(on: root)
        addFFVBase(on: root)
        addFFVShadow(on: root)
        polishSoftSheddingBladeBarnMossCrestMaterials(on: root)
    }

    private static func addFFVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFFVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFVBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSheddingBladeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFVStems(on root: SCNNode) {
        if root.childNode(withName: "htFFVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFVStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSheddingBladeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFFVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFFVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFVLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSheddingBladeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFFVBees(on root: SCNNode) {
        if root.childNode(withName: "htFFVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFVBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSheddingBladeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFVDew(on root: SCNNode) {
        if root.childNode(withName: "htFFVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFVDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSheddingBladeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFFVGrass(on root: SCNNode) {
        if root.childNode(withName: "htFFVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFVGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSheddingBladeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFFVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFFVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFVButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSheddingBladeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFVStone(on root: SCNNode) {
        if root.childNode(withName: "htFFVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFVStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSheddingBladeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFFVSoil(on root: SCNNode) {
        if root.childNode(withName: "htFFVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFVSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSheddingBladeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFVCloth(on root: SCNNode) {
        if root.childNode(withName: "htFFVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFVCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSheddingBladeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFVBase(on root: SCNNode) {
        if root.childNode(withName: "htFFVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFVBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSheddingBladeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFVShadow(on root: SCNNode) {
        if root.childNode(withName: "htFFVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFVShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSheddingBladeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSheddingBladeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
