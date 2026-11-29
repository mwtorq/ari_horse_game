import SceneKit
import UIKit

/// Soft HT SoftRulerStickMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRulerStickMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCsiBlooms(on: root)
        addCsiStems(on: root)
        addCsiLeaves(on: root)
        addCsiBees(on: root)
        addCsiDew(on: root)
        addCsiGrass(on: root)
        addCsiButterfly(on: root)
        addCsiStone(on: root)
        addCsiSoil(on: root)
        addCsiCloth(on: root)
        addCsiBase(on: root)
        addCsiShadow(on: root)
        polishSoftRulerStickMossCrestMaterials(on: root)
    }

    private static func addCsiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCsiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCsiBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRulerStickMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCsiStems(on root: SCNNode) {
        if root.childNode(withName: "htCsiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCsiStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRulerStickMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCsiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCsiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCsiLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRulerStickMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCsiBees(on root: SCNNode) {
        if root.childNode(withName: "htCsiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCsiBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRulerStickMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCsiDew(on root: SCNNode) {
        if root.childNode(withName: "htCsiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCsiDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRulerStickMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCsiGrass(on root: SCNNode) {
        if root.childNode(withName: "htCsiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCsiGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRulerStickMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCsiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCsiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCsiButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRulerStickMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCsiStone(on root: SCNNode) {
        if root.childNode(withName: "htCsiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCsiStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRulerStickMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCsiSoil(on root: SCNNode) {
        if root.childNode(withName: "htCsiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCsiSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRulerStickMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCsiCloth(on root: SCNNode) {
        if root.childNode(withName: "htCsiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCsiCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRulerStickMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCsiBase(on root: SCNNode) {
        if root.childNode(withName: "htCsiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCsiBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRulerStickMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCsiShadow(on root: SCNNode) {
        if root.childNode(withName: "htCsiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCsiShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRulerStickMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRulerStickMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
