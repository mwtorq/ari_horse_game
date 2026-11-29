import SceneKit
import UIKit

/// Soft HT SoftStrapClipBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStrapClipBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKOIBlooms(on: root)
        addKOIStems(on: root)
        addKOILeaves(on: root)
        addKOIBees(on: root)
        addKOIDew(on: root)
        addKOIGrass(on: root)
        addKOIButterfly(on: root)
        addKOIStone(on: root)
        addKOISoil(on: root)
        addKOICloth(on: root)
        addKOIBase(on: root)
        addKOIShadow(on: root)
        polishSoftStrapClipBarnMossCrestMaterials(on: root)
    }

    private static func addKOIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKOIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOIBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softStrapClipBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKOIStems(on root: SCNNode) {
        if root.childNode(withName: "htKOIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOIStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softStrapClipBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKOILeaves(on root: SCNNode) {
        if root.childNode(withName: "htKOILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOILeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softStrapClipBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKOIBees(on root: SCNNode) {
        if root.childNode(withName: "htKOIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOIBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softStrapClipBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKOIDew(on root: SCNNode) {
        if root.childNode(withName: "htKOIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOIDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softStrapClipBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKOIGrass(on root: SCNNode) {
        if root.childNode(withName: "htKOIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOIGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softStrapClipBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKOIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKOIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOIButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softStrapClipBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKOIStone(on root: SCNNode) {
        if root.childNode(withName: "htKOIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOIStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softStrapClipBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKOISoil(on root: SCNNode) {
        if root.childNode(withName: "htKOISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOISoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStrapClipBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKOICloth(on root: SCNNode) {
        if root.childNode(withName: "htKOICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOICloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStrapClipBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKOIBase(on root: SCNNode) {
        if root.childNode(withName: "htKOIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOIBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStrapClipBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKOIShadow(on root: SCNNode) {
        if root.childNode(withName: "htKOIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOIShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStrapClipBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStrapClipBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
