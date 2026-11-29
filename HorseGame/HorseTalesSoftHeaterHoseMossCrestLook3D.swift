import SceneKit
import UIKit

/// Soft HT SoftHeaterHoseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHeaterHoseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCRPBlooms(on: root)
        addCRPStems(on: root)
        addCRPLeaves(on: root)
        addCRPBees(on: root)
        addCRPDew(on: root)
        addCRPGrass(on: root)
        addCRPButterfly(on: root)
        addCRPStone(on: root)
        addCRPSoil(on: root)
        addCRPCloth(on: root)
        addCRPBase(on: root)
        addCRPShadow(on: root)
        polishSoftHeaterHoseMossCrestMaterials(on: root)
    }

    private static func addCRPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCRPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRPBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softHeaterHoseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCRPStems(on root: SCNNode) {
        if root.childNode(withName: "htCRPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRPStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softHeaterHoseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCRPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCRPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRPLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softHeaterHoseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCRPBees(on root: SCNNode) {
        if root.childNode(withName: "htCRPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRPBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softHeaterHoseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCRPDew(on root: SCNNode) {
        if root.childNode(withName: "htCRPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRPDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softHeaterHoseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCRPGrass(on root: SCNNode) {
        if root.childNode(withName: "htCRPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRPGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softHeaterHoseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCRPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCRPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRPButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softHeaterHoseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCRPStone(on root: SCNNode) {
        if root.childNode(withName: "htCRPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRPStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softHeaterHoseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCRPSoil(on root: SCNNode) {
        if root.childNode(withName: "htCRPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRPSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHeaterHoseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCRPCloth(on root: SCNNode) {
        if root.childNode(withName: "htCRPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRPCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHeaterHoseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCRPBase(on root: SCNNode) {
        if root.childNode(withName: "htCRPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRPBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHeaterHoseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCRPShadow(on root: SCNNode) {
        if root.childNode(withName: "htCRPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRPShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHeaterHoseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHeaterHoseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
