import SceneKit
import UIKit

/// Soft HT SoftCalfPenMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCalfPenMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addASIBlooms(on: root)
        addASIStems(on: root)
        addASILeaves(on: root)
        addASIBees(on: root)
        addASIDew(on: root)
        addASIGrass(on: root)
        addASIButterfly(on: root)
        addASIStone(on: root)
        addASISoil(on: root)
        addASICloth(on: root)
        addASIBase(on: root)
        addASIShadow(on: root)
        polishSoftCalfPenMossCrestMaterials(on: root)
    }

    private static func addASIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htASIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASIBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCalfPenMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASIStems(on root: SCNNode) {
        if root.childNode(withName: "htASIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASIStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCalfPenMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addASILeaves(on root: SCNNode) {
        if root.childNode(withName: "htASILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASILeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCalfPenMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addASIBees(on root: SCNNode) {
        if root.childNode(withName: "htASIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASIBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCalfPenMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASIDew(on root: SCNNode) {
        if root.childNode(withName: "htASIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASIDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCalfPenMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addASIGrass(on root: SCNNode) {
        if root.childNode(withName: "htASIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASIGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCalfPenMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addASIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htASIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASIButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCalfPenMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASIStone(on root: SCNNode) {
        if root.childNode(withName: "htASIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASIStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCalfPenMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addASISoil(on root: SCNNode) {
        if root.childNode(withName: "htASISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASISoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCalfPenMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASICloth(on root: SCNNode) {
        if root.childNode(withName: "htASICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASICloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCalfPenMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASIBase(on root: SCNNode) {
        if root.childNode(withName: "htASIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASIBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCalfPenMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASIShadow(on root: SCNNode) {
        if root.childNode(withName: "htASIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASIShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCalfPenMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCalfPenMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
