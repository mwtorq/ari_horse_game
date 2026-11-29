import SceneKit
import UIKit

/// Soft HT SoftReadingLampMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftReadingLampMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIsiBlooms(on: root)
        addIsiStems(on: root)
        addIsiLeaves(on: root)
        addIsiBees(on: root)
        addIsiDew(on: root)
        addIsiGrass(on: root)
        addIsiButterfly(on: root)
        addIsiStone(on: root)
        addIsiSoil(on: root)
        addIsiCloth(on: root)
        addIsiBase(on: root)
        addIsiShadow(on: root)
        polishSoftReadingLampMossCrestMaterials(on: root)
    }

    private static func addIsiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIsiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIsiBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softReadingLampMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIsiStems(on root: SCNNode) {
        if root.childNode(withName: "htIsiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIsiStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softReadingLampMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIsiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIsiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIsiLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softReadingLampMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIsiBees(on root: SCNNode) {
        if root.childNode(withName: "htIsiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIsiBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softReadingLampMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIsiDew(on root: SCNNode) {
        if root.childNode(withName: "htIsiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIsiDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softReadingLampMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIsiGrass(on root: SCNNode) {
        if root.childNode(withName: "htIsiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIsiGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softReadingLampMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIsiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIsiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIsiButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softReadingLampMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIsiStone(on root: SCNNode) {
        if root.childNode(withName: "htIsiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIsiStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softReadingLampMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIsiSoil(on root: SCNNode) {
        if root.childNode(withName: "htIsiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIsiSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softReadingLampMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIsiCloth(on root: SCNNode) {
        if root.childNode(withName: "htIsiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIsiCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softReadingLampMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIsiBase(on root: SCNNode) {
        if root.childNode(withName: "htIsiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIsiBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softReadingLampMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIsiShadow(on root: SCNNode) {
        if root.childNode(withName: "htIsiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIsiShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softReadingLampMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftReadingLampMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
