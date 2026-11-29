import SceneKit
import UIKit

/// Soft HT SoftHelmetTagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHelmetTagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIDABlooms(on: root)
        addIDAStems(on: root)
        addIDALeaves(on: root)
        addIDABees(on: root)
        addIDADew(on: root)
        addIDAGrass(on: root)
        addIDAButterfly(on: root)
        addIDAStone(on: root)
        addIDASoil(on: root)
        addIDACloth(on: root)
        addIDABase(on: root)
        addIDAShadow(on: root)
        polishSoftHelmetTagBarnMossCrestMaterials(on: root)
    }

    private static func addIDABlooms(on root: SCNNode) {
        if root.childNode(withName: "htIDABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDABlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softHelmetTagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDAStems(on root: SCNNode) {
        if root.childNode(withName: "htIDAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDAStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softHelmetTagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIDALeaves(on root: SCNNode) {
        if root.childNode(withName: "htIDALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDALeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softHelmetTagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIDABees(on root: SCNNode) {
        if root.childNode(withName: "htIDABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDABees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softHelmetTagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDADew(on root: SCNNode) {
        if root.childNode(withName: "htIDADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDADew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softHelmetTagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIDAGrass(on root: SCNNode) {
        if root.childNode(withName: "htIDAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDAGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softHelmetTagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIDAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIDAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDAButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softHelmetTagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDAStone(on root: SCNNode) {
        if root.childNode(withName: "htIDAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDAStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softHelmetTagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIDASoil(on root: SCNNode) {
        if root.childNode(withName: "htIDASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDASoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHelmetTagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDACloth(on root: SCNNode) {
        if root.childNode(withName: "htIDACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDACloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHelmetTagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDABase(on root: SCNNode) {
        if root.childNode(withName: "htIDABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDABase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHelmetTagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDAShadow(on root: SCNNode) {
        if root.childNode(withName: "htIDAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDAShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHelmetTagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHelmetTagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
