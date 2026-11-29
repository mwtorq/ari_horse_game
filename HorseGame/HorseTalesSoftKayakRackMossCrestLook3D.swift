import SceneKit
import UIKit

/// Soft HT SoftKayakRackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKayakRackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJmxBlooms(on: root)
        addJmxStems(on: root)
        addJmxLeaves(on: root)
        addJmxBees(on: root)
        addJmxDew(on: root)
        addJmxGrass(on: root)
        addJmxButterfly(on: root)
        addJmxStone(on: root)
        addJmxSoil(on: root)
        addJmxCloth(on: root)
        addJmxBase(on: root)
        addJmxShadow(on: root)
        polishSoftKayakRackMossCrestMaterials(on: root)
    }

    private static func addJmxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJmxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmxBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softKayakRackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJmxStems(on root: SCNNode) {
        if root.childNode(withName: "htJmxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmxStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softKayakRackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJmxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJmxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmxLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softKayakRackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJmxBees(on root: SCNNode) {
        if root.childNode(withName: "htJmxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmxBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softKayakRackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJmxDew(on root: SCNNode) {
        if root.childNode(withName: "htJmxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmxDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softKayakRackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJmxGrass(on root: SCNNode) {
        if root.childNode(withName: "htJmxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmxGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softKayakRackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJmxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJmxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmxButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softKayakRackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJmxStone(on root: SCNNode) {
        if root.childNode(withName: "htJmxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmxStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softKayakRackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJmxSoil(on root: SCNNode) {
        if root.childNode(withName: "htJmxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmxSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softKayakRackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJmxCloth(on root: SCNNode) {
        if root.childNode(withName: "htJmxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmxCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softKayakRackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJmxBase(on root: SCNNode) {
        if root.childNode(withName: "htJmxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmxBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softKayakRackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJmxShadow(on root: SCNNode) {
        if root.childNode(withName: "htJmxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmxShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softKayakRackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKayakRackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
