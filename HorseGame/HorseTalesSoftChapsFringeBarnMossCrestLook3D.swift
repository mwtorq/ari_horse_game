import SceneKit
import UIKit

/// Soft HT SoftChapsFringeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChapsFringeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIGIBlooms(on: root)
        addIGIStems(on: root)
        addIGILeaves(on: root)
        addIGIBees(on: root)
        addIGIDew(on: root)
        addIGIGrass(on: root)
        addIGIButterfly(on: root)
        addIGIStone(on: root)
        addIGISoil(on: root)
        addIGICloth(on: root)
        addIGIBase(on: root)
        addIGIShadow(on: root)
        polishSoftChapsFringeBarnMossCrestMaterials(on: root)
    }

    private static func addIGIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIGIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGIBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softChapsFringeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGIStems(on root: SCNNode) {
        if root.childNode(withName: "htIGIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGIStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softChapsFringeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIGILeaves(on root: SCNNode) {
        if root.childNode(withName: "htIGILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGILeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softChapsFringeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIGIBees(on root: SCNNode) {
        if root.childNode(withName: "htIGIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGIBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softChapsFringeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGIDew(on root: SCNNode) {
        if root.childNode(withName: "htIGIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGIDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softChapsFringeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIGIGrass(on root: SCNNode) {
        if root.childNode(withName: "htIGIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGIGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softChapsFringeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIGIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIGIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGIButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softChapsFringeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGIStone(on root: SCNNode) {
        if root.childNode(withName: "htIGIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGIStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softChapsFringeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIGISoil(on root: SCNNode) {
        if root.childNode(withName: "htIGISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGISoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChapsFringeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGICloth(on root: SCNNode) {
        if root.childNode(withName: "htIGICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGICloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChapsFringeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGIBase(on root: SCNNode) {
        if root.childNode(withName: "htIGIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGIBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChapsFringeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGIShadow(on root: SCNNode) {
        if root.childNode(withName: "htIGIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGIShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChapsFringeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChapsFringeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
