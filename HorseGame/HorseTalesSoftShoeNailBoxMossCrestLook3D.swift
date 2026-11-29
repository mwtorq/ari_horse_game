import SceneKit
import UIKit

/// Soft HT SoftShoeNailBoxMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShoeNailBoxMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCCXBlooms(on: root)
        addCCXStems(on: root)
        addCCXLeaves(on: root)
        addCCXBees(on: root)
        addCCXDew(on: root)
        addCCXGrass(on: root)
        addCCXButterfly(on: root)
        addCCXStone(on: root)
        addCCXSoil(on: root)
        addCCXCloth(on: root)
        addCCXBase(on: root)
        addCCXShadow(on: root)
        polishSoftShoeNailBoxMossCrestMaterials(on: root)
    }

    private static func addCCXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCCXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCXBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softShoeNailBoxMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCXStems(on root: SCNNode) {
        if root.childNode(withName: "htCCXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCXStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softShoeNailBoxMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCCXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCCXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCXLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softShoeNailBoxMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCCXBees(on root: SCNNode) {
        if root.childNode(withName: "htCCXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCXBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softShoeNailBoxMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCXDew(on root: SCNNode) {
        if root.childNode(withName: "htCCXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCXDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softShoeNailBoxMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCCXGrass(on root: SCNNode) {
        if root.childNode(withName: "htCCXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCXGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softShoeNailBoxMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCCXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCCXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCXButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softShoeNailBoxMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCXStone(on root: SCNNode) {
        if root.childNode(withName: "htCCXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCXStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softShoeNailBoxMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCCXSoil(on root: SCNNode) {
        if root.childNode(withName: "htCCXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCXSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShoeNailBoxMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCXCloth(on root: SCNNode) {
        if root.childNode(withName: "htCCXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCXCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShoeNailBoxMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCXBase(on root: SCNNode) {
        if root.childNode(withName: "htCCXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCXBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShoeNailBoxMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCXShadow(on root: SCNNode) {
        if root.childNode(withName: "htCCXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCXShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShoeNailBoxMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShoeNailBoxMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
