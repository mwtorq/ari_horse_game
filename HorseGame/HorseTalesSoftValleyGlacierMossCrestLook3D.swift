import SceneKit
import UIKit

/// Soft HT SoftValleyGlacierMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftValleyGlacierMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addOsxBlooms(on: root)
        addOsxStems(on: root)
        addOsxLeaves(on: root)
        addOsxBees(on: root)
        addOsxDew(on: root)
        addOsxGrass(on: root)
        addOsxButterfly(on: root)
        addOsxStone(on: root)
        addOsxSoil(on: root)
        addOsxCloth(on: root)
        addOsxBase(on: root)
        addOsxShadow(on: root)
        polishSoftValleyGlacierMossCrestMaterials(on: root)
    }

    private static func addOsxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOsxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOsxBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softValleyGlacierMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOsxStems(on root: SCNNode) {
        if root.childNode(withName: "htOsxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOsxStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softValleyGlacierMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOsxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOsxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOsxLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softValleyGlacierMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOsxBees(on root: SCNNode) {
        if root.childNode(withName: "htOsxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOsxBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softValleyGlacierMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOsxDew(on root: SCNNode) {
        if root.childNode(withName: "htOsxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOsxDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softValleyGlacierMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOsxGrass(on root: SCNNode) {
        if root.childNode(withName: "htOsxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOsxGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softValleyGlacierMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOsxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOsxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOsxButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softValleyGlacierMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOsxStone(on root: SCNNode) {
        if root.childNode(withName: "htOsxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOsxStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softValleyGlacierMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOsxSoil(on root: SCNNode) {
        if root.childNode(withName: "htOsxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOsxSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softValleyGlacierMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOsxCloth(on root: SCNNode) {
        if root.childNode(withName: "htOsxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOsxCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softValleyGlacierMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOsxBase(on root: SCNNode) {
        if root.childNode(withName: "htOsxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOsxBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softValleyGlacierMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOsxShadow(on root: SCNNode) {
        if root.childNode(withName: "htOsxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOsxShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softValleyGlacierMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftValleyGlacierMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
