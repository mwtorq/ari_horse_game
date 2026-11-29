import SceneKit
import UIKit

/// Soft HT SoftTrumpetLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrumpetLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTrxBlooms(on: root)
        addTrxStems(on: root)
        addTrxLeaves(on: root)
        addTrxBees(on: root)
        addTrxDew(on: root)
        addTrxGrass(on: root)
        addTrxButterfly(on: root)
        addTrxStone(on: root)
        addTrxSoil(on: root)
        addTrxCloth(on: root)
        addTrxBase(on: root)
        addTrxShadow(on: root)
        polishSoftTrumpetLichenCrestMaterials(on: root)
    }

    private static func addTrxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTrxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrxBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrumpetLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTrxStems(on root: SCNNode) {
        if root.childNode(withName: "htTrxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrxStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrumpetLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTrxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTrxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrxLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrumpetLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTrxBees(on root: SCNNode) {
        if root.childNode(withName: "htTrxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrxBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrumpetLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTrxDew(on root: SCNNode) {
        if root.childNode(withName: "htTrxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrxDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrumpetLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTrxGrass(on root: SCNNode) {
        if root.childNode(withName: "htTrxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrxGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrumpetLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTrxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTrxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrxButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrumpetLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTrxStone(on root: SCNNode) {
        if root.childNode(withName: "htTrxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrxStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrumpetLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTrxSoil(on root: SCNNode) {
        if root.childNode(withName: "htTrxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrxSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTrumpetLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTrxCloth(on root: SCNNode) {
        if root.childNode(withName: "htTrxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrxCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTrumpetLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTrxBase(on root: SCNNode) {
        if root.childNode(withName: "htTrxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrxBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTrumpetLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTrxShadow(on root: SCNNode) {
        if root.childNode(withName: "htTrxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrxShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTrumpetLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrumpetLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
