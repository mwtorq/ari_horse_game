import SceneKit
import UIKit

/// Soft HT SoftOgeeBitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOgeeBitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDEPBlooms(on: root)
        addDEPStems(on: root)
        addDEPLeaves(on: root)
        addDEPBees(on: root)
        addDEPDew(on: root)
        addDEPGrass(on: root)
        addDEPButterfly(on: root)
        addDEPStone(on: root)
        addDEPSoil(on: root)
        addDEPCloth(on: root)
        addDEPBase(on: root)
        addDEPShadow(on: root)
        polishSoftOgeeBitMossCrestMaterials(on: root)
    }

    private static func addDEPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDEPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEPBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softOgeeBitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDEPStems(on root: SCNNode) {
        if root.childNode(withName: "htDEPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEPStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softOgeeBitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDEPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDEPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEPLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softOgeeBitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDEPBees(on root: SCNNode) {
        if root.childNode(withName: "htDEPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEPBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softOgeeBitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDEPDew(on root: SCNNode) {
        if root.childNode(withName: "htDEPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEPDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softOgeeBitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDEPGrass(on root: SCNNode) {
        if root.childNode(withName: "htDEPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEPGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softOgeeBitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDEPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDEPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEPButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softOgeeBitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDEPStone(on root: SCNNode) {
        if root.childNode(withName: "htDEPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEPStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softOgeeBitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDEPSoil(on root: SCNNode) {
        if root.childNode(withName: "htDEPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEPSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOgeeBitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDEPCloth(on root: SCNNode) {
        if root.childNode(withName: "htDEPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEPCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOgeeBitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDEPBase(on root: SCNNode) {
        if root.childNode(withName: "htDEPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEPBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOgeeBitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDEPShadow(on root: SCNNode) {
        if root.childNode(withName: "htDEPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEPShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOgeeBitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOgeeBitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
