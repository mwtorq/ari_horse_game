import SceneKit
import UIKit

/// Soft HT SoftMustadEquiMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMustadEquiMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCHFBlooms(on: root)
        addCHFStems(on: root)
        addCHFLeaves(on: root)
        addCHFBees(on: root)
        addCHFDew(on: root)
        addCHFGrass(on: root)
        addCHFButterfly(on: root)
        addCHFStone(on: root)
        addCHFSoil(on: root)
        addCHFCloth(on: root)
        addCHFBase(on: root)
        addCHFShadow(on: root)
        polishSoftMustadEquiMossCrestMaterials(on: root)
    }

    private static func addCHFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCHFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHFBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMustadEquiMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHFStems(on root: SCNNode) {
        if root.childNode(withName: "htCHFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHFStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMustadEquiMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCHFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCHFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHFLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMustadEquiMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCHFBees(on root: SCNNode) {
        if root.childNode(withName: "htCHFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHFBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMustadEquiMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHFDew(on root: SCNNode) {
        if root.childNode(withName: "htCHFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHFDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMustadEquiMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCHFGrass(on root: SCNNode) {
        if root.childNode(withName: "htCHFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHFGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMustadEquiMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCHFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCHFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHFButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMustadEquiMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHFStone(on root: SCNNode) {
        if root.childNode(withName: "htCHFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHFStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMustadEquiMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCHFSoil(on root: SCNNode) {
        if root.childNode(withName: "htCHFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHFSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMustadEquiMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHFCloth(on root: SCNNode) {
        if root.childNode(withName: "htCHFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHFCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMustadEquiMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHFBase(on root: SCNNode) {
        if root.childNode(withName: "htCHFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHFBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMustadEquiMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHFShadow(on root: SCNNode) {
        if root.childNode(withName: "htCHFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHFShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMustadEquiMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMustadEquiMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
