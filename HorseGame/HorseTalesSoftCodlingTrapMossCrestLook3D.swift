import SceneKit
import UIKit

/// Soft HT SoftCodlingTrapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCodlingTrapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDRIBlooms(on: root)
        addDRIStems(on: root)
        addDRILeaves(on: root)
        addDRIBees(on: root)
        addDRIDew(on: root)
        addDRIGrass(on: root)
        addDRIButterfly(on: root)
        addDRIStone(on: root)
        addDRISoil(on: root)
        addDRICloth(on: root)
        addDRIBase(on: root)
        addDRIShadow(on: root)
        polishSoftCodlingTrapMossCrestMaterials(on: root)
    }

    private static func addDRIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDRIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRIBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCodlingTrapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDRIStems(on root: SCNNode) {
        if root.childNode(withName: "htDRIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRIStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCodlingTrapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDRILeaves(on root: SCNNode) {
        if root.childNode(withName: "htDRILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRILeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCodlingTrapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDRIBees(on root: SCNNode) {
        if root.childNode(withName: "htDRIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRIBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCodlingTrapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDRIDew(on root: SCNNode) {
        if root.childNode(withName: "htDRIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRIDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCodlingTrapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDRIGrass(on root: SCNNode) {
        if root.childNode(withName: "htDRIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRIGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCodlingTrapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDRIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDRIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRIButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCodlingTrapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDRIStone(on root: SCNNode) {
        if root.childNode(withName: "htDRIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRIStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCodlingTrapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDRISoil(on root: SCNNode) {
        if root.childNode(withName: "htDRISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRISoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCodlingTrapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDRICloth(on root: SCNNode) {
        if root.childNode(withName: "htDRICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRICloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCodlingTrapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDRIBase(on root: SCNNode) {
        if root.childNode(withName: "htDRIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRIBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCodlingTrapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDRIShadow(on root: SCNNode) {
        if root.childNode(withName: "htDRIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRIShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCodlingTrapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCodlingTrapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
