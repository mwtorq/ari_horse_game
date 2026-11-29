import SceneKit
import UIKit

/// Soft HT SoftPasillaDeOaxacaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPasillaDeOaxacaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPdoBlooms(on: root)
        addPdoStems(on: root)
        addPdoLeaves(on: root)
        addPdoBees(on: root)
        addPdoDew(on: root)
        addPdoGrass(on: root)
        addPdoButterfly(on: root)
        addPdoStone(on: root)
        addPdoSoil(on: root)
        addPdoCloth(on: root)
        addPdoBase(on: root)
        addPdoShadow(on: root)
        polishSoftPasillaDeOaxacaCrestMaterials(on: root)
    }

    private static func addPdoBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPdoBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdoBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softPasillaDeOaxacaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPdoStems(on root: SCNNode) {
        if root.childNode(withName: "htPdoStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdoStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softPasillaDeOaxacaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPdoLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPdoLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdoLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softPasillaDeOaxacaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPdoBees(on root: SCNNode) {
        if root.childNode(withName: "htPdoBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdoBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softPasillaDeOaxacaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPdoDew(on root: SCNNode) {
        if root.childNode(withName: "htPdoDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdoDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softPasillaDeOaxacaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPdoGrass(on root: SCNNode) {
        if root.childNode(withName: "htPdoGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdoGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softPasillaDeOaxacaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPdoButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPdoButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdoButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softPasillaDeOaxacaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPdoStone(on root: SCNNode) {
        if root.childNode(withName: "htPdoStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdoStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softPasillaDeOaxacaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPdoSoil(on root: SCNNode) {
        if root.childNode(withName: "htPdoSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdoSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPasillaDeOaxacaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPdoCloth(on root: SCNNode) {
        if root.childNode(withName: "htPdoCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdoCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPasillaDeOaxacaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPdoBase(on root: SCNNode) {
        if root.childNode(withName: "htPdoBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdoBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPasillaDeOaxacaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPdoShadow(on root: SCNNode) {
        if root.childNode(withName: "htPdoShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdoShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPasillaDeOaxacaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPasillaDeOaxacaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
