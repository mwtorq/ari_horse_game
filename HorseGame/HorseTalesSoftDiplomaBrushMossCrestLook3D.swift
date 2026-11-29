import SceneKit
import UIKit

/// Soft HT SoftDiplomaBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDiplomaBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJNSBlooms(on: root)
        addJNSStems(on: root)
        addJNSLeaves(on: root)
        addJNSBees(on: root)
        addJNSDew(on: root)
        addJNSGrass(on: root)
        addJNSButterfly(on: root)
        addJNSStone(on: root)
        addJNSSoil(on: root)
        addJNSCloth(on: root)
        addJNSBase(on: root)
        addJNSShadow(on: root)
        polishSoftDiplomaBrushMossCrestMaterials(on: root)
    }

    private static func addJNSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJNSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNSBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softDiplomaBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNSStems(on root: SCNNode) {
        if root.childNode(withName: "htJNSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNSStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softDiplomaBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJNSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJNSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNSLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softDiplomaBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJNSBees(on root: SCNNode) {
        if root.childNode(withName: "htJNSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNSBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softDiplomaBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNSDew(on root: SCNNode) {
        if root.childNode(withName: "htJNSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNSDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softDiplomaBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJNSGrass(on root: SCNNode) {
        if root.childNode(withName: "htJNSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNSGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softDiplomaBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJNSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJNSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNSButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softDiplomaBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNSStone(on root: SCNNode) {
        if root.childNode(withName: "htJNSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNSStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softDiplomaBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJNSSoil(on root: SCNNode) {
        if root.childNode(withName: "htJNSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNSSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDiplomaBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNSCloth(on root: SCNNode) {
        if root.childNode(withName: "htJNSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNSCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDiplomaBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNSBase(on root: SCNNode) {
        if root.childNode(withName: "htJNSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNSBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDiplomaBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNSShadow(on root: SCNNode) {
        if root.childNode(withName: "htJNSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNSShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDiplomaBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDiplomaBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
